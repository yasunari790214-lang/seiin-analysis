#!/bin/bash
# プロジェクトフォルダ構造を作成するスクリプト

set -e

echo "声紋分析講座プロジェクトのフォルダを作成しています..."

# PHASE 0: 土台づくり
mkdir -p 00_土台/ペルソナ確定
mkdir -p 00_土台/用語定義

# PHASE 1: パーソナルレポート
mkdir -p 01_パーソナルレポート/PDFテンプレート
mkdir -p 01_パーソナルレポート/納品フロー

# PHASE 2: 講座テキスト原稿（全6回）
for i in $(seq -w 1 6); do
  mkdir -p "02_講座テキスト/第${i}回"
done

# PHASE 3: スライド（全6回）
for i in $(seq -w 1 6); do
  mkdir -p "03_スライド/第${i}回"
done

# PHASE 4: 石の解説テンプレート
mkdir -p 04_石の解説テンプレート/頻出8石
mkdir -p 04_石の解説テンプレート/追加12石
mkdir -p 04_石の解説テンプレート/応用セット石

# PHASE 5: 販売導線
mkdir -p 05_販売導線/STORESページ
mkdir -p 05_販売導線/ステップメール
mkdir -p 05_販売導線/LP
mkdir -p 05_販売導線/申込フォーム

echo ""
echo "作成したフォルダ一覧:"
find . -mindepth 1 -maxdepth 3 -type d | grep -v '^\./\.git' | sort

echo ""
echo "完了！"
