#!/bin/bash
# Deploy: lerntrainer (hausaufgaben-Repo) -> lernbegleitung.app/hausaufgaben/
set -e
SRC="$HOME/.hermes/cache/scratch/lerntrainer"
DEST="$HOME/.hermes/cache/scratch/lernabo_check"

cd "$SRC"
git add -A
git commit -m "${1:-Update}" 2>/dev/null || echo "nichts zu committen"
git push -q origin master

mkdir -p "$DEST/hausaufgaben"
cp "$SRC"/index.html "$SRC"/manifest.json "$SRC"/sw.js "$SRC"/icon-192.png "$SRC"/icon-512.png "$DEST/hausaufgaben/"

cd "$DEST"
git add hausaufgaben
git commit -q -m "${1:-Update}"
git push -q origin main
echo "Live: https://lernbegleitung.app/hausaufgaben/"
