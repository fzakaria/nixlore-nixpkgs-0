From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwen-code-bin: init at 0.0.12
Date: Sun, 14 Sep 2025 08:09:10 +0000
Message-ID: <442843.patch.8c8f0db754bf@nixpkgs.nixlore.dev>
In-Reply-To: <442843@nixpkgs.nixlore.dev>
References: <442843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442843/commits/8c8f0db754bf34303f9dfeb23b3d9e365dd081c5
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwen-code-bin/package.nix | 51 ++++++++++++++++++
 pkgs/by-name/qw/qwen-code-bin/update.sh   | 64 +++++++++++++++++++++++
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/qw/qwen-code-bin/package.nix
 create mode 100755 pkgs/by-name/qw/qwen-code-bin/update.sh

diff --git a/pkgs/by-name/qw/qwen-code-bin/package.nix b/pkgs/by-name/qw/qwen-code-bin/package.nix
new file mode 100644
index 000000000000..f13843edc5a8
--- /dev/null
+++ b/pkgs/by-name/qw/qwen-code-bin/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  nodejs,
+  fetchurl,
+  stdenvNoCC,
+  makeWrapper,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "qwen-code-bin";
+  version = "0.0.12";
+
+  src = fetchurl {
+    url = "https://github.com/QwenLM/qwen-code/releases/download/v${finalAttrs.version}/gemini.js";
+    hash = "sha256-QzvlPP8DYK/tOinn5glTZWvjgACP1SrR6V1QgK5FrgU=";
+  };
+
+  dontUnpack = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    nodejs
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp "$src" ./qwen
+    install -D "qwen" "$out/bin/qwen"
+    # Suppress deprecation warnings
+    wrapProgram "$out/bin/qwen" \
+      --set NODE_OPTIONS "--no-deprecation"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Coding agent that lives in the digital world";
+    homepage = "https://github.com/QwenLM/qwen-code";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lonerOrz ];
+    mainProgram = "qwen";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+})
diff --git a/pkgs/by-name/qw/qwen-code-bin/update.sh b/pkgs/by-name/qw/qwen-code-bin/update.sh
new file mode 100755
index 000000000000..437251e45194
--- /dev/null
+++ b/pkgs/by-name/qw/qwen-code-bin/update.sh
@@ -0,0 +1,64 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash --pure --keep GITHUB_TOKEN -p curl jq cacert nix
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+NIX_FILE="package.nix"
+GITHUB_REPO="QwenLM/qwen-code"
+ASSET_NAME="gemini.js"
+REV_PREFIX="v"
+
+CURRENT_VER=$(grep -oP 'version = "\K[^"]+' "${NIX_FILE}" || {
+  echo "Error: Failed to extract version" >&2
+  exit 1
+})
+
+API_URL="https://api.github.com/repos/${GITHUB_REPO}/releases"
+
+AUTH=()
+if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+  AUTH=(-u "$GITHUB_TOKEN:x-oauth-basic")
+  echo "Using GITHUB_TOKEN for authenticated requests"
+else
+  echo "No GITHUB_TOKEN set, using anonymous access (rate limited to 60 requests/hour)"
+fi
+
+RELEASE_JSON=$(curl --fail -s "${AUTH[@]}" "${API_URL}" || {
+  echo "Error: Failed to fetch GitHub releases" >&2
+  exit 1
+})
+
+LATEST_VER=$(echo "${RELEASE_JSON}" | jq -r '
+  map(select(.prerelease == false and .draft == false))
+  | map(select(.tag_name | test("-") | not))
+  | sort_by(.created_at)
+  | last
+  | .tag_name // empty
+')
+
+if [[ -z "${LATEST_VER}" ]]; then
+  echo "Error: No stable release found" >&2
+  exit 1
+fi
+
+LATEST_VER="${LATEST_VER#"${REV_PREFIX}"}"
+
+[[ "${LATEST_VER}" == "${CURRENT_VER}" ]] && {
+  echo "Already up-to-date: ${CURRENT_VER}"
+  exit 0
+}
+
+ASSET_URL=$(echo "${RELEASE_JSON}" | jq -r ".[] | select(.tag_name == \"${REV_PREFIX}${LATEST_VER}\") | .assets[] | select(.name == \"${ASSET_NAME}\") | .browser_download_url")
+[[ -z "${ASSET_URL}" ]] && {
+  echo "Error: Asset ${ASSET_NAME} not found for version ${LATEST_VER}" >&2
+  exit 1
+}
+
+RAW_HASH=$(nix-prefetch-url "${ASSET_URL}")
+LATEST_HASH=$(nix hash to-base64 "sha256:$RAW_HASH")
+
+sed -i "s|hash = \"[^\"]*\"|hash = \"sha256-${LATEST_HASH}\"|g" "${NIX_FILE}"
+sed -i "s|version = \"${CURRENT_VER}\"|version = \"${LATEST_VER}\"|g" "${NIX_FILE}"
+
+echo "Successfully updated to version ${LATEST_VER}"
