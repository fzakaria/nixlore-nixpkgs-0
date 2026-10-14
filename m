From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cudaPackages.rmm: use cudaPackages.nvtx
Date: Wed, 14 Oct 2026 00:56:19 +0000
Message-ID: <573836.patch.00fb3bc4e8cc@nixpkgs.nixlore.dev>
In-Reply-To: <573836@nixpkgs.nixlore.dev>
References: <573836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573836/commits/00fb3bc4e8cc1cea10cb9094dc0f0410e5e346f4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rmm vendored the NVTX 3.2.0 source through CPM because the redistributable doesn't ship NVTX's CMake package
configuration. cudaPackages.nvtx now does from CUDA 12.9 on (rmm requires 13.4), and rapids-cmake's
CPM_USE_LOCAL_PACKAGES makes CPM find it. Propagate it, since rmm's installed configuration finds nvtx3.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/packages/rmm.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/rmm.nix b/pkgs/development/cuda-modules/packages/rmm.nix
index e378d4a1f75c..c0b9b7618e1c 100644
--- a/pkgs/development/cuda-modules/packages/rmm.nix
+++ b/pkgs/development/cuda-modules/packages/rmm.nix
@@ -14,21 +14,11 @@
   gtest,
   lib,
   ninja,
+  nvtx,
   rapids-cmake,
   rapids-logger,
   testers,
 }:
-let
-  # TODO(@ethancedwards8):
-  # the redist for cuda_nvtx doesnt ship the cmake config package, but github does
-  # so this is why we're vendoring
-  nvtxSrc = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "NVTX";
-    tag = "v3.2.0";
-    hash = "sha256-uB1HHLVoOO0rWOcOqfypdiveagnjDcQQZNP7xBHhCwE=";
-  };
-in
 backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "rmm";
@@ -58,7 +48,9 @@ backendStdenv.mkDerivation (finalAttrs: {
     (lib.getOutput "static" cuda_cudart)
   ];
 
+  # The installed CMake package configuration finds both.
   propagatedBuildInputs = [
+    nvtx
     rapids-logger
   ];
 
@@ -67,7 +59,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_BENCHMARKS" false)
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeFeature "CPM_GTest_SOURCE" gtest.src.outPath)
-    (lib.cmakeFeature "CPM_nvtx3_SOURCE" nvtxSrc.outPath)
     # The installed `*-header-search.cmake` files resolve `<prefix>/${CMAKE_INSTALL_INCLUDEDIR}`
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
