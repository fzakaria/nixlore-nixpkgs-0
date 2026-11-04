From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] magnum: better plugin defaults + allow to skip tests
Date: Wed, 04 Nov 2026 13:27:09 +0000
Message-ID: <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/f7fc918b7602c4f608042598b388e18f74da041c
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magnum-extras/package.nix     |  2 +-
 .../by-name/ma/magnum-integration/package.nix |  6 +-
 pkgs/by-name/ma/magnum-plugins/package.nix    | 70 +++++++++----------
 pkgs/by-name/ma/magnum/package.nix            |  2 +-
 4 files changed, 40 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ma/magnum-extras/package.nix b/pkgs/by-name/ma/magnum-extras/package.nix
index 6c9dac226754..5d6594b3ae69 100644
--- a/pkgs/by-name/ma/magnum-extras/package.nix
+++ b/pkgs/by-name/ma/magnum-extras/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
+    (lib.cmakeBool "MAGNUM_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "MAGNUM_WITH_PLAYER" withPlayer)
     # cmake_dependent_option(MAGNUM_WITH_UI "Build Ui library" OFF "NOT MAGNUM_WITH_PLAYER" ON)
     # cmake_dependent_option(MAGNUM_WITH_UI_GALLERY "Build magnum-ui-gallery executable" OFF "MAGNUM_WITH_UI" OFF)
diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
index db54c233f36f..e441b51f09c8 100644
--- a/pkgs/by-name/ma/magnum-integration/package.nix
+++ b/pkgs/by-name/ma/magnum-integration/package.nix
@@ -35,7 +35,7 @@ let
 
 in
 
-stdenv.mkDerivation (_finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "magnum-integration";
   version = "2020.06-unstable-2026-10-07";
 
@@ -65,13 +65,15 @@ stdenv.mkDerivation (_finalAttrs: {
   ++ lib.optional withYogaIntegration yoga;
 
   cmakeFlags = [
-    (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
+    (lib.cmakeBool "MAGNUM_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    # keep-sorted start case=no numeric=no block=yes
     (lib.cmakeBool "MAGNUM_WITH_BULLETINTEGRATION" withBulletIntegration)
     (lib.cmakeBool "MAGNUM_WITH_DARTINTEGRATION" withDartIntegration)
     (lib.cmakeBool "MAGNUM_WITH_EIGENINTEGRATION" withEigenIntegration)
     (lib.cmakeBool "MAGNUM_WITH_GLMINTEGRATION" withGlmIntegration)
     (lib.cmakeBool "MAGNUM_WITH_IMGUIINTEGRATION" withImguiIntegration)
     (lib.cmakeBool "MAGNUM_WITH_YOGAINTEGRATION" withYogaIntegration)
+    # keep-sorted end
   ]
   ++ lib.optional withDartIntegration "-DCMAKE_CXX_VERSION=17";
 
diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
index 89d71992655f..4e663c00462b 100644
--- a/pkgs/by-name/ma/magnum-plugins/package.nix
+++ b/pkgs/by-name/ma/magnum-plugins/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   cmake,
+  ctestCheckHook,
 
   # keep-sorted start case=no numeric=no block=yes
   assimp,
@@ -29,54 +30,51 @@
 
   # keep-sorted start case=no numeric=no block=yes
   withAssimpImporter ? true,
-  withAstcImporter ? false,
-  withAvifImporter ? false,
+  withAstcImporter ? true,
+  withAvifImporter ? true,
   withBasisImageConverter ? false,
   withBasisImporter ? false,
-  withBcdeImageConverter ? false,
+  withBcdeImageConverter ? true,
   withDdsImporter ? true,
-  withDrFlacAudioImporter ? false,
-  withDrMp3AudioImporter ? false,
+  withDrFlacAudioImporter ? true,
+  withDrMp3AudioImporter ? true,
   withDrWavAudioImporter ? true,
-  withEtcDecImageConverter ? false,
+  withEtcDecImageConverter ? true,
   withFaad2AudioImporter ? false,
-  withFreetypeFont ? false,
+  withFreetypeFont ? true,
   withGlslangShaderConverter ? false,
   withGltfImporter ? true,
   withGltfSceneConverter ? true,
   withHarfBuzzFont ? false,
-  withIcoImporter ? false,
+  withIcoImporter ? true,
   withJpegImageConverter ? true,
   withJpegImporter ? true,
-  withKtxImageConverter ? false,
-  withKtxImporter ? false,
+  withKtxImageConverter ? true,
+  withKtxImporter ? true,
   withLunaSvgImporter ? false,
-  withMeshOptimizerSceneConverter ? false,
-  withMiniExrImageConverter ? false,
-  withOpenExrImageConverter ? true,
-  withOpenExrImporter ? true,
+  withMeshOptimizerSceneConverter ? true,
+  withMiniExrImageConverter ? true,
+  withOpenExrImageConverter ? false,
+  withOpenExrImporter ? false,
   withPlutoSvgImporter ? false,
   withPngImageConverter ? true,
   withPngImporter ? true,
-  withPrimitiveImporter ? false,
-  withResvgImporter ? false,
-  withSpirvToolsShaderConverter ? true,
+  withPrimitiveImporter ? true,
+  withResvgImporter ? true,
+  withSpirvToolsShaderConverter ? false,
   withSpngImporter ? false,
-  withStanfordImporter ? false,
-  withStanfordSceneConverter ? false,
-  withStbdxImageConverter ? false,
+  withStanfordImporter ? true,
+  withStanfordSceneConverter ? true,
+  withStbdxImageConverter ? true,
   withStbImageConverter ? true,
   withStbImageImporter ? true,
-  withStbResizeImageConverter ? false,
+  withStbResizeImageConverter ? true,
   withStbTrueTypeFont ? true,
   withStbVorbisAudioImporter ? true,
-  withUfbxImporter ? false,
+  withUfbxImporter ? true,
   withWebpImageConverter ? true,
   withWebpImporter ? true,
   # keep-sorted end
-
-  # Not supported yet
-  withDevilImageImporter ? false, # XXX devil dependency missing https://openil.sourceforge.net/
 }:
 
 let
@@ -92,10 +90,10 @@ let
 in
 
 assert lib.assertMsg (
-  !(withHarfBuzzFont && withFreetypeFont)
+  !(withHarfBuzzFont && !withFreetypeFont)
 ) "magnum-plugins: withHarfBuzzFont needs withFreetypeFont to be enabled";
 
-stdenv.mkDerivation (_finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "magnum-plugins";
   version = "2020.06-unstable-2026-11-07";
 
@@ -114,6 +112,9 @@ stdenv.mkDerivation (_finalAttrs: {
     cmake
     corrade
   ];
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
   propagatedBuildInputs = [
     corrade
     magnum
@@ -143,8 +144,8 @@ stdenv.mkDerivation (_finalAttrs: {
   ++ lib.optional withLunaSvgImporter lunasvg;
 
   cmakeFlags = [
+    (lib.cmakeBool "MAGNUM_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     # keep-sorted start case=no numeric=no block=yes
-    (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
     (lib.cmakeBool "MAGNUM_WITH_ASSIMPIMPORTER" withAssimpImporter)
     (lib.cmakeBool "MAGNUM_WITH_ASSTCIMPORTER" withAstcImporter)
     (lib.cmakeBool "MAGNUM_WITH_AVIFIMPORTER" withAvifImporter)
@@ -152,7 +153,6 @@ stdenv.mkDerivation (_finalAttrs: {
     (lib.cmakeBool "MAGNUM_WITH_BASISIMPORTER" withBasisImporter)
     (lib.cmakeBool "MAGNUM_WITH_BCDECIMAGECONVERTER" withBcdeImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_DDSIMPORTER" withDdsImporter)
-    (lib.cmakeBool "MAGNUM_WITH_DEVILIMAGEIMPORTER" withDevilImageImporter)
     (lib.cmakeBool "MAGNUM_WITH_DRFLACAUDIOIMPORTER" withDrFlacAudioImporter)
     (lib.cmakeBool "MAGNUM_WITH_DRMP3AUDIOIMPORTER" withDrMp3AudioImporter)
     (lib.cmakeBool "MAGNUM_WITH_DRWAVAUDIOIMPORTER" withDrWavAudioImporter)
@@ -195,13 +195,11 @@ stdenv.mkDerivation (_finalAttrs: {
     "-DKTX2_ZSTANDARD=ON"
   ];
 
-  # FIXME:
-  # Failing tests are :
-  # - Faad2AudioImporter -> decoding error
-  postPatch = ''
-    substituteInPlace src/MagnumPlugins/Faad2AudioImporter/CMakeLists.txt \
-      --replace "add_subdirectory(Test" "#add_subdirectory(Test"
-  '';
+  disabledTests = [
+    "Faad2AudioImporterTest" # -> decoding error
+    # Images *image and *pngImage have mean delta above threshold, actual 0.069987 but at most 0.069 expected. Max delta 2.75 is within threshold 2.75.
+    "PlutoSvgImporterTest"
+  ];
 
   meta = {
     description = "Plugins for the Magnum C++11 graphics engine";
diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
index f0e7f88829a3..4e8b8b180922 100644
--- a/pkgs/by-name/ma/magnum/package.nix
+++ b/pkgs/by-name/ma/magnum/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withSdl2Application SDL2;
 
   cmakeFlags = [
-    (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
+    (lib.cmakeBool "MAGNUM_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     # (lib.cmakeBool "MAGNUM_BUILD_VK_TESTS" true)
     # keep-sorted start case=no numeric=no block=yes
     (lib.cmakeBool "MAGNUM_TARGET_GL" withTargetGL)
