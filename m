From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/99] cudaPackages.cuda_cudart: provide a single output
Date: Thu, 28 Aug 2025 00:24:21 +0000
Message-ID: <437723.patch.43c7b5e291f0@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/43c7b5e291f0f938a840953928236cface9fc664
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/co/colmap/package.nix                    |  2 +-
 pkgs/by-name/dc/dcgm/package.nix                      |  2 +-
 .../development/cuda-modules/packages/cuda_cudart.nix | 11 +++--------
 .../cuda-modules/packages/nsight_systems.nix          |  2 +-
 4 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
index 318fe7cc9932..24608e78d058 100644
--- a/pkgs/by-name/co/colmap/package.nix
+++ b/pkgs/by-name/co/colmap/package.nix
@@ -55,7 +55,7 @@ let
   ]
   ++ lib.optionals cudaSupport [
     cudatoolkit
-    cudaPackages.cuda_cudart.static
+    (lib.getOutput "static" cudaPackages.cuda_cudart)
   ]
   ++ lib.optional stdenv'.cc.isClang llvmPackages.openmp;
 
diff --git a/pkgs/by-name/dc/dcgm/package.nix b/pkgs/by-name/dc/dcgm/package.nix
index a9094cd870a5..0c43d7b3bbe1 100644
--- a/pkgs/by-name/dc/dcgm/package.nix
+++ b/pkgs/by-name/dc/dcgm/package.nix
@@ -60,7 +60,7 @@ let
     in
     [
       (lib.cmakeFeature "CUDA${version}_INCLUDE_DIR" "${headers}")
-      (lib.cmakeFeature "CUDA${version}_LIBS" "${cudaPackages.cuda_cudart.stubs}/lib/stubs/libcuda.so")
+      (lib.cmakeFeature "CUDA${version}_LIBS" "${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs/libcuda.so")
       (lib.cmakeFeature "CUDA${version}_STATIC_LIBS" "${lib.getLib cudaPackages.cuda_cudart}/lib/libcudart.so")
       (lib.cmakeFeature "CUDA${version}_STATIC_CUBLAS_LIBS" (
         lib.concatStringsSep ";" [
diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index f85a8dc23295..0143ad4c7123 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -15,16 +15,11 @@ buildRedist (finalAttrs: {
   redistName = "cuda";
   pname = "cuda_cudart";
 
-  # NOTE: A number of packages expect cuda_cudart to be in a single directory.
-  # NOTE: CMake expects the static libraries to exist alongside the dynamic libraries,
-  # so we may need to revisit whether we have a static output at all.
+  # NOTE: A number of packages expect cuda_cudart to be in a single directory. We restrict the package to a single
+  # output to avoid breaking these assumptions. As an example, CMake expects the static libraries to exist alongside
+  # the dynamic libraries.
   outputs = [
     "out"
-    "dev"
-    "include"
-    "lib"
-    "static"
-    "stubs"
   ];
 
   propagatedBuildOutputs =
diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index de65f5265c52..8da5a0e980fe 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -96,7 +96,7 @@ buildRedist {
     qt6.qtwebengine
     qt6.qtwayland
     boost178
-    cuda_cudart.stubs
+    (lib.getOutput "stubs" cuda_cudart)
     e2fsprogs
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
