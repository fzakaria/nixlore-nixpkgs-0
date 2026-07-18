From: "can" <medet@canakus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cline: init at 3.0.44
Date: Sat, 18 Jul 2026 14:10:54 +0000
Message-ID: <543246.patch.0edbe3e2afa9@nixpkgs.nixlore.dev>
In-Reply-To: <543246@nixpkgs.nixlore.dev>
References: <543246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543246/commits/0edbe3e2afa966e79db87df50f218bca4196a517
X-GitHub-Login: medetcan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Cline CLI (cline) — an autonomous coding agent for the terminal.

Cline's CLI is distributed as standalone Bun-compiled binaries published to npm
as per-platform packages (@cline/cli-<os>-<arch>), with a thin cline wrapper
package that resolves the correct binary via optionalDependencies.

Notes:
- Binary and assets are installed together under $out/libexec/cline and wrapped.
- Linux: autoPatchelfHook patches the ELF; libsecret provided via LD_LIBRARY_PATH.
- Darwin: autoSignDarwinBinariesHook re-signs the store-invalidated binary.
- dontStrip = true because the embedded Bun runtime must not be stripped.
- Self-updater disabled (CLINE_NO_AUTO_UPDATE=1) since the store is immutable.
- x86_64-darwin is intentionally excluded (support dropped in nixpkgs).

Assisted-by: Claude Opus 4.8
Assisted-by: MiMo-v2.5
---
 pkgs/by-name/cl/cline/manifest.json |  14 ++++
 pkgs/by-name/cl/cline/package.nix   | 111 ++++++++++++++++++++++++++++
 pkgs/by-name/cl/cline/update.sh     |  26 +++++++
 3 files changed, 151 insertions(+)
 create mode 100644 pkgs/by-name/cl/cline/manifest.json
 create mode 100644 pkgs/by-name/cl/cline/package.nix
 create mode 100755 pkgs/by-name/cl/cline/update.sh

diff --git a/pkgs/by-name/cl/cline/manifest.json b/pkgs/by-name/cl/cline/manifest.json
new file mode 100644
index 000000000000..9ace43d783ad
--- /dev/null
+++ b/pkgs/by-name/cl/cline/manifest.json
@@ -0,0 +1,14 @@
+{
+  "version": "3.0.44",
+  "platforms": {
+    "darwin-arm64": {
+      "hash": "sha256-BxmUpOg+8vZ4oTUgsibamefO6Vny+dSKdeGcwK+YXy8="
+    },
+    "linux-arm64": {
+      "hash": "sha256-dtO6yZZ7J3DhdEopd000ykyFMQP9IAB8kgzRCMQDzCs="
+    },
+    "linux-x64": {
+      "hash": "sha256-cLFWMX5K+aiH050VCr9CWYbvbXi4cNlysbJlTkqP83U="
+    }
+  }
+}
diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
new file mode 100644
index 000000000000..96c113f69afc
--- /dev/null
+++ b/pkgs/by-name/cl/cline/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  autoPatchelfHook,
+  libsecret,
+  ripgrep,
+  git,
+  xdg-utils,
+  darwin,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+let
+  stdenv = stdenvNoCC;
+  manifest = lib.importJSON ./manifest.json;
+  platformKey = "${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch}";
+  platformManifestEntry =
+    manifest.platforms.${platformKey}
+      or (throw "cline: unsupported platform ${stdenv.hostPlatform.system}");
+  binaryName = "cline";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cline";
+  inherit (manifest) version;
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/@cline/cli-${platformKey}/-/cli-${platformKey}-${finalAttrs.version}.tgz";
+    inherit (platformManifestEntry) hash;
+  };
+
+  # The npm tarball unpacks into ./package
+  sourceRoot = "package";
+
+  # The compiled binary embeds the Bun runtime; stripping breaks it.
+  dontStrip = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isElf [
+    libsecret
+  ];
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # The binary resolves adjacent asset directories (cline-hub/webview,
+    # extensions) relative to its own path (process.execPath), so keep the
+    # binary and its assets together under libexec.
+    mkdir -p "$out/libexec/cline"
+    cp -r bin "$out/libexec/cline/bin"
+    if [ -d cline-hub ]; then
+      cp -r cline-hub "$out/libexec/cline/cline-hub"
+    fi
+    if [ -d extensions ]; then
+      cp -r extensions "$out/libexec/cline/extensions"
+    fi
+    chmod 755 "$out/libexec/cline/bin/${binaryName}"
+
+    makeWrapper "$out/libexec/cline/bin/${binaryName}" "$out/bin/cline" \
+      --set-default CLINE_NO_AUTO_UPDATE 1 \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [
+            ripgrep
+            git
+          ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ]
+        )
+      } \
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}
+      ''}
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Autonomous coding agent CLI capable of creating/editing files, running commands, and using the browser";
+    homepage = "https://cline.bot";
+    changelog = "https://github.com/cline/cline/blob/main/apps/cli/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ medetcan ];
+    mainProgram = "cline";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/cl/cline/update.sh b/pkgs/by-name/cl/cline/update.sh
new file mode 100755
index 000000000000..263697f23f1c
--- /dev/null
+++ b/pkgs/by-name/cl/cline/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix
+#!nix shell --ignore-environment .#cacert .#coreutils .#curl .#jq .#nix .#bash --command bash
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+VERSION="${1:-$(curl -fsSL https://registry.npmjs.org/cline/latest | jq -r .version)}"
+
+echo "Updating cline to ${VERSION}"
+
+platforms=(darwin-arm64 linux-arm64 linux-x64)
+
+entries=""
+for platform in "${platforms[@]}"; do
+  url="https://registry.npmjs.org/@cline/cli-${platform}/-/cli-${platform}-${VERSION}.tgz"
+  echo "Prefetching ${url}" >&2
+  hash=$(nix store prefetch-file --json "$url" | jq -r .hash)
+  entries=$(jq -n --argjson acc "${entries:-{}}" --arg k "$platform" --arg h "$hash" \
+    '$acc + { ($k): { hash: $h } }')
+done
+
+jq -n --arg version "$VERSION" --argjson platforms "$entries" \
+  '{ version: $version, platforms: $platforms }' > manifest.json
+
+echo "Wrote manifest.json for cline ${VERSION}"
