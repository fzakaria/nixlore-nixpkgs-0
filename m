From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] magnum: upgrade and remove vk test patch
Date: Wed, 04 Nov 2026 13:27:10 +0000
Message-ID: <583190.patch.9352930f1d8c@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/9352930f1d8c3db8631925dfa4671114cb1bdadb
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrade/package.nix           |  6 ++--
 .../ma/magnum/magnum-fix-vk-test.patch        | 28 -------------------
 pkgs/by-name/ma/magnum/package.nix            | 18 +++++-------
 3 files changed, 9 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/ma/magnum/magnum-fix-vk-test.patch

diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
index 7936f5f0500c..7d823dbe90e2 100644
--- a/pkgs/by-name/co/corrade/package.nix
+++ b/pkgs/by-name/co/corrade/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   cmake,
+  ctestCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake ];
+  nativeCheckInputs = [ ctestCheckHook ];
 
   cmakeFlags = [
     (lib.cmakeBool "CORRADE_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
@@ -52,10 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     skip_test src/Corrade/Utility/Test/PathTest.cpp PathTest::homeDirectory
     skip_test src/Corrade/PluginManager/Test/ManagerTest.cpp ManagerTest::pluginDirectoryNotReadable
   '';
-  # or instead of the postPatch above, maybe it makes sense to do
-  # preCheck = ''
-  # export HOME=/root
-  # '';
 
   meta = {
     description = "C++11 multiplatform utility library";
diff --git a/pkgs/by-name/ma/magnum/magnum-fix-vk-test.patch b/pkgs/by-name/ma/magnum/magnum-fix-vk-test.patch
deleted file mode 100644
index 28c7c44fabb0..000000000000
--- a/pkgs/by-name/ma/magnum/magnum-fix-vk-test.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/src/Magnum/Vk/Test/CMakeLists.txt b/src/Magnum/Vk/Test/CMakeLists.txt
-index a9606770d..af407cef9 100644
---- a/src/Magnum/Vk/Test/CMakeLists.txt
-+++ b/src/Magnum/Vk/Test/CMakeLists.txt
-@@ -29,17 +29,17 @@
- # property that would have to be set on each target separately.
- set(CMAKE_FOLDER "Magnum/Vk/Test")
- 
-+if(CORRADE_TARGET_ANDROID)
-+    set(VK_TEST_DIR ".")
-+else()
-+    set(VK_TEST_DIR ${CMAKE_CURRENT_SOURCE_DIR})
-+endif()
-+
- # Inputs to configure.h needed only by Vulkan tests
- if(MAGNUM_BUILD_VK_TESTS)
-     # Otherwise CMake complains that Corrade::PluginManager is not found, wtf
-     find_package(Corrade REQUIRED PluginManager)
- 
--    if(CORRADE_TARGET_ANDROID)
--        set(VK_TEST_DIR ".")
--    else()
--        set(VK_TEST_DIR ${CMAKE_CURRENT_SOURCE_DIR})
--    endif()
--
-     if(NOT MAGNUM_BUILD_PLUGINS_STATIC)
-         if(MAGNUM_WITH_ANYIMAGEIMPORTER)
-             set(ANYIMAGEIMPORTER_PLUGIN_FILENAME $<TARGET_FILE:AnyImageImporter>)
diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
index 4e8b8b180922..11d197023fb7 100644
--- a/pkgs/by-name/ma/magnum/package.nix
+++ b/pkgs/by-name/ma/magnum/package.nix
@@ -43,7 +43,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magnum";
-  version = "2020.06-unstable-2026-10-19";
+  version = "2020.06-unstable-2026-11-07";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -51,8 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mosra";
     repo = "magnum";
-    rev = "369e9620ab22224ae66a376290b9b36e872209ce";
-    hash = "sha256-ld8liF60ImYVNr4qEbcacu/8wtaC7jZEzpamKW380TU=";
+    rev = "d2ef8a037791734eb06e63b1e2685e7cf1db3485";
+    hash = "sha256-MNZJ5+VeE4TkHMSMprbPnA2ekwBYzT7R9PwrvUgxfdU=";
   };
 
   nativeBuildInputs = [
@@ -93,8 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     # Needed for unit tests trying to use Alsa, which is not available in the sandbox
     export ALSOFT_DRIVERS=null
-    ls /build/source/src/Magnum/Vk/Test/ShaderTestFiles/vert-frag.spv
-    ls /build/source/src/Magnum/Vk/Test/ShaderTestFiles
   '';
 
   postPatch = ''
@@ -106,11 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # XPASS [12] createInfoConstructNoInit() at /build/source/src/Magnum/Vk/Test/SamplerTest.cpp:200
     #       info->sType and VK_STRUCTURE_TYPE_SAMPLER_CREATE_INFO were expected to fail the comparison.
-    skip_test src/Magnum/Vk/Test/SamplerTest.cpp SamplerTest::createInfoConstructNoInit
+    # skip_test src/Magnum/Vk/Test/SamplerTest.cpp SamplerTest::createInfoConstructNoInit
   '';
 
-  patches = [ ./magnum-fix-vk-test.patch ];
-
   passthru = {
     args = {
       inherit
@@ -164,12 +160,12 @@ stdenv.mkDerivation (finalAttrs: {
         };
       in
       # Wrap it in a lightweight stdenv.mkDerivation to guarantee propagatedBuildInputs are honored downstream
-      stdenv.mkDerivation rec {
-        name = "${joined.name}-wrapped";
+      stdenv.mkDerivation {
+        name = "${joined.name}";
         src = null;
         dontUnpack = true;
         dontBuild = true;
-        propagatedBuildInputs = builtins.trace "${name} has propagatedBuildInputs: ${toString allPropagated}" allPropagated;
+        propagatedBuildInputs = allPropagated;
         installPhase = ''
           mkdir -p $out
           # Link everything from the joined store path into this derivation output
