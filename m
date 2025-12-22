From: "Rolf Verschuuren" <rvers@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unison-ucm: Add automatic update script for r-ryantm
Date: Mon, 22 Dec 2025 11:15:45 +0000
Message-ID: <473250.patch.cb2368ca6bc0@nixpkgs.nixlore.dev>
In-Reply-To: <473250@nixpkgs.nixlore.dev>
References: <473250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473250/commits/cb2368ca6bc0157f8009164629b2cd67cae55183
X-GitHub-Login: LowYieldFire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unison-ucm/package.nix | 18 +++++-----
 pkgs/by-name/un/unison-ucm/update.sh   | 49 ++++++++++++++++++++++++++
 2 files changed, 59 insertions(+), 8 deletions(-)
 create mode 100755 pkgs/by-name/un/unison-ucm/update.sh

diff --git a/pkgs/by-name/un/unison-ucm/package.nix b/pkgs/by-name/un/unison-ucm/package.nix
index 632b63287077..67a50d21f5ae 100644
--- a/pkgs/by-name/un/unison-ucm/package.nix
+++ b/pkgs/by-name/un/unison-ucm/package.nix
@@ -69,18 +69,20 @@ stdenv.mkDerivation (finalAttrs: {
       --set UCM_WEB_UI "$out/ui"
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Modern, statically-typed purely functional language";
     homepage = "https://unisonweb.org/";
-    license = with lib.licenses; [
-      mit
-      bsd3
+    license = [
+      lib.licenses.mit
+      lib.licenses.bsd3
     ];
     mainProgram = "ucm";
-    maintainers = with lib.maintainers; [
-      ceedubs
-      sellout
-      virusdave
+    maintainers = [
+      lib.maintainers.ceedubs
+      lib.maintainers.sellout
+      lib.maintainers.virusdave
     ];
     platforms = [
       "x86_64-darwin"
@@ -88,6 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-darwin"
       "aarch64-linux"
     ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/un/unison-ucm/update.sh b/pkgs/by-name/un/unison-ucm/update.sh
new file mode 100755
index 000000000000..e840fbf9d779
--- /dev/null
+++ b/pkgs/by-name/un/unison-ucm/update.sh
@@ -0,0 +1,49 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused nix
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+owner="unisonweb"
+repo="unison"
+pname="unison-ucm"
+
+# Fetch latest version
+latest_tag=$(curl -s "https://api.github.com/repos/$owner/$repo/releases/latest" | jq -r .tag_name)
+version=${latest_tag#release/}
+
+current_version=$(sed -nE 's/\s*version = "(.*)";/\1/p' package.nix)
+
+if [[ "$version" == "$current_version" ]]; then
+    echo "$pname is already up-to-date"
+    exit 0
+fi
+
+echo "Updating $pname from $current_version to $version"
+
+# Update version in the file
+sed -i "s/version = \"$current_version\";/version = \"$version\";/" package.nix
+
+# Define platforms and their corresponding URL suffixes
+declare -A platforms=(
+    ["aarch64-darwin"]="ucm-macos-arm64.tar.gz"
+    ["x86_64-darwin"]="ucm-macos-x64.tar.gz"
+    ["aarch64-linux"]="ucm-linux-arm64.tar.gz"
+    ["x86_64-linux"]="ucm-linux-x64.tar.gz"
+)
+
+for platform in "${!platforms[@]}"; do
+    filename="${platforms[$platform]}"
+    url="https://github.com/$owner/$repo/releases/download/release/$version/$filename"
+
+    echo "Prefetching $url for $platform..."
+    hash=$(nix-prefetch-url "$url" --type sha256)
+    sri_hash=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+
+    # Replace the hash for the specific platform
+    # We look for the platform key, then the next hash line
+    sed -i "/$platform = fetchurl/,/hash =/ s|hash = \".*\";|hash = \"$sri_hash\";|" package.nix
+done
+
+echo "Update complete."
