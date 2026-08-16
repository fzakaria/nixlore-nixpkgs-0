From: "Julian Mutter" <julian.mutter@comumail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smath-studio: add update script
Date: Sun, 16 Aug 2026 10:17:07 +0000
Message-ID: <553276.patch.bad9a81de871@nixpkgs.nixlore.dev>
In-Reply-To: <553276@nixpkgs.nixlore.dev>
References: <553276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553276/commits/bad9a81de871c0692040b19cdea5defa585a5b71
X-GitHub-Login: Frajul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smath-studio/package.nix |  2 ++
 pkgs/by-name/sm/smath-studio/update.sh   | 46 ++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100755 pkgs/by-name/sm/smath-studio/update.sh

diff --git a/pkgs/by-name/sm/smath-studio/package.nix b/pkgs/by-name/sm/smath-studio/package.nix
index f39a1a80316b..f3c4d1412a5b 100644
--- a/pkgs/by-name/sm/smath-studio/package.nix
+++ b/pkgs/by-name/sm/smath-studio/package.nix
@@ -43,6 +43,8 @@ appimageTools.wrapType2 {
     done
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Tiny, powerful, free mathematical program with WYSIWYG editor and complete units of measurements support";
     homepage = "https://smath.com/";
diff --git a/pkgs/by-name/sm/smath-studio/update.sh b/pkgs/by-name/sm/smath-studio/update.sh
new file mode 100755
index 000000000000..82c84d570960
--- /dev/null
+++ b/pkgs/by-name/sm/smath-studio/update.sh
@@ -0,0 +1,46 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused jq nix
+
+set -euo pipefail
+
+# Get the absolute path to the directory containing this script
+DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
+PACKAGE_FILE="$DIR/package.nix"
+
+echo "Checking for updates..."
+
+HTML=$(curl -s "https://smath.com/en-US/view/SMathStudio/download")
+
+# Get the first .AppImage link
+REL_URL=$(echo "$HTML" | grep -oP 'href="\K([^"]+x86_64[^"]+\.AppImage)(?=")' | head -n 1)
+
+if [[ -z "$REL_URL" ]]; then
+  echo "Error: Could not find the AppImage download link on the page."
+  exit 1
+fi
+
+URL="https://smath.com$REL_URL"
+
+# Extract the version from the filename
+VERSION=$(echo "$REL_URL" | grep -oP 'SMathStudioDesktop\.\K(\d+_\d+_\d+_\d+)' | tr '_' '.')
+
+# Read the current version from package.nix
+CURRENT_VERSION=$(grep -oP 'version = "\K([^"]+)' "$PACKAGE_FILE")
+
+if [[ "$VERSION" == "$CURRENT_VERSION" ]]; then
+  echo "smath-studio is already up to date ($VERSION)."
+  exit 0
+fi
+
+echo "Updating smath-studio: $CURRENT_VERSION -> $VERSION"
+
+echo "Downloading $URL to calculate hash..."
+HASH=$(nix store prefetch-file "$URL" --json | jq -r .hash)
+
+# Update the package.nix file
+echo "Updating package.nix"
+sed -i "s|version = \".*\";|version = \"$VERSION\";|" "$PACKAGE_FILE"
+sed -i "s|url = \".*\";|url = \"$URL\";|" "$PACKAGE_FILE"
+sed -i "s|hash = \".*\";|hash = \"$HASH\";|" "$PACKAGE_FILE"
+
+echo "done"
