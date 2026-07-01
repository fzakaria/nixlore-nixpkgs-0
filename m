From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] koboldcpp: install desktop entry and licenses
Date: Wed, 01 Jul 2026 09:26:36 +0000
Message-ID: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338/commits/c35a372aa83b19580f491188efdf6b63cf2a780c
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 74eca3990614..bc6437f220c8 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -4,9 +4,12 @@
   buildPackages,
   cacert,
   cloudflared,
+  copyDesktopItems,
   coreutils,
   curl,
   fetchFromGitHub,
+  icoutils,
+  makeDesktopItem,
   stdenv,
   runtimeShell,
   replaceVars,
@@ -228,6 +231,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
+    copyDesktopItems
+    icoutils
     python3Packages.wrapPython
   ]
   ++ lib.optionals cublasSupport [
@@ -295,6 +300,29 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   buildFlags = builtLibraries;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "koboldcpp";
+      desktopName = "KoboldCpp (Launcher)";
+      comment = "Run GGML and GGUF models with the KoboldAI interface";
+      icon = "koboldcpp";
+      exec = "koboldcpp";
+      categories = [
+        "Utility"
+        "TextTools"
+      ];
+      keywords = [
+        "AI"
+        "GGML"
+        "GGUF"
+        "KoboldAI"
+        "LLM"
+      ];
+      startupNotify = true;
+      terminal = true;
+    })
+  ];
+
   installPhase = lib.concatStringsSep "\n" [
     ''
       runHook preInstall
@@ -308,6 +336,20 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       cp -r --no-preserve=mode embd_res kcpp_adapters -t "$installDir"
     ''
 
+    # Install the project licenses and icon alongside the generated desktop
+    # item
+    ''
+      install -Dm644 LICENSE.md ggml/src/GGML_LICENSE src/LLAMACPP_LICENSE \
+        otherarch/acestep/ACESTEP_LICENSE \
+        otherarch/audiocpp/upstream/AUDIOCPP_LICENSE \
+        otherarch/qwen3tts/QWEN3TTS_LICENSE otherarch/sdcpp/SDCPP_LICENSE \
+        otherarch/ttscpp/TTSCPP_LICENSE \
+        -t "$out/share/licenses/koboldcpp"
+      mkdir -p "$out/share/icons/hicolor/64x64/apps"
+      icotool --extract --index 1 \
+        --output "$out/share/icons/hicolor/64x64/apps/koboldcpp.png" niko.ico
+    ''
+
     (lib.optionalString metalSupport ''
       install -Dm755 ${
         metalFailsafe { inherit (finalAttrs) src version; }
@@ -349,6 +391,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     PYTHONPATH="$installDir" ${python3Packages.python.interpreter} -c \
       'from json_to_gbnf import SchemaConverter'
 
+    # Check the desktop integration artifacts added by this variant-independent
+    # package
+    test -f "$out/share/applications/koboldcpp.desktop"
+    test -f "$out/share/icons/hicolor/64x64/apps/koboldcpp.png"
+    test -f "$out/share/licenses/koboldcpp/LICENSE.md"
+    test -f "$out/share/licenses/koboldcpp/GGML_LICENSE"
+
     # Verify every selected backend was installed
     ${lib.concatMapStringsSep "\n" (name: ''
       test -f "$installDir/${name}.so"
@@ -386,6 +435,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       with lib.licenses;
       [
         agpl3Only
+        mit
+        asl20
       ]
       ++ lib.optional cublasSupport nvidiaCudaRedist;
     mainProgram = "koboldcpp";
