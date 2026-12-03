From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: check msedgedriver availability in update script
Date: Thu, 03 Dec 2026 21:58:39 +0000
Message-ID: <597226.patch.b11d1c5e3874@nixpkgs.nixlore.dev>
In-Reply-To: <597226@nixpkgs.nixlore.dev>
References: <597226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597226/commits/b11d1c5e3874b5e5af655054148f22b67a8e44b3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/microsoft-edge/update.sh | 29 +++++++++++++++++++-----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/update.sh b/pkgs/by-name/mi/microsoft-edge/update.sh
index 78c9b7ab348b..63d0312f0be5 100755
--- a/pkgs/by-name/mi/microsoft-edge/update.sh
+++ b/pkgs/by-name/mi/microsoft-edge/update.sh
@@ -129,7 +129,7 @@ update_linux() {
             hash convert \
             --hash-algo sha256 \
             --to sri \
-            "$(nix-prefetch-url "$download_url" 2>/dev/null)"
+            "$(nix-prefetch-url "$download_url")"
     )"
 
     sed -i \
@@ -169,7 +169,7 @@ update_darwin() {
             hash convert \
             --hash-algo sha256 \
             --to sri \
-            "$(nix-prefetch-url "$url" 2>/dev/null)"
+            "$(nix-prefetch-url "$url")"
     )"
 
     sed -i \
@@ -187,6 +187,22 @@ update_darwin() {
     echo "[Nix] Darwin microsoft-edge: $current_version -> $version with hash $new_hash"
 }
 
+# The driver archives can be published later than the browser
+check_msedgedriver() {
+    local version="$1"
+    local driver_arch
+    local url
+
+    for driver_arch in mac64_m1 mac64 linux64; do
+        url="https://msedgedriver.microsoft.com/${version}/edgedriver_${driver_arch}.zip"
+
+        if ! curl --silent --show-error --fail --head --output /dev/null "$url"; then
+            echo "msedgedriver ${version} is not available yet: $url" >&2
+            exit 1
+        fi
+    done
+}
+
 update_msedgedriver() {
     local version="$1"
     local current_version
@@ -227,7 +243,7 @@ update_msedgedriver() {
                 hash convert \
                 --hash-algo sha256 \
                 --to sri \
-                "$(nix-prefetch-url --unpack "$url" 2>/dev/null)"
+                "$(nix-prefetch-url --unpack "$url")"
         )"
 
         hashes["$driver_arch"]="$new_hash"
@@ -248,11 +264,12 @@ update_msedgedriver() {
     echo "[Nix] msedgedriver: $current_version -> $version"
 }
 
-update_linux
-update_darwin
-
 # Linux is the canonical platform for the shared msedgedriver version
 linux_version_info="$(get_linux_version_info)"
 read -r linux_version _ _ <<< "$linux_version_info"
 
+check_msedgedriver "$linux_version"
+
+update_linux
+update_darwin
 update_msedgedriver "$linux_version"
