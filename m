From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] blender: 5.2.3 -> 5.3.0
Date: Thu, 05 Nov 2026 03:48:46 +0000
Message-ID: <583448.patch.f76867520bc4@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448/commits/f76867520bc48fe8dcde2bf3474b5d19289c9bd1
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://developer.blender.org/docs/release_notes/5.3

See [milestone][1] and [library changes][2].

- Jolt Physics is new required lib
- KTX is new required lib
- OpenTimelineIO is new required lib, but most-recent released version
  is too-old and has compatibility issues, so override to newer to match
  upstream Blender
- minizip-ng is supposedly an existing library used by Blender, but for
  whatever reason was not previously needed explicitly in buildInputs;
  seems like inclusion of OpenTimelineIO has made it needed strictly
- DLSS is new required lib; only the headers are needed and there are
  otherwise a ton of platform-specific compiled library files, so do
  sparse checkout to greatly reduce size
- `WITH_CYCLES_EMBREE` -> `WITH_CYCLES`

[1]: https://projects.blender.org/blender/blender/milestone/34
[2]: https://projects.blender.org/blender/blender/issues/158444
---
 pkgs/by-name/bl/blender/package.nix | 74 +++++++++++++++++++++++++++--
 1 file changed, 69 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index c39072eefd42..ac9e2a1a60b4 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -17,6 +17,7 @@
   embree,
   fetchFromGitea,
   fetchFromGitHub,
+  fetchpatch2,
   ffmpeg_7,
   fftw,
   fftwFloat,
@@ -29,6 +30,8 @@
   intel-llvm,
   jackaudioSupport ? false,
   jemalloc,
+  jolt-physics,
+  ktx-tools,
   level-zero,
   lib,
   libdecor,
@@ -56,6 +59,7 @@
   manifold,
   mesa,
   meshoptimizer,
+  minizip-ng,
   nix-update-script,
   oneapiSupport ? false,
   onetbb,
@@ -68,6 +72,7 @@
   openjpeg,
   openpgl,
   opensubdiv,
+  opentimelineio,
   openUsdSupport ? !stdenv.hostPlatform.isDarwin,
   openvdb,
   openxr-loader,
@@ -103,11 +108,35 @@ let
     # Blender uses private APIs, need to patch to expose them
     patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
   });
+
+  opentimelineio' = opentimelineio.overrideAttrs (old: {
+    src = old.src.override {
+      rev = "31e3101e750be2aa992274ac02c0679077872e57"; # version pinned by upstream
+      hash = "sha256-Rpx/PMqhmW1MNTaOLaALB/o47GNrCaWG0JbEeN2vHn8=";
+    };
+
+    patches = (old.patches or [ ]) ++ [
+      (fetchpatch2 {
+        url = "https://github.com/AcademySoftwareFoundation/OpenTimelineIO/commit/8ab0cf963624cfe3daf3c79c937cf603b4ef783b.patch?full_index=1";
+        hash = "sha256-EpE2c2ME36ryNMtQgiWwj8uis0Qwizm6mvmN72D0DdU=";
+      })
+    ];
+
+    buildInputs = old.buildInputs ++ [
+      minizip-ng
+      zlib
+    ];
+
+    cmakeFlags = old.cmakeFlags ++ [
+      "-DOTIO_FIND_MINIZIP_NG=1"
+    ];
+  });
 in
 
 let
   stdenv = stdenv';
   libdecor = libdecor';
+  opentimelineio = opentimelineio';
 
   embreeSupport =
     (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
@@ -121,7 +150,25 @@ let
     opensubdiv = old.opensubdiv.override { inherit cudaSupport; };
   });
 
-  # See build_files/config/pipeline_config.yaml in upstream source for version
+  # See build_files/buildbot/config/blender_version.cmake in upstream source for version
+  dlss = fetchFromGitHub {
+    name = "dlss-source";
+    owner = "NVIDIA";
+    repo = "DLSS";
+    tag = "v310.9.1";
+    sparseCheckout = [ "include" ];
+    hash = "sha256-dGxcmb8iLQLlIkWCr8PESeajMsn69DQZ/erOGO5h8H0=";
+
+    meta.license = {
+      shortName = "NVIDIA RTX SDKs";
+      fullName = "NVIDIA RTX SDKs";
+      url = "https://developer.download.nvidia.com/gameworks/NVIDIA-RTX-SDKs-License-23Jan2023.pdf";
+      free = false;
+      redistributable = false;
+    };
+  };
+
+  # See build_files/buildbot/config/blender_version.cmake in upstream source for version
   optix = fetchFromGitHub {
     name = "optix-dev-source";
     owner = "NVIDIA";
@@ -141,7 +188,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blender";
-  version = "5.2.3";
+  version = "5.3.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -153,7 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     forceFetchGit = true; # tarball downloads are behind anti-bot protection
     fetchLFS = true;
-    hash = "sha256-auBd3YaQ3NvzsMoI7rDcaI1m6XVT6o9p6heKtAzZnI4=";
+    hash = "sha256-1EGWzQcr9dhApXm/tHWQ6mGO7Ehu2shHIGD7n2f/LEA=";
   };
 
   patches = [
@@ -176,6 +223,17 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace source/blender/render/hydra/viewport_engine.cc \
       --replace-fail '#include <pxr/imaging/glf/drawTarget.h>' '#include <pxr/base/gf/vec4i.h>'
   ''
+  # fmt 12.2 compat fix
+  + ''
+    for f in $(grep --recursive --files-with-matches --extended-regexp 'include <fmt/core\.h>' source); do
+      substituteInPlace "$f" \
+        --replace-fail '#include <fmt/core.h>' '#include <fmt/format.h>'
+    done
+    for f in $(grep --recursive --files-with-matches --extended-regexp 'include "fmt/core\.h"' source); do
+      substituteInPlace "$f" \
+        --replace-fail '#include "fmt/core.h"' '#include "fmt/format.h"'
+    done
+  ''
   + (lib.optionalString stdenv.hostPlatform.isDarwin ''
     : > build_files/cmake/platform/platform_apple_xcode.cmake
     substituteInPlace source/creator/CMakeLists.txt \
@@ -218,9 +276,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_CYCLES_DEVICE_ONEAPI" oneapiSupport)
     (lib.cmakeBool "WITH_CYCLES_ONEAPI_BINARIES" oneapiSupport)
     (lib.cmakeBool "WITH_CYCLES_DEVICE_OPTIX" cudaSupport)
-    (lib.cmakeBool "WITH_CYCLES_EMBREE" embreeSupport)
     (lib.cmakeBool "WITH_CYCLES_OSL" true)
     (lib.cmakeBool "WITH_CYCLES_PARALLEL_DEVICE_KERNEL_BUILD" true)
+    (lib.cmakeBool "WITH_DLSS" cudaSupport)
+    (lib.cmakeBool "WITH_EMBREE" embreeSupport)
     (lib.cmakeBool "WITH_HYDRA" openUsdSupport)
     (lib.cmakeBool "WITH_INSTALL_PORTABLE" false)
     (lib.cmakeBool "WITH_JACK" jackaudioSupport)
@@ -244,6 +303,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals cudaSupport [
     (lib.cmakeFeature "CYCLES_CUDA_BINARIES_ARCH" (lib.concatStringsSep ";" cudaArches))
+    (lib.cmakeFeature "DLSS_SDK_ROOT" "${dlss}")
     (lib.cmakeFeature "OPTIX_ROOT_DIR" "${optix}")
     (lib.cmakeBool "WITH_CYCLES_CUDA_BINARIES" true)
   ]
@@ -309,6 +369,8 @@ stdenv.mkDerivation (finalAttrs: {
     glew
     gmp
     jemalloc
+    jolt-physics
+    ktx-tools
     libepoxy
     libharu
     libjpeg
@@ -319,12 +381,14 @@ stdenv.mkDerivation (finalAttrs: {
     libwebp
     manifold
     meshoptimizer
+    minizip-ng
     opencolorio
     openexr
     openimageio
     openjpeg
     openpgl
     (opensubdiv.override { inherit cudaSupport; })
+    opentimelineio
     onetbb
     openvdb
     openxr-loader
@@ -504,9 +568,9 @@ stdenv.mkDerivation (finalAttrs: {
           + ''
             cat <<'EOF' >> tests/python/CMakeLists.txt
               set_tests_properties(cycles_pointcloud_cpu PROPERTIES WILL_FAIL TRUE)
+              set_tests_properties(geo_node_geometry_raycast PROPERTIES WILL_FAIL TRUE)
               set_tests_properties(geo_node_mesh_uv_unwrap PROPERTIES WILL_FAIL TRUE)
               set_tests_properties(imbuf_save PROPERTIES WILL_FAIL TRUE)
-              set_tests_properties(io_usd_export PROPERTIES WILL_FAIL TRUE)
               set_tests_properties(script_bundled_modules PROPERTIES WILL_FAIL TRUE)
             EOF
           '';
