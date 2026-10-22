From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openmvs: support CUDA
Date: Thu, 22 Oct 2026 15:17:56 +0000
Message-ID: <577422.patch.179530b6118a@nixpkgs.nixlore.dev>
In-Reply-To: <577422@nixpkgs.nixlore.dev>
References: <577422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577422/commits/179530b6118a67918fcf7f71e79d1e77845e3d01
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With cudaSupport enabled, OpenCV's exported CMake config requires the
CUDA toolkit, so configuring openmvs failed with "Could not find nvcc".
When nvcc is instead propagated by a dependency (e.g. ceres-solver via
CUDA-enabled suitesparse), openMVS silently enables its own CUDA backend
and then fails on the missing CUDA::curand target.

Make openMVS's CUDA backend follow cudaSupport:
- set OpenMVS_USE_CUDA explicitly instead of relying on nvcc detection
- add cuda_nvcc, cuda_cudart and libcurand, and build with backendStdenv
- set CMAKE_CUDA_ARCHITECTURES from cudaPackages.flags instead of the
  upstream "native" default, which requires a GPU at build time
- drop the hardcoded pyOpenMVS CUDA architectures (50;72;75), which
  CUDA 13 rejects; upstream removed them after v2.4.0 in b2f21a032376,
  which doesn't apply to v2.4.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/openmvs/package.nix | 39 +++++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openmvs/package.nix b/pkgs/by-name/op/openmvs/package.nix
index fe0d3e83d1cb..505b1ba1bda1 100644
--- a/pkgs/by-name/op/openmvs/package.nix
+++ b/pkgs/by-name/op/openmvs/package.nix
@@ -4,6 +4,9 @@
   ceres-solver,
   cgal,
   cmake,
+  config,
+  cudaPackages,
+  cudaSupport ? config.cudaSupport,
   eigen,
   fetchFromGitHub,
   glfw,
@@ -25,11 +28,13 @@
 }:
 
 let
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+
   boostWithZstd = boost.overrideAttrs (old: {
     buildInputs = old.buildInputs ++ [ zstd ];
   });
 in
-stdenv.mkDerivation (finalAttrs: {
+effectiveStdenv.mkDerivation (finalAttrs: {
   version = "2.4.0";
   pname = "openmvs";
 
@@ -49,13 +54,30 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options system serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})' \
-      'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})'
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options system serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})' \
+        'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})'
+  ''
+  # pyOpenMVS hardcodes CUDA architectures (including ones CUDA 13 no longer supports) instead of
+  # using CMAKE_CUDA_ARCHITECTURES. Removed upstream in
+  # https://github.com/cdcseacave/openMVS/commit/b2f21a032376 (after v2.4.0).
+  + lib.optionalString cudaSupport ''
+    substituteInPlace libs/MVS/CMakeLists.txt \
+      --replace-fail \
+        'SET_TARGET_PROPERTIES(pyOpenMVS PROPERTIES CUDA_ARCHITECTURES "50;72;75")' \
+        ""
   '';
 
   cmakeFlags = [
     (lib.cmakeFeature "Python3_EXECUTABLE" (lib.getExe python3Packages.python))
+    # Upstream enables CUDA whenever nvcc is found (e.g. when propagated by OpenCV or Ceres);
+    # make it follow cudaSupport instead.
+    (lib.cmakeBool "OpenMVS_USE_CUDA" cudaSupport)
+  ]
+  ++ lib.optionals cudaSupport [
+    # Upstream defaults to "native", which requires a GPU at build time.
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ]
   # SSE is enabled by default
   ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
@@ -78,12 +100,19 @@ stdenv.mkDerivation (finalAttrs: {
     opencv
     llvmPackages.openmp
     vcg
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart # CUDA::cudart and CUDA::cuda_driver
+    cudaPackages.libcurand # CUDA::curand
   ];
 
   nativeBuildInputs = [
     cmake
     pkg-config
     python3Packages.python
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
   ];
 
   postInstall = ''
@@ -111,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/cdcseacave/openMVS";
     changelog = "https://github.com/cdcseacave/openMVS/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
-    platforms = lib.platforms.unix;
+    platforms = if cudaSupport then lib.platforms.linux else lib.platforms.unix;
     maintainers = with lib.maintainers; [
       bouk
       miniharinn
