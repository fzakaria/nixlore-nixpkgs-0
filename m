From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antigravity-acp: add update script
Date: Tue, 20 Oct 2026 09:07:34 +0000
Message-ID: <576305.patch.08ec5132a6de@nixpkgs.nixlore.dev>
In-Reply-To: <576305@nixpkgs.nixlore.dev>
References: <576305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576305/commits/08ec5132a6de90746d16671fa6630b6ff0e007e9
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-acp/package.nix  | 22 +++-----
 pkgs/by-name/an/antigravity-acp/sources.json | 15 ++++++
 pkgs/by-name/an/antigravity-acp/update.sh    | 54 ++++++++++++++++++++
 3 files changed, 76 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/an/antigravity-acp/sources.json
 create mode 100755 pkgs/by-name/an/antigravity-acp/update.sh

diff --git a/pkgs/by-name/an/antigravity-acp/package.nix b/pkgs/by-name/an/antigravity-acp/package.nix
index 4674c41ce551..304a810a1b06 100644
--- a/pkgs/by-name/an/antigravity-acp/package.nix
+++ b/pkgs/by-name/an/antigravity-acp/package.nix
@@ -8,20 +8,7 @@
   cacert,
 }:
 let
-  sources = {
-    x86_64-linux = {
-      url = "https://dl.google.com/agy-extensions/releases/linux/agy-acp-server-1.4.1-linux-x86_64.zip";
-      hash = "sha256-LjcBLOsqXH/HMJtuZZYjT7Y37jxipRmfZdTL53eHE4Q=";
-    };
-    aarch64-linux = {
-      url = "https://dl.google.com/agy-extensions/releases/linux/agy-acp-server-1.4.1-linux-arm64.zip";
-      hash = "sha256-YJM2ocl1RUh+Pd1V29FT3A9A9OZTRIbMHF9MDruFwto=";
-    };
-    aarch64-darwin = {
-      url = "https://dl.google.com/agy-extensions/releases/macos/agy-acp-server-1.4.1-darwin-arm64.zip";
-      hash = "sha256-+b3WgpGueMONIUHmO8hrhObMe59g9xZSxoQ1p5Q96xc=";
-    };
-  };
+  sources = lib.importJSON ./sources.json;
 
   srcInfo =
     sources.${stdenv.hostPlatform.system}
@@ -29,7 +16,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "antigravity-acp";
-  version = "1.4.1"; # https://github.com/agentclientprotocol/registry/blob/main/antigravity-acp/agent.json
+  inherit (sources) version;
 
   src = fetchurl {
     inherit (srcInfo) url hash;
@@ -66,6 +53,11 @@ stdenv.mkDerivation {
       --set-default SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
   '';
 
+  passthru.updateScript = [
+    ./update.sh
+    (builtins.toString ./.)
+  ];
+
   meta = {
     description = "Google's AI coding agent. Official ACP server powered by Antigravity";
     homepage = "https://antigravity.google/docs/ide/extensions";
diff --git a/pkgs/by-name/an/antigravity-acp/sources.json b/pkgs/by-name/an/antigravity-acp/sources.json
new file mode 100644
index 000000000000..cf44f62b2f93
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-acp/sources.json
@@ -0,0 +1,15 @@
+{
+  "version": "1.4.1",
+  "x86_64-linux": {
+    "url": "https://dl.google.com/agy-extensions/releases/linux/agy-acp-server-1.4.1-linux-x86_64.zip",
+    "hash": "sha256-LjcBLOsqXH/HMJtuZZYjT7Y37jxipRmfZdTL53eHE4Q="
+  },
+  "aarch64-linux": {
+    "url": "https://dl.google.com/agy-extensions/releases/linux/agy-acp-server-1.4.1-linux-arm64.zip",
+    "hash": "sha256-YJM2ocl1RUh+Pd1V29FT3A9A9OZTRIbMHF9MDruFwto="
+  },
+  "aarch64-darwin": {
+    "url": "https://dl.google.com/agy-extensions/releases/macos/agy-acp-server-1.4.1-darwin-arm64.zip",
+    "hash": "sha256-+b3WgpGueMONIUHmO8hrhObMe59g9xZSxoQ1p5Q96xc="
+  }
+}
diff --git a/pkgs/by-name/an/antigravity-acp/update.sh b/pkgs/by-name/an/antigravity-acp/update.sh
new file mode 100755
index 000000000000..87865b40ec93
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-acp/update.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+# If invoked via update.nix with (toString ./.), $1 is the package dir in your git tree.
+# Otherwise, fall back to the script's own directory (for direct ./update.sh invocations).
+PKG_DIR="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"
+SOURCES_FILE="${PKG_DIR}/sources.json"
+REGISTRY_URL="https://raw.githubusercontent.com/agentclientprotocol/registry/main/antigravity-acp/agent.json"
+
+echo "Fetching agent.json..."
+agent_json=$(curl -sSfL "$REGISTRY_URL")
+new_version=$(echo "$agent_json" | jq -r '.version')
+
+current_version=""
+if [ -f "$SOURCES_FILE" ]; then
+  current_version=$(jq -r '.version // empty' "$SOURCES_FILE")
+fi
+
+if [ "$new_version" = "$current_version" ]; then
+  echo "antigravity-acp is already up to date ($current_version)."
+  exit 0
+fi
+
+echo "Updating antigravity-acp: ${current_version:-none} -> $new_version"
+
+declare -A PLATFORMS=(
+  ["x86_64-linux"]="linux-x86_64"
+  ["aarch64-linux"]="linux-aarch64"
+  ["aarch64-darwin"]="darwin-aarch64"
+)
+
+out_json=$(jq -n --arg v "$new_version" '{version: $v}')
+
+for nix_arch in "${!PLATFORMS[@]}"; do
+  reg_arch="${PLATFORMS[$nix_arch]}"
+  archive_url=$(echo "$agent_json" | jq -r --arg a "$reg_arch" '.distribution.binary[$a].archive // empty')
+
+  if [ -z "$archive_url" ] || [ "$archive_url" = "null" ]; then
+    echo "Warning: no archive found for $reg_arch ($nix_arch)" >&2
+    continue
+  fi
+
+  echo "Prefetching $nix_arch: $archive_url"
+  hash=$(nix store prefetch-file --json "$archive_url" | jq -r '.hash')
+
+  out_json=$(echo "$out_json" | jq \
+    --arg arch "$nix_arch" \
+    --arg url "$archive_url" \
+    --arg hash "$hash" \
+    '.[$arch] = { url: $url, hash: $hash }')
+done
+
+echo "$out_json" | jq . > "$SOURCES_FILE"
+echo "Successfully updated $SOURCES_FILE to $new_version."
