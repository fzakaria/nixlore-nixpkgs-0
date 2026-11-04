From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] magnum: fixes for @mosra review
Date: Wed, 04 Nov 2026 13:27:04 +0000
Message-ID: <583190.patch.489bebfa2605@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/489bebfa2605aaeddc634a1155756f1235a350ae
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basis-universal/package.nix |  2 +-
 pkgs/by-name/ma/magnum-examples/package.nix | 95 ++++++++++++++++-----
 pkgs/by-name/ma/magnum-extras/package.nix   | 27 +++---
 pkgs/by-name/ma/magnum-plugins/package.nix  | 60 +++----------
 pkgs/by-name/ma/magnum/package.nix          | 21 ++---
 5 files changed, 105 insertions(+), 100 deletions(-)

diff --git a/pkgs/by-name/ba/basis-universal/package.nix b/pkgs/by-name/ba/basis-universal/package.nix
index b0a9553b25ff..619e2239c897 100644
--- a/pkgs/by-name/ba/basis-universal/package.nix
+++ b/pkgs/by-name/ba/basis-universal/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "basis-universal";
   version = "2.50.0";
 
-  __structureAttrs = true;
+  __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
index c46f00fba2a0..15d026162dd0 100644
--- a/pkgs/by-name/ma/magnum-examples/package.nix
+++ b/pkgs/by-name/ma/magnum-examples/package.nix
@@ -10,15 +10,10 @@
   magnum-integration,
   box2d,
 
-  # FIXME these should be transitive
-  bullet,
-  dartsim,
-  imgui,
-
   # keep-sorted start case=no numeric=no block=yes
   withAnimatedGifExample ? true,
   withArcballExample ? true,
-  withArealightsExample ? true, # FIXME: TrueType
+  withArealightsExample ? true,
   withAudioExample ? true,
   withBox2dExample ? true,
   withBulletExample ? true,
@@ -44,20 +39,30 @@
 
   # The following examples are currently failing:
 
-  # fails
+  # Build fails
+  # Mutually exclusive with all other plugins, as it needs
+  # MAGNUM_TARGET_GL=false and MAGNUM_WITH_GL=false
+  # This should probably be built in another derivation
+  withTriangleSokolExample ? false,
+
+  # FAILS
   # unit tests for magnum's withVulkan fail
   withTexturedtriangleVulkanExample ? false,
   withTriangleVulkanExample ? false,
-  # withTriangleSokolExample fails with:
-  # magnum-examples> /build/source/src/triangle-sokol/TriangleSokolExample.cpp:82:5: error: 'flextInit' was not declared in this scope; did you mean 'flextGLInit'?
-  # magnum-examples>    82 |     flextInit();
-  withTriangleSokolExample ? false,
 }:
 
 let
+  # Magnum with the correct build options depending on which examples are enabled
+  magnumWithOpts =
+    magnum.override { }
+    // lib.optionalAttrs withTriangleExample { withSdl2Application = true; }
+    // lib.optionalAttrs withTexturedtriangleVulkanExample { withVulkan = true; }
+    // lib.optionalAttrs withTrianglePlainGlfwExample { withGlxContext = true; };
+
   magnumPlugins = magnum-plugins.override (
     lib.optionalAttrs withAnimatedGifExample { withStbImageImporter = true; }
     # FIXME: Text::FreeTypeFont::fillGlyphCache(): cannot fit 96 glyphs with a total area of 330719 pixels into a cache of size Vector(1024, 512, 1) and Vector(1024, 174, 1) filled so far
+    # => this is a known issue where the text rendering glyph cache doesn't take high DPI (desktop scaling 2x and higher) into account properly and is too small. The multidraw example and the magnum-ui-gallery both likely fail with the same issue, a shitty workaround is to run them with --magnum-dpi-scaling 1, it'll cause the window to be too small but it won't crash.
     // lib.optionalAttrs withArealightsExample { withDdsImporter = true; }
     // lib.optionalAttrs withAudioExample { withStbVorbisAudioImporter = true; }
     # XXX: must be run with
@@ -78,21 +83,65 @@ let
 
   magnumExtras = magnum-extras.override (lib.optionalAttrs withArealightsExample { withUi = true; });
 
-  magnumWithPlugins = magnum.withPlugins [
-    magnumPlugins
-    magnumIntegration
-    magnumExtras
-  ];
-in
+  # This example builds only if magnum itself is built with MAGNUM_TARGET_GL and MAGNUM_WITH_GL disabled, which practically removes all functionality except for the math library and asset pipeline.
+  magnumSokol =
+    (magnum.override {
+      withTargetGL = false;
+      withGL = false;
+      withGlxApplication = false;
+      withWindowlessGlxApplication = false;
+      withGlxContext = false;
+    }).overrideAttrs
+      { pname = "${magnum.pname}-sokol"; };
+
+  magnumWithPlugins =
+    let
+      m = if withTriangleSokolExample then magnumSokol else magnumWithOpts;
+    in
+    m.withPlugins [
+      magnumPlugins
+      magnumIntegration
+      magnumExtras
+    ];
 
-assert lib.assertMsg (!withTriangleExample || magnum.args.withSDL2Application)
-  "magnum-examples: withTriangleExample=true requires magnum to be built with withSDL2Application=true";
+  allExamples = {
+    # keep-sorted start case=no numeric=no block=yes
+    inherit withAnimatedGifExample;
+    inherit withArcballExample;
+    inherit withArealightsExample; # FIXME: falseType
+    inherit withAudioExample;
+    inherit withBox2dExample;
+    inherit withBulletExample;
+    inherit withCubemapExample;
+    inherit withDartExample;
+    inherit withFluidsimulation2dExample;
+    inherit withFluidsimulation3dExample;
+    inherit withImguiExample;
+    inherit withMotionblurExample;
+    inherit withMouseinteractionExample;
+    inherit withMultidrawExample; # not sure how to run it
+    inherit withOctreeExample;
+    inherit withPickingExample;
+    inherit withPrimitivesExample;
+    inherit withRaytracingExample;
+    inherit withShadowsExample;
+    inherit withTextExample; # XXX: strange scaling
+    inherit withTexturedquadExample;
+    inherit withTriangleExample;
+    inherit withTrianglePlainGlfwExample;
+    inherit withTriangleSokolExample;
+    inherit withViewerExample;
+    # keep-sorted end
+  };
+  examplesWithoutTriangleSokol = lib.removeAttrs allExamples [ "withTriangleSokolExample" ];
+  anyNonSokolExampleEnabled = lib.any (x: x) (lib.attrValues examplesWithoutTriangleSokol);
 
-assert lib.assertMsg (!(withTexturedtriangleVulkanExample && !magnum.args.withVulkan))
-  "magnum-examples: withTexturedtriangleVulkanExample=true requires magnum to be built with withVulkan=true";
+in
 
-assert lib.assertMsg (!(withTrianglePlainGlfwExample && !magnum.args.withGlxContext))
-  "magnum-examples: withTrianglePlainGlfwExample=true requires magnum to be built with withGlxContext=true";
+# withTriangleSokolExample requires magnum to be built with MAGNUM_TARGET_GL=false and MAGNUM_WITH_GL=false, which practically disables all other examples, so we assert that no other example is enabled if withTriangleSokolExample is true
+assert lib.assertMsg (
+  !withTriangleSokolExample || !anyNonSokolExampleEnabled
+) "magnum-examples: withTriangleSokol=true requires all other examples to be disabled";
 
 stdenv.mkDerivation {
   pname = "magnum-examples";
diff --git a/pkgs/by-name/ma/magnum-extras/package.nix b/pkgs/by-name/ma/magnum-extras/package.nix
index 2990549a9af2..6c9dac226754 100644
--- a/pkgs/by-name/ma/magnum-extras/package.nix
+++ b/pkgs/by-name/ma/magnum-extras/package.nix
@@ -5,19 +5,19 @@
   cmake,
   corrade,
   magnum,
+  magnum-plugins,
   withUi ? true,
   withUiGallery ? true,
-  withPlayer ? false,
+  withPlayer ? true,
 }:
 
-assert lib.assertMsg (
-  !(withUi && !magnum.args.withGlxApplication)
-) "magnum-extras: withUi=true requires magnum needs to be built with withGlxApplication=true";
-
-assert lib.assertMsg (
-  !(withUiGallery && !magnum.args.withGlxApplication)
-) "magnum-extras: withUi=true requires magnum needs to be built with withGlxApplication=true";
-
+let
+  magnumWithPlugins = magnum.withPlugins [
+    (magnum-plugins.override {
+      withFreetypeFont = withUiGallery;
+    })
+  ];
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "magnum-extras";
   version = "2020.06-unstable-2026-10-07";
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     corrade # Makes corrade-rc accessible during build
   ];
   propagatedBuildInputs = [
-    magnum
+    magnumWithPlugins
   ];
 
   cmakeFlags = [
@@ -51,15 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  # Needed for unit tests trying to use Alsa, which is not available in the sandbox
-  preCheck = ''
-    export ALSOFT_DRIVERS=null
-  '';
-
   meta = {
     description = "Extras for the Magnum C++11 graphics engine";
     homepage = "https://github.com/mosra/magnum-extras";
     license = lib.licenses.mit;
-    platforms = lib.platforms.unix ++ lib.plateforms.windows;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
index 0d7d06dc36c2..fec53fc0dee1 100644
--- a/pkgs/by-name/ma/magnum-plugins/package.nix
+++ b/pkgs/by-name/ma/magnum-plugins/package.nix
@@ -24,7 +24,7 @@
   withJpegImporter ? false,
   withPngImageConverter ? false,
   withPngImporter ? true,
-  withHarfBuzzFont ? false,
+  withHarfBuzzFont ? true,
   withStanfordImporter ? false,
   withMiniExrImageConverter ? false,
   withKtxImporter ? false,
@@ -32,23 +32,16 @@
   withMeshOptimizer ? false, # no tests
   withPrimitiveImporter ? false,
   withUvImageConverter ? false,
-  withOpenGexImporter ? false,
   withDrFlacAudioImporter ? false,
   withDrMp3AudioImporter ? false,
   withDrWavAudioImporter ? false,
   withStbVorbisAudioImporter ? false,
   withBasisImageConverter ? false,
   withBasisImporter ? false,
-  withIcoImporter ? false, # needs withPngImporter=true and withStbImageImporter=true
+  withIcoImporter ? false,
   withGltfImporter ? false,
   withFaad2AudioImporter ? false,
   withDdsImporter ? false,
-
-  # works but gated by MAGNUM_BUILD_DEPRECATED, so we should drop it
-  withOpenDdl ? false, # gated by MAGNUM_BUILD_DEPRECATED, I think we can drop it
-  withCgltfImporter ? false, # gated by MAGNUM_BUILD_DEPRECATED, I think we can drop it
-
-  # MAGNUM_WITH_TINYGLTFIMPORTER is not supported on purpose (deprecated + libgltf went hostile)
 }:
 
 let
@@ -63,33 +56,13 @@ let
   };
 in
 
-# Real Nix assertions that evaluate immediately and throw an error if false
-assert lib.assertMsg (
-  !(withFreetypeFont && withHarfBuzzFont)
-) "magnum-plugins: withFreetypeFont and withHarfBuzzFont cannot be enabled at the same time.";
-
-assert lib.assertMsg (
-  !(withCgltfImporter && withGltfImporter)
-) "magnum-plugins: withCgltfImporter and withGltfImporter cannot be enabled at the same time.";
-
-assert lib.assertMsg (
-  !(withOpenDdl && withOpenGexImporter)
-) "magnum-plugins: withOpenDdl and withOpenGexImporter cannot be enabled at the same time.";
-
-assert lib.assertMsg (!withIcoImporter || (withPngImporter && withStbImageImporter))
-  "magnum-plugins: withIcoImporter requires both withPngImporter and withStbImageImporter to be enabled (at least for tests).";
-
-# Deprecated options gating checks
 assert lib.assertMsg (
-  !withOpenDdl || (magnum.passthru.magnumBuildDeprecated)
-) "magnum-plugins: withOpenDdl requires magnum to be built with MAGNUM_BUILD_DEPRECATED enabled.";
-
-assert lib.assertMsg (!withCgltfImporter || (magnum.passthru.magnumBuildDeprecated))
-  "magnum-plugins: withCgltfImporter requires magnum to be built with magnumBuildDeprecated = true (MAGNUM_BUILD_DEPRECATED=ON) enabled.";
+  withHarfBuzzFont && withFreetypeFont
+) "magnum-plugins: withHarfBuzzFont needs withFreetypeFont to be enabled";
 
 stdenv.mkDerivation (_finalAttrs: {
   pname = "magnum-plugins";
-  version = "2020.06-unstable-2026-10-17";
+  version = "2020.06-unstable-2026-11-05";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -98,8 +71,8 @@ stdenv.mkDerivation (_finalAttrs: {
   src = fetchFromGitHub {
     owner = "mosra";
     repo = "magnum-plugins";
-    rev = "df8fd174820b17675d23d687cea43cb31f73ea6a";
-    hash = "sha256-CQY/3u3tj3lYCgAx/bMoxo82by5OVBuX6x4ZwBRM8cA=";
+    rev = "d4da56662318ba37f58c33d487100ea590c505ec";
+    hash = "sha256-OgBT5lPX4HndW836N+a2dQweHGRqxWkyjFNFnNp+Nl4=";
   };
 
   nativeBuildInputs = [
@@ -129,7 +102,6 @@ stdenv.mkDerivation (_finalAttrs: {
     (lib.cmakeBool "MAGNUM_WITH_ASSIMPIMPORTER" withAssimpImporter)
     (lib.cmakeBool "MAGNUM_WITH_BASISIMAGECONVERTER" withBasisImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_BASISIMPORTER" withBasisImporter)
-    (lib.cmakeBool "MAGNUM_WITH_CGLTFIMPORTER" withCgltfImporter)
     (lib.cmakeBool "MAGNUM_WITH_DRFLACAUDIOIMPORTER" withDrFlacAudioImporter)
     (lib.cmakeBool "MAGNUM_WITH_DRMP3AUDIOIMPORTER" withDrMp3AudioImporter)
     (lib.cmakeBool "MAGNUM_WITH_DRWAVAUDIOIMPORTER" withDrWavAudioImporter)
@@ -143,8 +115,6 @@ stdenv.mkDerivation (_finalAttrs: {
     (lib.cmakeBool "MAGNUM_WITH_KTXIMPORTER" withKtxImporter)
     (lib.cmakeBool "MAGNUM_WITH_MESHOPTIMIZER" withMeshOptimizer)
     (lib.cmakeBool "MAGNUM_WITH_MINIEXRIMAGECONVERTER" withMiniExrImageConverter)
-    (lib.cmakeBool "MAGNUM_WITH_OPENDDL" withOpenDdl)
-    (lib.cmakeBool "MAGNUM_WITH_OPENGEXIMPORTER" withOpenGexImporter)
     (lib.cmakeBool "MAGNUM_WITH_PNGIMAGECONVERTER" withPngImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_PNGIMPORTER" withPngImporter)
     (lib.cmakeBool "MAGNUM_WITH_PRIMITIVEIMPORTER" withPrimitiveImporter)
@@ -155,7 +125,6 @@ stdenv.mkDerivation (_finalAttrs: {
     (lib.cmakeBool "MAGNUM_WITH_STBVORBISAUDIOIMPORTER" withStbVorbisAudioImporter)
     (lib.cmakeBool "MAGNUM_WITH_UVIMAGECONVERTER" withUvImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_GLTFIMPORTER" withGltfImporter)
-    (lib.cmakeBool "MAGNUM_WITH_CGLTFIMPORTER" withCgltfImporter)
     (lib.cmakeBool "MAGNUM_WITH_DDSIMPORTER" withDdsImporter)
   ]
   ++ lib.optionals (withBasisImageConverter || withBasisImporter) [
@@ -163,19 +132,16 @@ stdenv.mkDerivation (_finalAttrs: {
     "-DKTX2_ZSTANDARD=ON"
   ];
 
-  preCheck = ''
-    # Point Corrade to the built plugins in the build directory
-    export CORRADE_PLUGIN_PATH="$buildDir/lib/magnum"
-  '';
-
   # FIXME:
   # Failing tests are :
   # - AssimpImporter -> probably due to ASSIMP 6 not being fully supported upstream
   # - Faad2AudioImporter -> decoding error
-  disabledTests = [
-    "AssimpImporter"
-    "Faad2AudioImporter"
-  ];
+  postPatch = ''
+    substituteInPlace src/MagnumPlugins/AssimpImporter/CMakeLists.txt \
+      --replace "add_subdirectory(Test" "#add_subdirectory(Test"
+    substituteInPlace src/MagnumPlugins/Faad2AudioImporter/CMakeLists.txt \
+      --replace "add_subdirectory(Test" "#add_subdirectory(Test"
+  '';
 
   meta = {
     description = "Plugins for the Magnum C++11 graphics engine";
diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
index 6971ef044b85..c7767e9c15be 100644
--- a/pkgs/by-name/ma/magnum/package.nix
+++ b/pkgs/by-name/ma/magnum/package.nix
@@ -17,17 +17,16 @@
   # so it should be light enough
   #
   # keep-sorted start case=no numeric=no block=yes
-  buildDeprecated ? false,
   withAnyImageImporter ? true,
   withAnySceneImporter ? true,
-  withAssimpImporter ? true,
   withAudio ? true,
+  withGL ? true,
   withGlfwApplication ? true,
-  withGlxApplication ? true,
+  withGlxApplication ? false,
   withGlxContext ? true,
   withObjImporter ? true,
-  withSDL2Application ? true,
-  withStbImageImporter ? false,
+  withSdl2Application ? true,
+  withTargetGL ? true,
   withWindowlessGlxApplication ? true,
   # keep-sorted end
 
@@ -67,22 +66,21 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withVulkan vulkan-loader
   ++ lib.optional withGlfwApplication libx11
-  ++ lib.optional withSDL2Application SDL2;
+  ++ lib.optional withSdl2Application SDL2;
 
   cmakeFlags = [
     (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
     # keep-sorted start case=no numeric=no block=yes
-    (lib.cmakeBool "MAGNUM_BUILD_DEPRECATED" buildDeprecated)
+    (lib.cmakeBool "MAGNUM_TARGET_GL" withTargetGL)
     (lib.cmakeBool "MAGNUM_WITH_ANYIMAGEIMPORTER" withAnyImageImporter)
     (lib.cmakeBool "MAGNUM_WITH_ANYSCENEIMPORTER" withAnySceneImporter)
-    (lib.cmakeBool "MAGNUM_WITH_ASSIMPIMPORTER" withAssimpImporter)
     (lib.cmakeBool "MAGNUM_WITH_AUDIO" withAudio)
+    (lib.cmakeBool "MAGNUM_WITH_GL" withGL)
     (lib.cmakeBool "MAGNUM_WITH_GLFWAPPLICATION" withGlfwApplication)
     (lib.cmakeBool "MAGNUM_WITH_GLXAPPLICATION" withGlxApplication)
     (lib.cmakeBool "MAGNUM_WITH_GLXCONTEXT" withGlxContext)
     (lib.cmakeBool "MAGNUM_WITH_OBJIMPORTER" withObjImporter)
     (lib.cmakeBool "MAGNUM_WITH_SDL2APPLICATION" withGlfwApplication)
-    (lib.cmakeBool "MAGNUM_WITH_STBIMAGEIMPORTER" withStbImageImporter)
     (lib.cmakeBool "MAGNUM_WITH_VK" withVulkan)
     (lib.cmakeBool "MAGNUM_WITH_WINDOWLESSGLXAPPLICATION" withWindowlessGlxApplication)
     # keep-sorted end
@@ -98,17 +96,14 @@ stdenv.mkDerivation (finalAttrs: {
     args = {
       inherit
         # keep-sorted start case=no numeric=no block=yes
-        buildDeprecated
         withAnyImageImporter
         withAnySceneImporter
-        withAssimpImporter
         withAudio
         withGlfwApplication
         withGlxApplication
         withGlxContext
         withObjImporter
-        withSDL2Application
-        withStbImageImporter
+        withSdl2Application
         withVulkan
         withWindowlessGlxApplication
         # keep-sorted end
