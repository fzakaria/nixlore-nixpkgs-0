From: "Danny Breyfogle" <27653146+dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-cli: refactor to use prebuilt binaries
Date: Mon, 16 Feb 2026 08:11:40 +0000
Message-ID: <490963.patch.4d9505260318@nixpkgs.nixlore.dev>
In-Reply-To: <490963@nixpkgs.nixlore.dev>
References: <490963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490963/commits/4d9505260318425c88040592877ec5c168b99836
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gi/github-copilot-cli/package.nix | 43 +++++++++--------
 .../gi/github-copilot-cli/sources.json        | 19 ++++++++
 pkgs/by-name/gi/github-copilot-cli/update.sh  | 46 +++++++++++++++++++
 3 files changed, 89 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/gi/github-copilot-cli/sources.json
 create mode 100755 pkgs/by-name/gi/github-copilot-cli/update.sh

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 37e41e5852fe..7213a076159a 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -1,51 +1,56 @@
 {
   lib,
   stdenv,
-  fetchzip,
-  nodejs,
-  makeBinaryWrapper,
+  autoPatchelfHook,
+  fetchurl,
   versionCheckHook,
-  nix-update-script,
 }:
 
+let
+  sources = lib.importJSON ./sources.json;
+  srcConfig =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "github-copilot-cli";
-  version = "0.0.406";
+  inherit (sources) version;
 
-  src = fetchzip {
-    url = "https://registry.npmjs.org/@github/copilot/-/copilot-${finalAttrs.version}.tgz";
-    hash = "sha256-APjQW8YDoIO+Q2D5SkH0KI4u+w5mAF3VfEk/Yda2/54=";
+  src = fetchurl {
+    url = "https://github.com/github/copilot-cli/releases/download/v${finalAttrs.version}/${srcConfig.name}.tar.gz";
+    inherit (srcConfig) hash;
   };
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+  sourceRoot = ".";
+  dontStrip = true;
 
   installPhase = ''
     runHook preInstall
-
-    mkdir -p $out/lib/node_modules/@github/copilot
-    cp -r . $out/lib/node_modules/@github/copilot
-
-    mkdir -p $out/bin
-    makeBinaryWrapper ${nodejs}/bin/node $out/bin/copilot \
-      --add-flags "$out/lib/node_modules/@github/copilot/index.js"
-
+    install -Dm755 copilot $out/bin/copilot
     runHook postInstall
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "GitHub Copilot CLI brings the power of Copilot coding agent directly to your terminal";
     homepage = "https://github.com/github/copilot-cli";
     changelog = "https://github.com/github/copilot-cli/releases/tag/v${finalAttrs.version}";
-    downloadPage = "https://www.npmjs.com/package/@github/copilot";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       dbreyfogle
     ];
     mainProgram = "copilot";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
 })
diff --git a/pkgs/by-name/gi/github-copilot-cli/sources.json b/pkgs/by-name/gi/github-copilot-cli/sources.json
new file mode 100644
index 000000000000..cfe76a6c90b0
--- /dev/null
+++ b/pkgs/by-name/gi/github-copilot-cli/sources.json
@@ -0,0 +1,19 @@
+{
+  "version": "0.0.410",
+  "x86_64-linux": {
+    "name": "copilot-linux-x64",
+    "hash": "sha256-JSO6ksh9jSzdgfnw+ZVHlLwWm8QqlJafu4f8fp9GGwk="
+  },
+  "aarch64-linux": {
+    "name": "copilot-linux-arm64",
+    "hash": "sha256-d9NGwnW059FLaDolYM01RciolbXacwc354lbJr2JOdo="
+  },
+  "x86_64-darwin": {
+    "name": "copilot-darwin-x64",
+    "hash": "sha256-mm3wQZgIJfx9TywWkqC1FLpxyaE/GO8FP2ev109Pk4o="
+  },
+  "aarch64-darwin": {
+    "name": "copilot-darwin-arm64",
+    "hash": "sha256-gbsjC8hIzk1kBJq9STxemKOM4b423LNfdyI6/eIuhf4="
+  }
+}
diff --git a/pkgs/by-name/gi/github-copilot-cli/update.sh b/pkgs/by-name/gi/github-copilot-cli/update.sh
new file mode 100755
index 000000000000..c7bfd9fa50ed
--- /dev/null
+++ b/pkgs/by-name/gi/github-copilot-cli/update.sh
@@ -0,0 +1,46 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+SOURCES_FILE="$ROOT/sources.json"
+
+LATEST_TAG=$(curl -s https://api.github.com/repos/github/copilot-cli/releases/latest | jq -r .tag_name)
+
+if [ -z "$LATEST_TAG" ] || [ "$LATEST_TAG" = "null" ]; then
+  echo "Failed to fetch latest release from GitHub API"
+  exit 1
+fi
+
+VERSION="${LATEST_TAG#v}"
+
+echo "Updating to version $VERSION"
+
+# Create a temporary file for the JSON content
+TMP_FILE=$(mktemp)
+
+jq -n --arg v "$VERSION" '{version: $v}' > "$TMP_FILE"
+
+process_platform() {
+  local system="$1"
+  local name="$2"
+  local url="https://github.com/github/copilot-cli/releases/download/v${VERSION}/${name}.tar.gz"
+
+  echo "Processing $system..."
+
+  hash=$(nix-prefetch-url --type sha256 "$url")
+  sri_hash=$(nix hash convert --to sri --hash-algo sha256 "$hash")
+
+  jq --arg sys "$system" --arg n "$name" --arg h "$sri_hash" '. + {($sys): {name: $n, hash: $h}}' \
+    "$TMP_FILE" > "${TMP_FILE}.tmp" && mv "${TMP_FILE}.tmp" "$TMP_FILE"
+}
+
+process_platform "x86_64-linux" "copilot-linux-x64"
+process_platform "aarch64-linux" "copilot-linux-arm64"
+process_platform "x86_64-darwin" "copilot-darwin-x64"
+process_platform "aarch64-darwin" "copilot-darwin-arm64"
+
+mv "$TMP_FILE" "$SOURCES_FILE"
+
+echo "Updated sources.json successfully."
