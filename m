From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] folia-major: 0.7.15 -> 0.7.25
Date: Sat, 31 Oct 2026 20:47:39 +0000
Message-ID: <581532.patch.201b2e7aed86@nixpkgs.nixlore.dev>
In-Reply-To: <581532@nixpkgs.nixlore.dev>
References: <581532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581532/commits/201b2e7aed8625f24ae4a1677a2f6ba0034ecafa
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/chthollyphile/folia-major/releases/tag/v0.7.25

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/fo/folia-major/folia-mnn.nix | 62 +++++++++++++++++++++++
 pkgs/by-name/fo/folia-major/package.nix   | 49 +++++++++++++++---
 pkgs/by-name/fo/folia-major/sources.json  | 16 ++++++
 pkgs/by-name/fo/folia-major/update.sh     | 43 ++++++++++++++++
 4 files changed, 162 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/fo/folia-major/folia-mnn.nix
 create mode 100644 pkgs/by-name/fo/folia-major/sources.json
 create mode 100755 pkgs/by-name/fo/folia-major/update.sh

diff --git a/pkgs/by-name/fo/folia-major/folia-mnn.nix b/pkgs/by-name/fo/folia-major/folia-mnn.nix
new file mode 100644
index 000000000000..88bebdb93184
--- /dev/null
+++ b/pkgs/by-name/fo/folia-major/folia-mnn.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+
+  version,
+  src,
+  meta,
+  sources,
+}:
+
+# Analysis model runtime, upstream builds it in build/buildMnnRuntime.mjs
+stdenv.mkDerivation (finalAttrs: {
+  pname = "folia-mnn";
+  inherit version src;
+
+  sourceRoot = "${finalAttrs.src.name}/native/folia-mnn";
+
+  # Fail early when sources.json is stale; regenerate it with update.sh
+  postPatch = ''
+    grep -qF "MNN_COMMIT = '${finalAttrs.passthru.mnnSrc.rev}'" ../../build/buildMnnRuntime.mjs
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "MNN_SOURCE_DIR" "${finalAttrs.passthru.mnnSrc}")
+    # Downloaded at configure time, and only used with the CPU_ENABLE_KLEIDIAI hint folia never sets
+    (lib.cmakeBool "MNN_KLEIDIAI" false)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 libfolia_mnn${stdenv.hostPlatform.extensions.sharedLibrary} -t $out/lib
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.mnnSrc = fetchFromGitHub {
+    owner = "alibaba";
+    repo = "MNN";
+    inherit (sources.mnn) rev hash;
+  };
+
+  meta =
+    removeAttrs meta [
+      "mainProgram"
+      "sourceProvenance"
+    ]
+    // {
+      description = "MNN based audio analysis runtime of Folia";
+      homepage = "https://github.com/chthollyphile/folia-major/tree/${finalAttrs.src.tag}/native/folia-mnn";
+      license = with lib.licenses; [
+        agpl3Only
+        # MNN
+        asl20
+      ];
+    };
+})
diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index eec745c2fb87..4acfe06f9037 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -3,12 +3,14 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchurl,
+  callPackage,
   jq,
   imagemagick,
   makeWrapper,
+  autoPatchelfHook,
   electron,
   ffmpeg_8,
-  nix-update-script,
 }:
 
 let
@@ -25,7 +27,7 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "folia-major";
-  version = "0.7.15";
+  version = "0.7.25";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -34,17 +36,21 @@ buildNpmPackage (finalAttrs: {
     owner = "chthollyphile";
     repo = "folia-major";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TzplbxRUH10bSvV6gnRkaZJfp91TQq21pvN5haTFYfM=";
+    hash = "sha256-8I8ho3xu/sbecjAuCL7VXJuyv98LEUomoROHbdPTV6g=";
   };
 
-  npmDepsHash = "sha256-7SXUneDyMmqMzyEI/oXTGVD4FOq1pQf/aSS995fz9oU=";
+  npmDepsHash = "sha256-4T7zzNbG16pt+WniPayEdxQvYJ53Ebq44iODN2csZG4=";
 
   nativeBuildInputs = [
     jq
     makeWrapper
   ]
+  # koffi and node-librespot ship prebuilt addons linking libstdc++, which electron does not load
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ imagemagick ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ (lib.getLib stdenv.cc.cc) ];
+
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     ELECTRON_DEV = "false";
@@ -58,11 +64,11 @@ buildNpmPackage (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # workaround for https://github.com/electron/electron/issues/31121
-    substituteInPlace electron/main.cjs \
+    substituteInPlace electron/main.cjs electron/ffmpeg.cjs electron/analysis/mnn.cjs electron/modSystem/discovery.cjs \
       --replace-fail "process.resourcesPath" "'${resourcesDir}'"
   '';
 
-  # beforePack downloads ffmpeg; stage it here instead
+  # beforePack downloads ffmpeg and the models and builds MNN; stage them here instead
   preBuild = ''
     jq 'del(.build.beforePack, .build.generateUpdatesFilesForAllChannels)' package.json > package.json.tmp
     mv package.json.tmp package.json
@@ -71,11 +77,24 @@ buildNpmPackage (finalAttrs: {
     # afterPack verifies a Koffi copy that only beforePack downloads
     jq 'del(.build.afterPack) | .build.mac.icon = "build/icon.icns"' package.json > package.json.tmp
     mv package.json.tmp package.json
+    # Without afterPack, prune the other platforms' prebuilds ourselves
+    find node_modules/@lox-audioserver/node-librespot/prebuilds -mindepth 1 -maxdepth 1 \
+      ! -name darwin-${arch} -exec rm -r {} +
     magick build/icon.png build/icon.icns
   ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # autoPatchelf cannot satisfy the musl variant
+    rm -r node_modules/@koromix/koffi-*/musl_*
+  ''
   + ''
-    mkdir -p build/ffmpeg/${platformDir}
+    mkdir -p build/ffmpeg/${platformDir} build/mnn/${platformDir} models
     ln -s ${lib.getExe' ffmpeg_8 "ffmpeg"} build/ffmpeg/${platformDir}/ffmpeg
+    ln -s ${finalAttrs.passthru.folia-mnn}/lib/* build/mnn/${platformDir}/
+    ${lib.concatMapStrings (model: ''
+      ln -s ${model} models/${model.name}
+    '') finalAttrs.passthru.models}
+    # verifies the staged models against shared/modelManifest.json
+    node build/fetchModels.mjs
   '';
 
   postBuild = ''
@@ -118,7 +137,16 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+  passthru = {
+    folia-mnn = callPackage ./folia-mnn.nix {
+      inherit (finalAttrs) version src meta;
+      inherit (finalAttrs.passthru) sources;
+    };
+    models = map fetchurl finalAttrs.passthru.sources.models;
+
+    sources = lib.importJSON ./sources.json;
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Lyrics Reimagine desktop app";
@@ -126,6 +154,11 @@ buildNpmPackage (finalAttrs: {
     downloadPage = "https://github.com/chthollyphile/folia-major/releases";
     changelog = "https://github.com/chthollyphile/folia-major/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      # prebuilt node addons of koffi and node-librespot
+      binaryNativeCode
+    ];
     mainProgram = "folia-major";
     maintainers = with lib.maintainers; [ chillcicada ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/fo/folia-major/sources.json b/pkgs/by-name/fo/folia-major/sources.json
new file mode 100644
index 000000000000..f227972786fc
--- /dev/null
+++ b/pkgs/by-name/fo/folia-major/sources.json
@@ -0,0 +1,16 @@
+{
+  "mnn": {
+    "rev": "d407447ed56c4121a11ccbd266dc184ca1ead0c2",
+    "hash": "sha256-Ai8W9Aj462fZVBoV7SbyeO2lAA8J7xTV4RTrT20H6So="
+  },
+  "models": [
+    {
+      "url": "https://github.com/chthollyphile/folia-major/releases/download/models-v1/beat_this-wgsl.bin",
+      "hash": "sha256-Y2WuW6LkKSJ3LaAfv9C96N0gtzYqZ5AY54pfJR/oqWc="
+    },
+    {
+      "url": "https://github.com/chthollyphile/folia-major/releases/download/models-v1/htdemucs-wgsl.bin",
+      "hash": "sha256-J9UzGnSk4jsYFys9WdA3jmmP15vA0P7TMW2nfjo32NE="
+    }
+  ]
+}
diff --git a/pkgs/by-name/fo/folia-major/update.sh b/pkgs/by-name/fo/folia-major/update.sh
new file mode 100755
index 000000000000..9610645dde0f
--- /dev/null
+++ b/pkgs/by-name/fo/folia-major/update.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash coreutils gnugrep jq nix nix-update
+# shellcheck shell=bash
+
+set -euo pipefail
+
+attr=${UPDATE_NIX_ATTR_PATH:-folia-major}
+dir=$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")
+sources="$dir/sources.json"
+cd "$dir/../../../.."
+
+nix-update "$attr" --use-github-releases
+
+src=$(nix-build --no-out-link -A "$attr.src")
+
+to_sri() {
+  nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$1"
+}
+
+prefetch_unpack() {
+  to_sri "$(nix-prefetch-url --unpack "$1")"
+}
+
+# MNN, see build/buildMnnRuntime.mjs
+mnn_rev=$(grep -oP "MNN_COMMIT = '\K[0-9a-f]{40}" "$src/build/buildMnnRuntime.mjs")
+mnn_hash=$(prefetch_unpack "https://github.com/alibaba/MNN/archive/$mnn_rev.tar.gz")
+
+# Models, see shared/modelManifest.json
+manifest="$src/shared/modelManifest.json"
+mirror=$(jq -r '.mirrors[] | select(startswith("https://github.com/chthollyphile/folia-major/"))' "$manifest")
+models='[]'
+while IFS=$'\t' read -r file sha256; do
+  models=$(jq -c \
+    --arg url "${mirror/\{file\}/$file}" \
+    --arg hash "$(to_sri "$sha256")" \
+    '. + [{ url: $url, hash: $hash }]' <<<"$models")
+done < <(jq -r '.models[] | [.file, .sha256] | @tsv' "$manifest")
+
+jq -n \
+  --arg rev "$mnn_rev" \
+  --arg hash "$mnn_hash" \
+  --argjson models "$models" \
+  '{ mnn: { rev: $rev, hash: $hash }, models: $models }' >"$sources"
