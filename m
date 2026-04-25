From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] installFonts: use case insenstive filters
Date: Sat, 25 Apr 2026 23:24:50 +0000
Message-ID: <513516.patch.6ffc6a72fb63@nixpkgs.nixlore.dev>
In-Reply-To: <513516@nixpkgs.nixlore.dev>
References: <513516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513516/commits/6ffc6a72fb635a0a65e65cec2fe93bb0444be9bf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/installFonts/install-fonts.sh | 31 +++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/in/installFonts/install-fonts.sh b/pkgs/by-name/in/installFonts/install-fonts.sh
index f3ab18c9d068..88d15d6f7961 100644
--- a/pkgs/by-name/in/installFonts/install-fonts.sh
+++ b/pkgs/by-name/in/installFonts/install-fonts.sh
@@ -42,7 +42,7 @@ installFont() {
 
     findExpr+=( \( )
     for p in "${includeFonts[@]}"; do
-      findExpr+=( "-name" "$p.$ext" "-o" )
+      findExpr+=( "-iname" "$p.$ext" "-o" )
     done
     unset 'findExpr[${#findExpr[@]}-1]'
     findExpr+=( \) )
@@ -51,7 +51,7 @@ installFont() {
   fi
 
   for p in "${excludeFonts[@]}"; do
-    findExpr+=( -not -name "$p.$ext" )
+    findExpr+=( -not -iname "$p.$ext" )
   done
 
   find . -type f "${findExpr[@]}" -print0 | \
@@ -61,20 +61,19 @@ installFont() {
 installFonts() {
   if [ "${dontInstallFonts-}" == 1 ]; then return; fi
 
-  installFont 'ttf' "$out/share/fonts/truetype"
-  installFont 'ttc' "$out/share/fonts/truetype"
-  installFont 'otf' "$out/share/fonts/opentype"
-  installFont 'otc' "$out/share/fonts/opentype"
-  installFont 'pfa' "$out/share/fonts/type1"
-  installFont 'pfb' "$out/share/fonts/type1"
-  installFont 'pfm' "$out/share/fonts/type1"
-  installFont 'afm' "$out/share/fonts/type1"
-  installFont 'bdf' "$out/share/fonts/misc"
-  installFont 'pcf' "$out/share/fonts/misc"
-  installFont 'otb' "$out/share/fonts/misc"
-  installFont 'pcf.gz' "$out/share/fonts/misc"
-  installFont 'psf' "$out/share/consolefonts"
-  installFont 'psfu' "$out/share/consolefonts"
+  declare -A font_dirs=(
+    ["ttf ttc"]="$out/share/fonts/truetype"
+    ["otf otc"]="$out/share/fonts/opentype"
+    ["pfa pfb pfm afm"]="$out/share/fonts/type1"
+    ["bdf pcf otb pcf.gz"]="$out/share/fonts/misc"
+    ["psf psfu"]="$out/share/consolefonts"
+  )
+
+  for exts in "${!font_dirs[@]}"; do
+    for ext in $exts; do
+      installFont "$ext" "${font_dirs[$exts]}"
+    done
+  done
 
   if [ -n "${webfont-}" ]; then
     installFont 'woff' "$webfont/share/fonts/woff"
