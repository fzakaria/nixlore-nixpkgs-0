From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openscreen: 1.4.0 -> 1.5.0
Date: Mon, 24 Aug 2026 22:37:58 +0000
Message-ID: <556241.patch.da2e9fc67dc3@nixpkgs.nixlore.dev>
In-Reply-To: <556241@nixpkgs.nixlore.dev>
References: <556241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556241/commits/da2e9fc67dc34500063cafc905a1eea1e2b93f3b
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscreen/package.nix | 39 ++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index a7da92664bae..15b75ec9e69f 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -7,28 +7,37 @@
   makeWrapper,
   makeDesktopItem,
   xcbuild,
-  electron_41,
+  electron_42,
   nodejs_22,
   nix-update-script,
+  fetchgit,
 }:
 let
-  electron = electron_41;
+  electron = electron_42;
   nodejs = nodejs_22;
+
+  # download model
+  xenovaWhisperTiny = fetchgit {
+    url = "https://huggingface.co/Xenova/whisper-tiny";
+    fetchLFS = true;
+    hash = "sha256-6v4CMUeFFLrN80gb7OxVv8EHIWg61Xx2khRjzhHvAnQ=";
+  };
+
 in
 buildNpmPackage (finalAttrs: {
   inherit nodejs;
 
   pname = "openscreen";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "siddharthvaddem";
     repo = "openscreen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZBWDQVYDXJ/IQGhlmscmCOMjpl03kVIdMoJXOW8OjUI=";
+    hash = "sha256-csGCSYfqhQaswn/qdFeX3wZsAYlwU7V30n90HJrKslY=";
   };
 
-  npmDepsHash = "sha256-SMAYgOwlZg9+/KZBUhVviOxEdMeL3Z2YdC8Hx8Q/ioY=";
+  npmDepsHash = "sha256-lx38H0qG5IrjQRekLG2N+x90Zq/emPfbxOo/qDSn7iE=";
 
   npmRebuildFlags = [ "--ignore-scripts" ]; # Prevent running `node-gyp build`
 
@@ -42,6 +51,25 @@ buildNpmPackage (finalAttrs: {
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
+  configurePhase = ''
+    runHook preConfigure
+
+    # Copy manually model files
+    mkdir -p caption-assets/models/Xenova/whisper-tiny
+    for el in config.json generation_config.json preprocessor_config.json tokenizer.json tokenizer_config.json \
+      added_tokens.json special_tokens_map.json normalizer.json merges.txt vocab.json quantize_config.json \
+      onnx/encoder_model_quantized.onnx onnx/decoder_model_merged_quantized.onnx; do
+
+        install -Dm644 "${xenovaWhisperTiny}/$el" "caption-assets/models/Xenova/whisper-tiny/$el"
+    done
+
+    # Disable download in script
+    substituteInPlace scripts/fetch-caption-model.mjs \
+      --replace-fail 'await download(`''${HF_BASE}/''${rel}`, path.join(modelDir, rel));' '/* skip */'
+
+    runHook postConfigure
+  '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -53,6 +81,7 @@ buildNpmPackage (finalAttrs: {
       cp -r ${electron.dist} electron-dist
       chmod -R u+w electron-dist
 
+
       # Disable code signing during build on macOS.
       # https://www.electron.build/code-signing-mac.html#how-to-disable-code-signing-during-the-build-process-on-macos
       npm exec electron-builder -- \
