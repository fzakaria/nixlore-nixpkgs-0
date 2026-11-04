From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] magnum: fix review comments by @nim65s
Date: Wed, 04 Nov 2026 13:27:00 +0000
Message-ID: <583190.patch.f99286738757@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/f992867387573cd712273646d2e1aade330caa2e
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cmake-install-and-exports.patch           | 247 ++++++++++++++++++
 pkgs/by-name/ba/basis-universal/package.nix   |  23 +-
 pkgs/by-name/co/corrade/package.nix           |  13 +-
 pkgs/by-name/ma/magnum-extras/package.nix     |   3 +-
 .../by-name/ma/magnum-integration/package.nix |   2 +-
 pkgs/by-name/ma/magnum-plugins/package.nix    |  17 +-
 pkgs/by-name/ma/magnum/package.nix            |   4 +-
 7 files changed, 274 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/ba/basis-universal/cmake-install-and-exports.patch

diff --git a/pkgs/by-name/ba/basis-universal/cmake-install-and-exports.patch b/pkgs/by-name/ba/basis-universal/cmake-install-and-exports.patch
new file mode 100644
index 000000000000..2f95b085d4b4
--- /dev/null
+++ b/pkgs/by-name/ba/basis-universal/cmake-install-and-exports.patch
@@ -0,0 +1,247 @@
+From 8c4c65b6ed079a3a012a895b10d044fd9452dea5 Mon Sep 17 00:00:00 2001
+From: Sharjith Naramparambath <sharjith.com>
+Date: Sun, 4 Jan 2026 14:23:11 +0530
+Subject: [PATCH] Add CMake install support with package configuration
+
+- Add install targets for basisu_encoder library
+- Add install targets for executables (basisu, examples)
+- Add install targets for headers (transcoder, encoder, zstd)
+- Generate CMake package config files for find_package() support
+- Export targets with basisu:: namespace
+- Include GNUInstallDirs for standard installation paths
+---
+ CMakeLists.txt              | 102 ++++++++++++++++++++++++++++++++++++
+ INSTALL_README.md           |  96 +++++++++++++++++++++++++++++++++
+ cmake/basisuConfig.cmake.in |  10 ++++
+ 3 files changed, 208 insertions(+)
+ create mode 100644 INSTALL_README.md
+ create mode 100644 cmake/basisuConfig.cmake.in
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index f1d0abab..f7d8f7b0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -323,3 +323,105 @@ if (MSVC)
+     	)
+ 	endif()
+ endif()
++
++# Installation rules
++include(GNUInstallDirs)
++include(CMakePackageConfigHelpers)
++
++# Install the static library with export
++install(TARGETS basisu_encoder
++    EXPORT basisuTargets
++    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
++    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
++    INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
++)
++
++# Install the basisu executable
++install(TARGETS basisu
++    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
++)
++
++# Install examples executable if built
++if(EXAMPLES)
++    install(TARGETS examples
++        RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
++    )
++endif()
++
++# Install transcoder headers (public API)
++install(FILES
++    transcoder/basisu_transcoder.h
++    transcoder/basisu.h
++    transcoder/basisu_containers.h
++    transcoder/basisu_containers_impl.h
++    transcoder/basisu_file_headers.h
++    transcoder/basisu_transcoder_internal.h
++    transcoder/basisu_transcoder_uastc.h
++    transcoder/basisu_astc_hdr_core.h
++    transcoder/basisu_astc_helpers.h
++    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/basisu/transcoder
++)
++
++# Install encoder headers (for users who need encoder functionality)
++install(FILES
++    encoder/basisu_enc.h
++    encoder/basisu_comp.h
++    encoder/basisu_backend.h
++    encoder/basisu_frontend.h
++    encoder/basisu_basis_file.h
++    encoder/basisu_gpu_texture.h
++    encoder/basisu_etc.h
++    encoder/basisu_resampler.h
++    encoder/basisu_resampler_filters.h
++    encoder/basisu_kernels_declares.h
++    encoder/basisu_math.h
++    encoder/basisu_miniz.h
++    encoder/basisu_ssim.h
++    encoder/basisu_uastc_enc.h
++    encoder/basisu_uastc_hdr_4x4_enc.h
++    encoder/basisu_astc_hdr_6x6_enc.h
++    encoder/basisu_astc_hdr_common.h
++    encoder/basisu_bc7enc.h
++    encoder/basisu_pvrtc1_4.h
++    encoder/jpgd.h
++    encoder/pvpngreader.h
++    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/basisu/encoder
++)
++
++# Install zstd header if enabled
++if(ZSTD)
++    install(FILES
++        zstd/zstd.h
++        DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/basisu/zstd
++    )
++endif()
++
++# Install CMake package configuration files
++install(EXPORT basisuTargets
++    FILE basisuTargets.cmake
++    NAMESPACE basisu::
++    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/basisu
++)
++
++# Generate the config file that includes the exports
++configure_package_config_file(
++    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/basisuConfig.cmake.in"
++    "${CMAKE_CURRENT_BINARY_DIR}/basisuConfig.cmake"
++    INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/basisu
++    NO_SET_AND_CHECK_MACRO
++    NO_CHECK_REQUIRED_COMPONENTS_MACRO
++)
++
++# Generate the version file for the config file
++write_basic_package_version_file(
++    "${CMAKE_CURRENT_BINARY_DIR}/basisuConfigVersion.cmake"
++    VERSION "1.16.0"
++    COMPATIBILITY AnyNewerVersion
++)
++
++# Install the config and version files
++install(FILES
++    "${CMAKE_CURRENT_BINARY_DIR}/basisuConfig.cmake"
++    "${CMAKE_CURRENT_BINARY_DIR}/basisuConfigVersion.cmake"
++    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/basisu
++)
+diff --git a/INSTALL_README.md b/INSTALL_README.md
+new file mode 100644
+index 00000000..923c320f
+--- /dev/null
++++ b/INSTALL_README.md
+@@ -0,0 +1,96 @@
++# Basisu CMake Installation
++
++This updated CMakeLists.txt adds proper installation support including CMake package configuration files.
++
++## Files Added
++
++1. **CMakeLists.txt** - Updated with install commands
++2. **cmake/basisuConfig.cmake.in** - Package configuration template
++
++## Installation
++
++### Building and Installing
++
++```bash
++mkdir build
++cd build
++cmake ..
++cmake --build .
++sudo cmake --build . --target install
++```
++
++Or with custom prefix:
++
++```bash
++cmake -DCMAKE_INSTALL_PREFIX=/your/custom/path ..
++cmake --build .
++cmake --build . --target install
++```
++
++## What Gets Installed
++
++### Libraries
++- `basisu_encoder` static library → `lib/`
++
++### Executables
++- `basisu` command-line tool → `bin/`
++- `examples` (if EXAMPLES=TRUE) → `bin/`
++
++### Headers
++- Transcoder headers → `include/basisu/transcoder/`
++- Encoder headers → `include/basisu/encoder/`
++- Zstd header (if ZSTD=TRUE) → `include/basisu/zstd/`
++
++### CMake Package Files
++- `basisuTargets.cmake` - Exported targets
++- `basisuConfig.cmake` - Package configuration
++- `basisuConfigVersion.cmake` - Version info
++
++All installed to: `lib/cmake/basisu/`
++
++## Using in Other CMake Projects
++
++After installation, other CMake projects can find and link against basisu:
++
++```cmake
++cmake_minimum_required(VERSION 3.20)
++project(MyProject)
++
++# Find the installed basisu package
++find_package(basisu REQUIRED)
++
++# Link against basisu
++add_executable(myapp main.cpp)
++target_link_libraries(myapp PRIVATE basisu::basisu_encoder)
++```
++
++The `basisu::basisu_encoder` imported target automatically provides:
++- Include directories
++- Library location
++- Compile definitions (if any)
++- Transitive dependencies
++
++### Available Targets
++
++- `basisu::basisu_encoder` - The static encoder library
++
++### Legacy Variables (for compatibility)
++
++- `basisu_INCLUDE_DIRS` - Include directory path
++- `basisu_LIBRARIES` - Libraries to link against
++
++## Example Usage
++
++```cpp
++#include <basisu/transcoder/basisu_transcoder.h>
++#include <basisu/encoder/basisu_enc.h>
++
++// Your code here
++```
++
++## Notes
++
++- The package follows CMake's `GNUInstallDirs` conventions
++- On Linux/macOS, default install prefix is `/usr/local`
++- On Windows with MSVC, adjust paths as needed
++- Version compatibility is set to `AnyNewerVersion`
+diff --git a/cmake/basisuConfig.cmake.in b/cmake/basisuConfig.cmake.in
+new file mode 100644
+index 00000000..69a214dc
+--- /dev/null
++++ b/cmake/basisuConfig.cmake.in
+@@ -0,0 +1,10 @@
++@PACKAGE_INIT@
++
++# Provide the basisu imported targets
++include("${CMAKE_CURRENT_LIST_DIR}/basisuTargets.cmake")
++
++# Set variables for backwards compatibility
++set(basisu_INCLUDE_DIRS "@PACKAGE_CMAKE_INSTALL_INCLUDEDIR@/basisu")
++set(basisu_LIBRARIES basisu::basisu_encoder)
++
++check_required_components(basisu)
diff --git a/pkgs/by-name/ba/basis-universal/package.nix b/pkgs/by-name/ba/basis-universal/package.nix
index f842d771312a..b0a9553b25ff 100644
--- a/pkgs/by-name/ba/basis-universal/package.nix
+++ b/pkgs/by-name/ba/basis-universal/package.nix
@@ -3,39 +3,38 @@
   lib,
   fetchFromGitHub,
   cmake,
-  fetchpatch,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "basis-universal";
   version = "2.50.0";
 
+  __structureAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "BinomialLLC";
     repo = "basis_universal";
-    tag = "v2_50";
+    tag = "v${lib.strings.replaceString "." "_" (lib.versions.majorMinor finalAttrs.version)}";
     hash = "sha256-/dqtHr5wELHjB7N/nWRP/UL2sImWUh9nQqzJEzcl0nk=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
-    "-DBASISU_EXAMPLES=OFF"
+    (lib.cmakeBool "BASISU_EXAMPLES" false)
   ];
 
   patches = [
     # basis_universal does not provide proper cmake install target, not a basisuConfig.cmake for downstream consumption
     # This patch is from the unmerged https://github.com/BinomialLLC/basis_universal/pull/420 PR
-    (fetchpatch {
-      url = "https://github.com/BinomialLLC/basis_universal/commit/8c4c65b6ed079a3a012a895b10d044fd9452dea5.patch";
-      hash = "sha256-ksISAzxyEXnTs6/wVjLYX3C/rDctgxdNmGCNqPD8FQM="; # Replace with the patch hash (or use lib.fakeHash to let Nix find it)
-    })
+    ./cmake-install-and-exports.patch
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Basis Universal GPU Texture Codec";
     homepage = "https://github.com/BinomialLLC/basis_universal";
-    license = licenses.asl20;
-    platforms = platforms.all;
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
-}
+})
diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
index 8f6b69c79240..f83a27612368 100644
--- a/pkgs/by-name/co/corrade/package.nix
+++ b/pkgs/by-name/co/corrade/package.nix
@@ -5,9 +5,9 @@
   cmake,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "corrade";
-  version = "0.0.0";
+  version = "2020.06-unstable-2026-02-16";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,10 +21,9 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ cmake ];
-  propagatedBuildInputs = [ ];
 
   cmakeFlags = [
-    (lib.cmakeBool "CORRADE_BUILD_TESTS" true)
+    (lib.cmakeBool "CORRADE_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck = true;
@@ -59,10 +58,10 @@ stdenv.mkDerivation {
   # '';
 
   meta = with lib; {
-    description = "C++11 multiplatform utility library ";
-    homepage = "https://github.com/msora/corrade";
+    description = "C++11 multiplatform utility library";
+    homepage = "https://github.com/mosra/corrade";
     license = licenses.mit;
     maintainers = with maintainers; [ arntanguy ];
     platforms = platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/ma/magnum-extras/package.nix b/pkgs/by-name/ma/magnum-extras/package.nix
index 70ec348aecc7..6c585e0cc6d5 100644
--- a/pkgs/by-name/ma/magnum-extras/package.nix
+++ b/pkgs/by-name/ma/magnum-extras/package.nix
@@ -50,8 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+
+  # Needed for unit tests trying to use Alsa, which is not available in the sandbox
   preCheck = ''
-    # Needed for unit tests trying to use Alsa, which is not available in the sandbox
     export ALSOFT_DRIVERS=null
   '';
 
diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
index d927f31416a2..cd293d1ff4e7 100644
--- a/pkgs/by-name/ma/magnum-integration/package.nix
+++ b/pkgs/by-name/ma/magnum-integration/package.nix
@@ -19,7 +19,7 @@
   withEigenIntegration ? true,
   withGlmIntegration ? false,
   # FIXME
-  withYogaIntegration ? false, # needs magnum-extras, not packaged yet
+  withYogaIntegration ? false, # needs yoga, not packaged yet
 }:
 
 let
diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
index 7b96acc3eade..0217ffc83041 100644
--- a/pkgs/by-name/ma/magnum-plugins/package.nix
+++ b/pkgs/by-name/ma/magnum-plugins/package.nix
@@ -48,8 +48,7 @@
   withOpenDdl ? false, # gated by MAGNUM_BUILD_DEPRECATED, I think we can drop it
   withCgltfImporter ? false, # gated by MAGNUM_BUILD_DEPRECATED, I think we can drop it
 
-  # fails and gated by MAGNUM_BUILD_DEPRECATED, definitely drop it
-  withTinyGltfImporter ? false, # gated by MAGNUM_BUILD_DEPRECATED, I think we can drop it
+  # MAGNUM_WITH_TINYGLTFIMPORTER is not supported on purpose (deprecated + libgltf went hostile)
 }:
 
 let
@@ -88,9 +87,6 @@ assert lib.assertMsg (
 assert lib.assertMsg (!withCgltfImporter || (magnum.passthru.magnumBuildDeprecated))
   "magnum-plugins: withCgltfImporter requires magnum to be built with magnumBuildDeprecated = true (MAGNUM_BUILD_DEPRECATED=ON) enabled.";
 
-assert lib.assertMsg (!withTinyGltfImporter || (magnum.passthru.magnumBuildDeprecated))
-  "magnum-plugins: withTinyGltfImporter is currently unsupported : failing unit tests + requires magnum to be built with magnumBuildDeprecated = true (MAGNUM_BUILD_DEPRECATED=ON) enabled.";
-
 stdenv.mkDerivation (_finalAttrs: {
   pname = "magnum-plugins";
   version = "2020.06-unstable-2026-10-17";
@@ -157,7 +153,6 @@ stdenv.mkDerivation (_finalAttrs: {
     (lib.cmakeBool "MAGNUM_WITH_STBIMAGEIMPORTER" withStbImageImporter)
     (lib.cmakeBool "MAGNUM_WITH_STBTRUETYPEFONT" withStbTrueTypeFont)
     (lib.cmakeBool "MAGNUM_WITH_STBVORBISAUDIOIMPORTER" withStbVorbisAudioImporter)
-    (lib.cmakeBool "MAGNUM_WITH_TINYGLTFIMPORTER" withTinyGltfImporter)
     (lib.cmakeBool "MAGNUM_WITH_UVIMAGECONVERTER" withUvImageConverter)
     (lib.cmakeBool "MAGNUM_WITH_GLTFIMPORTER" withGltfImporter)
     (lib.cmakeBool "MAGNUM_WITH_CGLTFIMPORTER" withCgltfImporter)
@@ -177,12 +172,10 @@ stdenv.mkDerivation (_finalAttrs: {
   # Failing tests are :
   # - AssimpImporter -> probably due to ASSIMP 6 not being fully supported upstream
   # - Faad2AudioImporter -> decoding error
-  postPatch = ''
-    substituteInPlace src/MagnumPlugins/AssimpImporter/CMakeLists.txt \
-      --replace "add_subdirectory(Test" "#add_subdirectory(Test"
-    substituteInPlace src/MagnumPlugins/Faad2AudioImporter/CMakeLists.txt \
-      --replace "add_subdirectory(Test" "#add_subdirectory(Test"
-  '';
+  disabledTests = [
+    "AssimpImporter"
+    "Faad2AudioImporter"
+  ];
 
   meta = with lib; {
     description = "Plugins for the Magnum C++11 graphics engine";
diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
index ff824c08c07d..4b8a0e2c2daa 100644
--- a/pkgs/by-name/ma/magnum/package.nix
+++ b/pkgs/by-name/ma/magnum/package.nix
@@ -6,7 +6,7 @@
   cmake,
   corrade,
   libGL,
-  libX11,
+  libx11,
   openal,
   glfw,
   vulkan-loader,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     glfw
   ]
   ++ lib.optional withVulkan vulkan-loader
-  ++ lib.optional withGlfwApplication libX11
+  ++ lib.optional withGlfwApplication libx11
   ++ lib.optional withSDL2Application SDL2;
 
   cmakeFlags = [
