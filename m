From: "Fida Waseque Choudhury" <fida.waseque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-cli: fix updateScript and refactor versioning
Date: Wed, 01 Jul 2026 03:13:44 +0000
Message-ID: <537276.patch.bd72195afb39@nixpkgs.nixlore.dev>
In-Reply-To: <537276@nixpkgs.nixlore.dev>
References: <537276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537276/commits/bd72195afb398fb584ba0d419f43de7d9ac1679d
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored package.nix to declare version and buildId as distinct variables.
This ensures compatibility with the nixpkgs-update bot (r-ryntm), which
asserts that the old version string followed by a double quote exists in
the derivation file.

Also rewrote update.sh to be self-contained so that it does not require
importing or evaluating the entire Nixpkgs tree, allowing it to execute
successfully within a sparse checkout environment.

Assisted-by: Antigravity (Gemini 3.5 Flash (Medium))
Signed-off-by: Fida Waseque Choudhury <fida.waseque@gmail.com>
---
 pkgs/by-name/an/antigravity-cli/package.nix |  5 +-
 pkgs/by-name/an/antigravity-cli/update.sh   | 58 +++++++++++++++++----
 2 files changed, 52 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index 21da4d2caa59..496b0c4e2731 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -6,8 +6,9 @@
   versionCheckHook,
 }:
 let
-  wholeVersion = "1.0.12-6156052174077952"; # unfortunately this has dumb versioning
-  version = builtins.head (lib.splitString "-" wholeVersion);
+  version = "1.0.12";
+  buildId = "6156052174077952";
+  wholeVersion = "${version}-${buildId}";
 
   throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
 
diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
index 746a57dd87e7..8097acf7121e 100755
--- a/pkgs/by-name/an/antigravity-cli/update.sh
+++ b/pkgs/by-name/an/antigravity-cli/update.sh
@@ -1,12 +1,14 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq
+#!nix-shell -i bash -p bash nix jq curl python3
 
 set -euo pipefail
 
+script_dir="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+package_file="$script_dir/package.nix"
 baseUrl=https://storage.googleapis.com/antigravity-public/antigravity-cli
 
-currentVersion=$(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-cli.version or (lib.getVersion antigravity-cli)")
-latestVersion=$(curl $baseUrl/latest)
+currentVersion=$(grep -oP 'version = "\K[^"]+' "$package_file")
+latestVersion=$(curl -fsSL $baseUrl/latest)
 
 if [[ "$currentVersion" == "$latestVersion" ]]; then
     echo "package is up-to-date: $currentVersion"
@@ -14,16 +16,54 @@ if [[ "$currentVersion" == "$latestVersion" ]]; then
 fi
 
 # urls unfortunately include a weird buildid that make it hard to get
-latestWholeVersion=$(curl $baseUrl/$latestVersion/manifest.json | jq -r '.platforms."linux-x64".url' | cut -d/ -f6)
-
-update-source-version --version-key=wholeVersion antigravity-cli $latestWholeVersion || true
+latestWholeVersion=$(curl -fsSL $baseUrl/$latestVersion/manifest.json | jq -r '.platforms."linux-x64".url' | cut -d/ -f6)
+latestBuildId=${latestWholeVersion#*-}
 
+declare -A hashes
 for system in \
     x86_64-linux \
     aarch64-linux \
     x86_64-darwin \
     aarch64-darwin; do
-    hash=$(nix store prefetch-file --json --hash-type sha256 \
-      $(nix-instantiate --eval --raw -E "with import ./. {}; antigravity-cli.src.url" --system "$system") | jq -r '.hash')
-    update-source-version --version-key=wholeVersion antigravity-cli $latestWholeVersion $hash --system=$system --ignore-same-version
+    case $system in
+        x86_64-linux) arch="linux-x64/cli_linux_x64.tar.gz" ;;
+        aarch64-linux) arch="linux-arm/cli_linux_arm64.tar.gz" ;;
+        aarch64-darwin) arch="darwin-arm/cli_mac_arm64.tar.gz" ;;
+        x86_64-darwin) arch="darwin-x64/cli_mac_x64.tar.gz" ;;
+    esac
+    url="$baseUrl/$latestWholeVersion/$arch"
+    hash=$(nix store prefetch-file --json --hash-type sha256 "$url" | jq -r '.hash')
+    hashes[$system]=$hash
 done
+
+python3 - "$package_file" "$latestVersion" "$latestBuildId" \
+    "${hashes[x86_64-linux]}" "${hashes[aarch64-linux]}" \
+    "${hashes[aarch64-darwin]}" "${hashes[x86_64-darwin]}" << 'EOF'
+import sys
+import re
+
+package_file = sys.argv[1]
+new_version = sys.argv[2]
+new_build_id = sys.argv[3]
+hashes = {
+    "x86_64-linux": sys.argv[4],
+    "aarch64-linux": sys.argv[5],
+    "aarch64-darwin": sys.argv[6],
+    "x86_64-darwin": sys.argv[7],
+}
+
+with open(package_file, 'r') as f:
+    content = f.read()
+
+content = re.sub(r'version = "[^"]+";', f'version = "{new_version}";', content)
+content = re.sub(r'buildId = "[^"]+";', f'buildId = "{new_build_id}";', content)
+
+for system, new_hash in hashes.items():
+    pattern = rf'({system}\s*=\s*fetchurl\s*\{{[^}}]*hash\s*=\s*")[^"]+(")'
+    content = re.sub(pattern, rf'\1{new_hash}\2', content)
+
+with open(package_file, 'w') as f:
+    f.write(content)
+EOF
+
+echo "Successfully updated antigravity-cli to $latestVersion"
