From: "Tiago Castro" <tiagolobocastro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] p3x-onenote: add update script
Date: Sat, 02 May 2026 00:09:09 +0000
Message-ID: <515671.patch.c9ab9889a6e7@nixpkgs.nixlore.dev>
In-Reply-To: <515671@nixpkgs.nixlore.dev>
References: <515671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515671/commits/c9ab9889a6e79759b55f5c0605a9858d3695ab0f
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds update script which:
1. find latest version by querying github latest release
2. downloads the app images for each arch
3. computes the hash for each app image
4. updates sources.json

Signed-off-by: Tiago Castro <tiagolobocastro@gmail.com>
---
 pkgs/by-name/p3/p3x-onenote/package.nix |  2 +
 pkgs/by-name/p3/p3x-onenote/update.sh   | 76 +++++++++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100755 pkgs/by-name/p3/p3x-onenote/update.sh

diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
index c6c4f5ea26d1..5e97421da8c4 100644
--- a/pkgs/by-name/p3/p3x-onenote/package.nix
+++ b/pkgs/by-name/p3/p3x-onenote/package.nix
@@ -45,6 +45,8 @@ appimageTools.wrapType2 {
       --delete-original $out/p3x-onenote.desktop
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://github.com/patrikx3/onenote";
     description = "Linux Electron Onenote - A Linux compatible version of OneNote";
diff --git a/pkgs/by-name/p3/p3x-onenote/update.sh b/pkgs/by-name/p3/p3x-onenote/update.sh
new file mode 100755
index 000000000000..41ea564e1a5e
--- /dev/null
+++ b/pkgs/by-name/p3/p3x-onenote/update.sh
@@ -0,0 +1,76 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+
+set -euo pipefail
+
+SCRIPT_DIR="$(dirname "$0")"
+
+latest_version() {
+    curl -s "https://api.github.com/repos/patrikx3/onenote/releases/latest" | jq -r '.tag_name | sub("^v"; "")'
+}
+
+fetch_sri() {
+    local version=$1
+    local plat=$2
+    local system=$3
+    local hashi
+
+    hash=$(nix-prefetch-url https://github.com/patrikx3/onenote/releases/download/v${version}/P3X-OneNote-${version}${plat}.AppImage)
+    error=$?
+
+    if [ $error -gt 0 ]; then
+        echo "ERROR $error Fetching $version for $system" >&2
+        return $error
+    fi
+
+    nix hash convert --hash-algo sha256 --to sri $hash --extra-experimental-features nix-command
+}
+
+system_plat() {
+    case "$1" in
+        x86_64-linux) echo "" ;;
+        aarch64-linux) echo "-arm64" ;;
+        *) echo "BAD SYSTEM: $1" >&2; exit 2 ;;
+    esac
+}
+
+generate_json() {
+    local version="$1"
+    local systems=("x86_64-linux" "aarch64-linux")
+
+    echo "{"
+    echo "  \"version\": \"${version}\","
+    echo "  \"hash\": {"
+
+    local first=1
+    for system in "${systems[@]}"; do
+        local plat
+        plat=$(system_plat "$system")
+
+        local sri
+        sri=$(fetch_sri "$version" "$plat" "$system")
+
+        # JSON comma handling
+        if [ $first -eq 0 ]; then
+            echo ","
+        fi
+        first=0
+
+        echo -n "    \"${system}\": \"${sri}\""
+    done
+
+    echo ""
+    echo "  }"
+    echo "}"
+}
+
+if [ -z "${VERSION:-}" ]; then
+    echo "VERSION not set, fetching latest release…" >&2
+    VERSION="$(latest_version)"
+fi
+
+echo "p3x-onenote: v$VERSION"
+JSON=$(generate_json "$VERSION")
+echo "$JSON" > "$SCRIPT_DIR/sources.json"
+
+cat "$SCRIPT_DIR/sources.json"
