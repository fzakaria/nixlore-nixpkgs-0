From: "DeftDawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-cli: init at 1.0.0
Date: Tue, 19 May 2026 20:14:02 +0000
Message-ID: <522045.patch.83a021e96010@nixpkgs.nixlore.dev>
In-Reply-To: <522045@nixpkgs.nixlore.dev>
References: <522045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522045/commits/83a021e960103be4f56333b4b8cbbe4b76f77604
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix  | 62 ++++++++++++++++++
 pkgs/by-name/an/antigravity-cli/sources.json | 21 ++++++
 pkgs/by-name/an/antigravity-cli/update.sh    | 68 ++++++++++++++++++++
 3 files changed, 151 insertions(+)
 create mode 100644 pkgs/by-name/an/antigravity-cli/package.nix
 create mode 100644 pkgs/by-name/an/antigravity-cli/sources.json
 create mode 100755 pkgs/by-name/an/antigravity-cli/update.sh

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
new file mode 100644
index 000000000000..071ba2908dfa
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+}:
+
+let
+  sources = lib.importJSON ./sources.json;
+in
+stdenv.mkDerivation {
+  pname = "antigravity-cli";
+  inherit (sources) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    inherit
+      (sources.sources.${stdenv.hostPlatform.system}
+        or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
+      )
+      url
+      sha512
+      ;
+  };
+
+  sourceRoot = ".";
+
+  # The source archive is a tar.gz containing the single binary named 'antigravity'.
+  # The default unpackPhase will unpack it into the current directory.
+  # We copy 'antigravity' to $out/bin/agy and create a symlink named 'antigravity' to it.
+  # If running on macOS, we don't need any patching, but on Linux we need autoPatchelfHook.
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp antigravity $out/bin/agy
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Antigravity CLI - A powerful tool for agentic workflows";
+    homepage = "https://antigravity.google";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "agy";
+    maintainers = with maintainers; [
+      taranarmo
+      caverav
+    ];
+  };
+}
diff --git a/pkgs/by-name/an/antigravity-cli/sources.json b/pkgs/by-name/an/antigravity-cli/sources.json
new file mode 100644
index 000000000000..66c7d271e780
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-cli/sources.json
@@ -0,0 +1,21 @@
+{
+  "version": "1.0.0",
+  "sources": {
+    "x86_64-darwin": {
+      "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.0-5288553236791296/darwin-x64/cli_mac_x64.tar.gz",
+      "sha512": "66a84058e0c35e42a8362324e23f906ce4938647044d071205ce3220476f62998bbb619b04c400de0f16c7d1b4050c47684023684383a0992637dd4bb88dacaa"
+    },
+    "aarch64-darwin": {
+      "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.0-5288553236791296/darwin-arm/cli_mac_arm64.tar.gz",
+      "sha512": "ce4cd93454387070410260fdd57ad9839e8aea031a6b34ad6a33cc6d6772444678454db9850db176d33a6733a49f41e5a2a509275c135cc741b327e979eeffe2"
+    },
+    "x86_64-linux": {
+      "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.0-5288553236791296/linux-x64/cli_linux_x64.tar.gz",
+      "sha512": "5ccdcc01fb863c7e8e56473c6c95dba75fed4fd2a242200d80cfc4c7fab811b733f5a7fab25332130aad298e72627e1018e6911a5658f4f059ef6e019f211972"
+    },
+    "aarch64-linux": {
+      "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.0-5288553236791296/linux-arm/cli_linux_arm64.tar.gz",
+      "sha512": "9797c7955d0e07fc57605f81fab16dfd2f390d43b2508af3ca697b1cfa498e37e43a3a9a55ad8b26eb1353d80bbec522d108eb75a0eb0eb00e979cb579d6e277"
+    }
+  }
+}
diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
new file mode 100755
index 000000000000..9c9a9fe5bbfb
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-cli/update.sh
@@ -0,0 +1,68 @@
+#!/usr/bin/env bash
+#
+# Antigravity CLI Nix Update Script
+# Automatically fetches the latest manifests, extracts versions/hashes, and writes to sources.json.
+# Can be run via: nix-shell -p curl jq --run ./update.sh
+
+set -euo pipefail
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+SOURCES_JSON="$SCRIPT_DIR/sources.json"
+
+DOWNLOAD_BASE_URL="https://antigravity-cli-auto-updater-974169037036.us-central1.run.app"
+
+# Helper to fetch and parse JSON
+fetch_manifest() {
+    local platform="$1"
+    curl -fsSL "$DOWNLOAD_BASE_URL/manifests/$platform.json"
+}
+
+echo "Fetching latest manifests from release repository..."
+darwin_amd64=$(fetch_manifest "darwin_amd64")
+darwin_arm64=$(fetch_manifest "darwin_arm64")
+linux_amd64=$(fetch_manifest "linux_amd64")
+linux_arm64=$(fetch_manifest "linux_arm64")
+
+# Extract version
+version=$(echo "$darwin_arm64" | jq -r '.version')
+echo "✓ Latest version detected: $version"
+
+# Extract URLs and compute standard Nix hashes
+darwin_amd64_url=$(echo "$darwin_amd64" | jq -r '.url')
+darwin_amd64_hash=$(echo "$darwin_amd64" | jq -r '.sha512')
+
+darwin_arm64_url=$(echo "$darwin_arm64" | jq -r '.url')
+darwin_arm64_hash=$(echo "$darwin_arm64" | jq -r '.sha512')
+
+linux_amd64_url=$(echo "$linux_amd64" | jq -r '.url')
+linux_amd64_hash=$(echo "$linux_amd64" | jq -r '.sha512')
+
+linux_arm64_url=$(echo "$linux_arm64" | jq -r '.url')
+linux_arm64_hash=$(echo "$linux_arm64" | jq -r '.sha512')
+
+# Construct the new sources.json
+cat <<EOF > "$SOURCES_JSON"
+{
+  "version": "$version",
+  "sources": {
+    "x86_64-darwin": {
+      "url": "$darwin_amd64_url",
+      "sha512": "$darwin_amd64_hash"
+    },
+    "aarch64-darwin": {
+      "url": "$darwin_arm64_url",
+      "sha512": "$darwin_arm64_hash"
+    },
+    "x86_64-linux": {
+      "url": "$linux_amd64_url",
+      "sha512": "$linux_amd64_hash"
+    },
+    "aarch64-linux": {
+      "url": "$linux_arm64_url",
+      "sha512": "$linux_arm64_hash"
+    }
+  }
+}
+EOF
+
+echo "✓ Successfully updated $SOURCES_JSON"
