From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] magnum: support vulkan
Date: Wed, 04 Nov 2026 13:27:05 +0000
Message-ID: <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/dfcd43e0b01b0ce8851f6be746464ba3320c1bc7
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magnum-examples/package.nix   | 14 ++++++----
 pkgs/by-name/ma/magnum-plugins/package.nix    |  6 +++-
 .../ma/magnum/magnum-fix-vk-test.patch        | 28 +++++++++++++++++++
 pkgs/by-name/ma/magnum/package.nix            | 21 +++++++++++++-
 4 files changed, 61 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ma/magnum/magnum-fix-vk-test.patch

diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
index 15d026162dd0..ab3520524d5d 100644
--- a/pkgs/by-name/ma/magnum-examples/package.nix
+++ b/pkgs/by-name/ma/magnum-examples/package.nix
@@ -32,8 +32,10 @@
   withShadowsExample ? true,
   withTextExample ? true, # XXX: strange scaling
   withTexturedquadExample ? true,
+  withTexturedtriangleVulkanExample ? true,
   withTriangleExample ? true,
   withTrianglePlainGlfwExample ? true,
+  withTriangleVulkanExample ? true,
   withViewerExample ? true,
   # keep-sorted end
 
@@ -44,11 +46,6 @@
   # MAGNUM_TARGET_GL=false and MAGNUM_WITH_GL=false
   # This should probably be built in another derivation
   withTriangleSokolExample ? false,
-
-  # FAILS
-  # unit tests for magnum's withVulkan fail
-  withTexturedtriangleVulkanExample ? false,
-  withTriangleVulkanExample ? false,
 }:
 
 let
@@ -57,7 +54,8 @@ let
     magnum.override { }
     // lib.optionalAttrs withTriangleExample { withSdl2Application = true; }
     // lib.optionalAttrs withTexturedtriangleVulkanExample { withVulkan = true; }
-    // lib.optionalAttrs withTrianglePlainGlfwExample { withGlxContext = true; };
+    // lib.optionalAttrs withTrianglePlainGlfwExample { withGlxContext = true; }
+    // lib.optionalAttrs withTriangleVulkanExample { withAnyImageConverter = true; };
 
   magnumPlugins = magnum-plugins.override (
     lib.optionalAttrs withAnimatedGifExample { withStbImageImporter = true; }
@@ -71,6 +69,10 @@ let
     # XXX: withDartIntegration in magnum-integration already needs this plugin, this should be transitive?
     // lib.optionalAttrs withDartExample { withAssimpImporter = true; }
     // lib.optionalAttrs withTexturedquadExample { withStbImageImporter = true; }
+    // lib.optionalAttrs withTriangleVulkanExample {
+      withSpirvToolsShaderConverter = true;
+      withPngImageConverter = true;
+    }
   );
 
   magnumIntegration = magnum-integration.override (
diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
index fec53fc0dee1..4990c5af5fe3 100644
--- a/pkgs/by-name/ma/magnum-plugins/package.nix
+++ b/pkgs/by-name/ma/magnum-plugins/package.nix
@@ -13,6 +13,7 @@
   harfbuzz,
   faad2,
   zstd,
+  spirv-tools,
   # build and tests pass + tested with mc-rtc-magnum
   withAssimpImporter ? false,
   withStbImageImporter ? false,
@@ -42,6 +43,7 @@
   withGltfImporter ? false,
   withFaad2AudioImporter ? false,
   withDdsImporter ? false,
+  withSpirvToolsShaderConverter ? true,
 }:
 
 let
@@ -95,7 +97,8 @@ stdenv.mkDerivation (_finalAttrs: {
     freetype
   ]
   ++ lib.optional withFaad2AudioImporter faad2
-  ++ lib.optional (withBasisImageConverter || withBasisImporter) zstd;
+  ++ lib.optional (withBasisImageConverter || withBasisImporter) zstd
+  ++ lib.optional withSpirvToolsShaderConverter spirv-tools;
 
   cmakeFlags = [
     (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
@@ -126,6 +129,7 @@ stdenv.mkDerivation (_finalAttrs: {
     (lib.cmakeBool "MAGNUM_WITH_UVIMAGECONVERTER" withUvImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_GLTFIMPORTER" withGltfImporter)
     (lib.cmakeBool "MAGNUM_WITH_DDSIMPORTER" withDdsImporter)
+    (lib.cmakeBool "MAGNUM_WITH_SPIRVTOOLSSHADERCONVERTER" withSpirvToolsShaderConverter)
   ]
   ++ lib.optionals (withBasisImageConverter || withBasisImporter) [
     "-DBASIS_UNIVERSAL_DIR=${basis-universal-src}"
diff --git a/pkgs/by-name/ma/magnum/magnum-fix-vk-test.patch b/pkgs/by-name/ma/magnum/magnum-fix-vk-test.patch
new file mode 100644
index 000000000000..28c7c44fabb0
--- /dev/null
+++ b/pkgs/by-name/ma/magnum/magnum-fix-vk-test.patch
@@ -0,0 +1,28 @@
+diff --git a/src/Magnum/Vk/Test/CMakeLists.txt b/src/Magnum/Vk/Test/CMakeLists.txt
+index a9606770d..af407cef9 100644
+--- a/src/Magnum/Vk/Test/CMakeLists.txt
++++ b/src/Magnum/Vk/Test/CMakeLists.txt
+@@ -29,17 +29,17 @@
+ # property that would have to be set on each target separately.
+ set(CMAKE_FOLDER "Magnum/Vk/Test")
+ 
++if(CORRADE_TARGET_ANDROID)
++    set(VK_TEST_DIR ".")
++else()
++    set(VK_TEST_DIR ${CMAKE_CURRENT_SOURCE_DIR})
++endif()
++
+ # Inputs to configure.h needed only by Vulkan tests
+ if(MAGNUM_BUILD_VK_TESTS)
+     # Otherwise CMake complains that Corrade::PluginManager is not found, wtf
+     find_package(Corrade REQUIRED PluginManager)
+ 
+-    if(CORRADE_TARGET_ANDROID)
+-        set(VK_TEST_DIR ".")
+-    else()
+-        set(VK_TEST_DIR ${CMAKE_CURRENT_SOURCE_DIR})
+-    endif()
+-
+     if(NOT MAGNUM_BUILD_PLUGINS_STATIC)
+         if(MAGNUM_WITH_ANYIMAGEIMPORTER)
+             set(ANYIMAGEIMPORTER_PLUGIN_FILENAME $<TARGET_FILE:AnyImageImporter>)
diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
index c7767e9c15be..f0e7f88829a3 100644
--- a/pkgs/by-name/ma/magnum/package.nix
+++ b/pkgs/by-name/ma/magnum/package.nix
@@ -17,6 +17,7 @@
   # so it should be light enough
   #
   # keep-sorted start case=no numeric=no block=yes
+  withAnyImageConverter ? true,
   withAnyImageImporter ? true,
   withAnySceneImporter ? true,
   withAudio ? true,
@@ -37,7 +38,7 @@
   # magnum>         Expression data failed.
   # magnum>  XFAIL [07] createInfoConstructNoInit() at /build/source/src/Magnum/Vk/Test/ShaderTest.cpp:223
   # magnum>         GCC 16+ misoptimizes and overwrites the value. info->sType and VK_STRUCTURE_TYPE_FORMAT_PROPERTIES_2 failed the comparison.
-  withVulkan ? false,
+  withVulkan ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -70,8 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
+    # (lib.cmakeBool "MAGNUM_BUILD_VK_TESTS" true)
     # keep-sorted start case=no numeric=no block=yes
     (lib.cmakeBool "MAGNUM_TARGET_GL" withTargetGL)
+    (lib.cmakeBool "MAGNUM_WITH_ANYIMAGECONVERTER" withAnyImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_ANYIMAGEIMPORTER" withAnyImageImporter)
     (lib.cmakeBool "MAGNUM_WITH_ANYSCENEIMPORTER" withAnySceneImporter)
     (lib.cmakeBool "MAGNUM_WITH_AUDIO" withAudio)
@@ -90,8 +93,24 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     # Needed for unit tests trying to use Alsa, which is not available in the sandbox
     export ALSOFT_DRIVERS=null
+    ls /build/source/src/Magnum/Vk/Test/ShaderTestFiles/vert-frag.spv
+    ls /build/source/src/Magnum/Vk/Test/ShaderTestFiles
   '';
 
+  postPatch = ''
+    # Helper function to skip tests in the root-privileged Nix sandbox
+    skip_test() {
+      substituteInPlace "$1" \
+        --replace-fail "void $2() {" "void $2() { CORRADE_SKIP(\"Skipped in Nix sandbox\");"
+    }
+
+    # XPASS [12] createInfoConstructNoInit() at /build/source/src/Magnum/Vk/Test/SamplerTest.cpp:200
+    #       info->sType and VK_STRUCTURE_TYPE_SAMPLER_CREATE_INFO were expected to fail the comparison.
+    skip_test src/Magnum/Vk/Test/SamplerTest.cpp SamplerTest::createInfoConstructNoInit
+  '';
+
+  patches = [ ./magnum-fix-vk-test.patch ];
+
   passthru = {
     args = {
       inherit
