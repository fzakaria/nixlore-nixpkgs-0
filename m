From: "Pradyuman Vig" <me@pmn.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] work-louder-input: init at 0.18.0
Date: Mon, 03 Aug 2026 00:44:01 +0000
Message-ID: <548626.patch.496765307cce@nixpkgs.nixlore.dev>
In-Reply-To: <548626@nixpkgs.nixlore.dev>
References: <548626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548626/commits/496765307cce107d70ea84e591e3057c3eb69b61
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/work-louder-input/package.nix | 58 +++++++++++++++++++
 pkgs/by-name/wo/work-louder-input/update.sh   | 18 ++++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/wo/work-louder-input/package.nix
 create mode 100755 pkgs/by-name/wo/work-louder-input/update.sh

diff --git a/pkgs/by-name/wo/work-louder-input/package.nix b/pkgs/by-name/wo/work-louder-input/package.nix
new file mode 100644
index 000000000000..f1ce81aaa3fc
--- /dev/null
+++ b/pkgs/by-name/wo/work-louder-input/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  re-plistbuddy,
+  versionCheckHook,
+  writeShellScript,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "work-louder-input";
+  version = "0.18.0";
+
+  src = fetchurl {
+    url = "https://github.com/worklouder/input-releases/releases/download/v${finalAttrs.version}/input-${finalAttrs.version}-arm64.dmg";
+    hash = "sha512-wWqOccCNrV84/kedxHBZrvZ9nndWVHuzNaEAGEyOO/iCVMOkh1gixtAPexlZb/KVGjOsMwBX74lTH2vOaevJHQ==";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = ".";
+
+  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R input.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = writeShellScript "version-check" ''
+    ${lib.getExe' re-plistbuddy "PlistBuddy"} -c "Print :CFBundleShortVersionString" "$1"
+  '';
+  versionCheckProgramArg = [
+    "${placeholder "out"}/Applications/input.app/Contents/Info.plist"
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Keyboard configurator for Work Louder devices";
+    homepage = "https://worklouder.cc/input";
+    changelog = "https://github.com/worklouder/input-releases/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ pradyuman ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/wo/work-louder-input/update.sh b/pkgs/by-name/wo/work-louder-input/update.sh
new file mode 100755
index 000000000000..fa2ce2ff1d7c
--- /dev/null
+++ b/pkgs/by-name/wo/work-louder-input/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix
+#!nix shell -f ``<nixpkgs>`` common-updater-scripts curl jq yq-go -c bash
+
+set -euo pipefail
+
+manifest="$(
+  curl -fsSL https://github.com/worklouder/input-releases/releases/latest/download/latest-mac.yml \
+    | yq -o=json
+)"
+version="$(jq -r '.version' <<<"$manifest")"
+hash="$(
+  jq -r \
+    --arg filename "input-${version}-arm64.dmg" \
+    '.files[] | select(.url == $filename) | "sha512-\(.sha512)"' \
+    <<<"$manifest"
+)"
+
+update-source-version work-louder-input "$version" "$hash"
