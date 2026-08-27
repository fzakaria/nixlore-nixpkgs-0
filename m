From: "schrobingus" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/76] openrct2: support darwin
Date: Thu, 27 Aug 2026 19:20:11 +0000
Message-ID: <557137.patch.39748eac906d@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/39748eac906d795f3cd811a047ab3fc9913de413
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 70 +++++++++++++++++++++++++++-
 1 file changed, 68 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 793a766a5e48..384426bf8f48 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -26,6 +26,7 @@
   libvorbis,
   libzip,
   makeWrapper,
+  makeBinaryWrapper,
   nlohmann_json,
   openssl,
   pkg-config,
@@ -88,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     unzip
     makeWrapper
+    makeBinaryWrapper
     versionCheckHook
   ];
 
@@ -124,6 +126,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "DOWNLOAD_OPENSFX" false)
     (lib.cmakeBool "DOWNLOAD_TITLE_SEQUENCES" false)
     (lib.cmakeBool "DISABLE_DISCORD_RPC" (!withDiscordRpc))
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    (lib.cmakeBool "MACOS_USE_DEPENDENCIES" false)
+    (lib.cmakeBool "MACOS_BUNDLE" true)
   ];
 
   postUnpack = ''
@@ -132,6 +138,56 @@ stdenv.mkDerivation (finalAttrs: {
     unzip -o ${finalAttrs.passthru.assets.openmusic} -d $sourceRoot/data
     unzip -o ${finalAttrs.passthru.assets.opensfx} -d $sourceRoot/data
     unzip -o ${finalAttrs.passthru.assets.title-sequences} -d $sourceRoot/data/sequence
+  ''
+  + lib.optionalString stdenv.isDarwin ''
+    mkdir -p $sourceRoot/build/object $sourceRoot/build/sequence
+    unzip -o ${finalAttrs.passthru.assets.objects} -d $sourceRoot/build/object
+    unzip -o ${finalAttrs.passthru.assets.title-sequences} -d $sourceRoot/build/sequence
+    unzip -o ${finalAttrs.passthru.assets.opensfx} -d $sourceRoot/build
+    unzip -o ${finalAttrs.passthru.assets.openmusic} -d $sourceRoot/build
+    printf '%s' "${finalAttrs.passthru.assets.objects.url}" > $sourceRoot/build/object/objects.zip.zipversion
+    printf '%s' "${finalAttrs.passthru.assets.title-sequences.url}" > $sourceRoot/build/sequence/title-sequences.zip.zipversion
+    printf '%s' "${finalAttrs.passthru.assets.opensfx.url}" > $sourceRoot/build/opensound.zip.zipversion
+    printf '%s' "${finalAttrs.passthru.assets.openmusic.url}" > $sourceRoot/build/openmusic.zip.zipversion
+  '';
+
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    # MACOS_BUNDLE (to build a .APP) is tied to MACOS_USE_DEPENDENCIES by default.
+    # Decouple the two variables so that we can use resources downloaded from Nix.
+    sed -i \
+      -e 's/^CMAKE_DEPENDENT_OPTION(MACOS_BUNDLE.*/option(MACOS_BUNDLE "Build macOS application bundle (OpenRCT2.app)" ON)/' \
+      -e '/"MACOS_USE_DEPENDENCIES; NOT DISABLE_GUI" OFF)/d' \
+      CMakeLists.txt
+    sed -i '/^if (MACOS_USE_DEPENDENCIES)$/i include(cmake/download.cmake)' CMakeLists.txt
+
+    # Clang 21 on Nixpkgs will provide a broken Foundation module, as of now.
+    # The Apple Obj-C modules requested are not explicitly required, so drop them.
+    sed -i 's/-x objective-c++ -fmodules/-x objective-c++/' \
+      src/openrct2/CMakeLists.txt \
+      src/openrct2-ui/CMakeLists.txt
+
+    # `fixup_bundle` will inherit mismatched dependencies relative to compilation.
+    # Hence, disable `fixup_bundle` for Darwin builds.
+    substituteInPlace src/openrct2-ui/CMakeLists.txt \
+        --replace-fail 'fixup_bundle(''${CMAKE_BINARY_DIR}/''${MACOS_APP_NAME} \"\" \"\")' \
+                       '# fixup_bundle disabled for Nix builds'
+
+    # sdl2-compat is the default for SDL2 in Nixpkgs, which has issues on Darwin.
+    # Set OpenGL as the default renderer in Darwin to bypass them.
+    substituteInPlace src/openrct2/config/Config.cpp \
+        --replace-fail 'DrawingEngine::SoftwareWithHardwareDisplay, Enum_DrawingEngine)' \
+                       'DrawingEngine::OpenGL, Enum_DrawingEngine)'
+
+    # Wrapping with --rct*-data-path will not work on Darwin for OpenRCT2.app.
+    # This simply sets that data path as the default in source, if defined.
+    ${lib.optionalString (rct1Path != null) ''
+      substituteInPlace src/openrct2/config/Config.cpp \
+          --replace-fail 'GetString("rct1_path", "")' 'GetString("rct1_path", "${rct1Path}")'
+    ''}
+    ${lib.optionalString (rct2Path != null) ''
+      substituteInPlace src/openrct2/config/Config.cpp \
+          --replace-fail 'GetString("rct2_path", "")' 'GetString("rct2_path", "${rct2Path}")'
+    ''}
   '';
 
   preConfigure =
@@ -147,7 +203,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  postInstall = ''
+  installPhase = lib.optionalString stdenv.isDarwin ''
+    runHook preInstall
+    mkdir -p $out/Applications $out/bin $out/share
+    cp -R OpenRCT2.app $out/Applications/
+    makeBinaryWrapper $out/Applications/OpenRCT2.app/Contents/MacOS/openrct2 $out/bin/openrct2
+    cp openrct2-cli $out/bin/openrct2-cli
+    ln -s $out/Applications/OpenRCT2.app/Contents/Resources $out/share/openrct2
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (!stdenv.isDarwin) ''
     wrapProgram $out/bin/openrct2 \
       ${lib.optionalString (rct1Path != null) "--add-flags '--rct1-data-path=\"${rct1Path}\"'"} \
       ${lib.optionalString (rct2Path != null) "--add-flags '--rct2-data-path=\"${rct2Path}\"'"}
@@ -183,7 +249,7 @@ stdenv.mkDerivation (finalAttrs: {
       kylerisse
     ];
     mainProgram = "openrct2";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
 })
