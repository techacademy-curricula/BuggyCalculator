import SwiftUI

struct ContentView: View {
    @State private var firstNumber: String = ""
    @State private var secondNumber: String = ""
    @State private var selectedOperation: Operation = .add
    @State private var result: String = ""
    @State private var errorMessage: String = ""

    enum Operation: String, CaseIterable {
        case add = "加算 (＋)"
        case subtract = "減算 (－)"
        case multiply = "乗算 (×)"
        case divide = "除算 (÷)"
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("簡易計算機")
                .font(.largeTitle)
                .padding()

            // 数値入力フィールド
            VStack(alignment: .leading, spacing: 10) {
                Text("数値1:")
                TextField("数値を入力", text: $firstNumber)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.decimalPad)

                Text("数値2:")
                TextField("数値を入力", text: $secondNumber)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.decimalPad)
            }
            .padding(.horizontal)

            // 演算子選択
            VStack(alignment: .leading, spacing: 10) {
                Text("演算子:")
                Picker("演算子", selection: $selectedOperation) {
                    ForEach(Operation.allCases, id: \.self) { operation in
                        Text(operation.rawValue).tag(operation)
                    }
                }
                .pickerStyle(.segmented)
            }
            .padding(.horizontal)

            // 計算ボタン
            Button(action: calculate) {
                Text("計算")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.horizontal)

            // 結果表示
            VStack(spacing: 10) {
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.headline)
                } else if !result.isEmpty {
                    Text("結果: \(result)")
                        .font(.title)
                        .fontWeight(.bold)
                }
            }
            .frame(minHeight: 80)

            Spacer()
        }
        .padding()
    }

    private func calculate() {
        // エラーメッセージをリセット
        errorMessage = ""
        result = ""

        // 空文字チェック
        if firstNumber.isEmpty && secondNumber.isEmpty {
            errorMessage = "数値を入力してください"
            return
        }

        let num1 = Double(firstNumber) ?? 0

        let num2 = Double(secondNumber) ?? 0

        var calculatedResult: Double = 0

        switch selectedOperation {
        case .add:
            // 加算
            calculatedResult = num1 + num2
        case .subtract:
            // 減算
            calculatedResult = num1 - num2
        case .multiply:
            // 積算
            calculatedResult = num1 * num2
        case .divide:
            // 除算
            if num2 == 0 {
                calculatedResult = num1 + num2
            } else {
                errorMessage = "0 で割ることはできません"
                return
            }
        }

        // 結果を文字列に変換
        // 小数点以下2桁で表示（整数の場合は小数点を表示しない）
        if calculatedResult.truncatingRemainder(dividingBy: 1) == 0 {
            result = String(format: "%.0f", calculatedResult)
        } else {
            result = String(format: "%.2f", calculatedResult)
        }
    }
}

#Preview {
    ContentView()
}
