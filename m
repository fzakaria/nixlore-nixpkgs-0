From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] folia-major: 0.7.25 -> 0.8.2
Date: Sat, 31 Oct 2026 20:47:44 +0000
Message-ID: <581532.patch.ea029dc40aa7@nixpkgs.nixlore.dev>
In-Reply-To: <581532@nixpkgs.nixlore.dev>
References: <581532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581532/commits/ea029dc40aa7d10e31b7941b2d2ad54f691b36bf
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Hydrogen
---
 pkgs/by-name/fo/folia-major/package.nix  | 38 +++++++++++++++++-------
 pkgs/by-name/fo/folia-major/sources.json |  4 +++
 pkgs/by-name/fo/folia-major/update.sh    |  9 +++++-
 3 files changed, 40 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index 87b1d23ea301..2e016d7318a8 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -9,6 +9,7 @@
   windowtolayer,
   jq,
   imagemagick,
+  swift,
   makeWrapper,
   autoPatchelfHook,
   electron,
@@ -29,7 +30,7 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "folia-major";
-  version = "0.7.25";
+  version = "0.8.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,10 +44,10 @@ buildNpmPackage (finalAttrs: {
       git -C "$out" rev-parse HEAD > "$out/COMMIT"
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
-    hash = "sha256-GcRFIJpBlBdX7cUO9Yzp3oYXEx2QGz5WW4Yv1r0S2G4=";
+    hash = "sha256-eW0psVSK28i+LhSR4yy8x+R4pDgzoeKMuuBevxRzmSo=";
   };
 
-  npmDepsHash = "sha256-4T7zzNbG16pt+WniPayEdxQvYJ53Ebq44iODN2csZG4=";
+  npmDepsHash = "sha256-2NkpJUa2v7KeeAtUWn+3DFEbUmPGD3oDspOMa+9CgVY=";
 
   nativeBuildInputs = [
     jq
@@ -54,7 +55,10 @@ buildNpmPackage (finalAttrs: {
   ]
   # koffi and node-librespot ship prebuilt addons linking libstdc++, which electron does not load
   ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ imagemagick ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    imagemagick
+    swift
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ (lib.getLib stdenv.cc.cc) ];
 
@@ -98,6 +102,8 @@ buildNpmPackage (finalAttrs: {
 
     mkdir -p build/mac-helper/darwin-${arch}
     ln -s ${finalAttrs.passthru.folia-click-guard}/lib/* build/mac-helper/darwin-${arch}/
+
+    node -e "require('./sources/appleMusic/native/macos/prepareBundle.cjs').prepareMacCompanion({ arch: '${arch}', projectRoot: process.cwd() })"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # autoPatchelf cannot satisfy the musl variant
@@ -112,15 +118,23 @@ buildNpmPackage (finalAttrs: {
     ln -s ${lib.getExe finalAttrs.passthru.windowtolayer} build/windowtolayer
     ln -s ${finalAttrs.passthru.windowtolayer.src}/COPYING build/windowtolayer-COPYING
   ''
+  + lib.concatMapStrings (model: ''
+    ln -s ${model} models/${model.name}
+  '') finalAttrs.passthru.models
+  # verifies the staged models against shared/modelManifest.json
   + ''
-    ${lib.concatMapStrings (model: ''
-      ln -s ${model} models/${model.name}
-    '') finalAttrs.passthru.models}
-    # verifies the staged models against shared/modelManifest.json
     node build/fetchModels.mjs
-  '';
+  ''
+  +
+    lib.optionalString
+      (stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64))
+      ''
+        STEAM_AUDIO_ZIP=${finalAttrs.passthru.steam-audio} node build/fetchSteamAudio.mjs
+      '';
 
   postBuild = ''
+    npm run sources:build
+
     cp -r ${electron.dist} electron-dist
     chmod -R u+w electron-dist
 
@@ -182,6 +196,10 @@ buildNpmPackage (finalAttrs: {
         ) finalAttrs.passthru.sources.windowtolayer.patches;
     });
     models = map fetchurl finalAttrs.passthru.sources.models;
+    steam-audio = fetchurl {
+      url = "https://github.com/ValveSoftware/steam-audio/releases/download/v${finalAttrs.passthru.sources.steamAudio.version}/steamaudio_${finalAttrs.passthru.sources.steamAudio.version}.zip";
+      inherit (finalAttrs.passthru.sources.steamAudio) hash;
+    };
 
     sources = lib.importJSON ./sources.json;
     updateScript = ./update.sh;
@@ -195,7 +213,7 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.agpl3Only;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
-      # prebuilt node addons of koffi and node-librespot
+      # prebuilt node addons of koffi and node-librespot, and the Steam Audio SDK
       binaryNativeCode
     ];
     mainProgram = "folia-major";
diff --git a/pkgs/by-name/fo/folia-major/sources.json b/pkgs/by-name/fo/folia-major/sources.json
index 2ac1efc9f351..d8edb12764e7 100644
--- a/pkgs/by-name/fo/folia-major/sources.json
+++ b/pkgs/by-name/fo/folia-major/sources.json
@@ -3,6 +3,10 @@
     "rev": "d407447ed56c4121a11ccbd266dc184ca1ead0c2",
     "hash": "sha256-Ai8W9Aj462fZVBoV7SbyeO2lAA8J7xTV4RTrT20H6So="
   },
+  "steamAudio": {
+    "version": "4.8.1",
+    "hash": "sha256-Sgql7BF2848LCZOjfCJZ2ehvJ+ItXiT4PsTDy5odVEk="
+  },
   "models": [
     {
       "url": "https://github.com/chthollyphile/folia-major/releases/download/models-v1/beat_this-wgsl.bin",
diff --git a/pkgs/by-name/fo/folia-major/update.sh b/pkgs/by-name/fo/folia-major/update.sh
index dcd834cd1640..655764d03feb 100755
--- a/pkgs/by-name/fo/folia-major/update.sh
+++ b/pkgs/by-name/fo/folia-major/update.sh
@@ -25,6 +25,11 @@ prefetch_unpack() {
 mnn_rev=$(grep -oP "MNN_COMMIT = '\K[0-9a-f]{40}" "$src/build/buildMnnRuntime.mjs")
 mnn_hash=$(prefetch_unpack "https://github.com/alibaba/MNN/archive/$mnn_rev.tar.gz")
 
+# Steam Audio, see build/fetchSteamAudio.mjs
+steam_audio_script="$src/build/fetchSteamAudio.mjs"
+steam_audio_version=$(grep -oP "STEAM_AUDIO_VERSION = '\\K[^']+" "$steam_audio_script")
+steam_audio_hash=$(to_sri "$(grep -oP "ZIP_SHA256 = '\\K[0-9a-f]{64}" "$steam_audio_script")")
+
 # Models, see shared/modelManifest.json
 manifest="$src/shared/modelManifest.json"
 mirror=$(jq -r '.mirrors[] | select(startswith("https://github.com/chthollyphile/folia-major/"))' "$manifest")
@@ -60,9 +65,11 @@ w2l=$(jq -c --argjson patches "$w2l_patches" '. + { patches: $patches }' <<<"$w2
 jq -n \
   --arg rev "$mnn_rev" \
   --arg hash "$mnn_hash" \
+  --arg steamAudioVersion "$steam_audio_version" \
+  --arg steamAudioHash "$steam_audio_hash" \
   --argjson models "$models" \
   --argjson windowtolayer "$w2l" \
-  '{ mnn: { rev: $rev, hash: $hash }, models: $models, windowtolayer: $windowtolayer }' >"$sources"
+  '{ mnn: { rev: $rev, hash: $hash }, steamAudio: { version: $steamAudioVersion, hash: $steamAudioHash }, models: $models, windowtolayer: $windowtolayer }' >"$sources"
 
 if [[ -z $(jq -r '.windowtolayer.cargoHash' "$sources") ]]; then
   cargo_hash=$(
