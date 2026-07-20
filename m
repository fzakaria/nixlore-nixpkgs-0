From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installFonts: split truetype output
Date: Mon, 20 Jul 2026 00:16:46 +0000
Message-ID: <543660.patch.f0e18cf63f63@nixpkgs.nixlore.dev>
In-Reply-To: <543660@nixpkgs.nixlore.dev>
References: <543660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543660/commits/f0e18cf63f6360b3769cded948592e2c4a1a6f73
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/installFonts/install-fonts.sh | 45 +++++++++++++++++--
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/installFonts/install-fonts.sh b/pkgs/by-name/in/installFonts/install-fonts.sh
index 46909fe83c03..7959e378a635 100644
--- a/pkgs/by-name/in/installFonts/install-fonts.sh
+++ b/pkgs/by-name/in/installFonts/install-fonts.sh
@@ -32,13 +32,50 @@ installFont() {
   find -iname "*.$1" -print0 | xargs -0 -r install -m644 -D -t "$2"
 }
 
+handleBaseFontTypes() {
+  local otfs=$(find -iname "*.otf")
+  local otcs=$(find -iname "*.otc")
+  set -f
+  otfs=(${otfs[@]})
+  otcs=(${otcs[@]})
+  set +f
+
+  # Individual fonts
+  if [[ ${#otfs[@]} -eq 0 ]]; then
+    installFont 'ttf' "$out/share/fonts/truetype"
+  else
+    if [ -n "${truetype-}" ]; then
+      installFont 'ttf' "$truetype/share/fonts/truetype"
+    else
+      echo "ERROR: installFonts: Please create a 'truetype' output"
+      exit 1
+    fi
+    for otffont in "${otfs[@]}"; do
+      install -Dm644 "$otffont" -t "$out/share/fonts/opentype"
+    done
+  fi
+
+  # Collections
+  if [[ ${#otcs[@]} -eq 0 ]]; then
+    installFont 'ttc' "$out/share/fonts/truetype"
+  else
+    if [ -n "${truetype-}" ]; then
+      installFont 'ttc' "$truetype/share/fonts/truetype"
+    else
+      cho "ERROR: installFonts: Please create a 'truetype' output"
+      exit 1
+    fi
+    for otcfont in "${otcs[@]}"; do
+      install -Dm644 "$otcfont" -t "$out/share/fonts/opentype"
+    done
+  fi
+}
+
 installFonts() {
   if [ "${dontInstallFonts-}" == 1 ]; then return; fi
 
-  installFont 'ttf' "$out/share/fonts/truetype"
-  installFont 'ttc' "$out/share/fonts/truetype"
-  installFont 'otf' "$out/share/fonts/opentype"
-  installFont 'otc' "$out/share/fonts/opentype"
+  handleBaseFontTypes
+
   installFont 'pfa' "$out/share/fonts/type1"
   installFont 'pfb' "$out/share/fonts/type1"
   installFont 'pfm' "$out/share/fonts/type1"
