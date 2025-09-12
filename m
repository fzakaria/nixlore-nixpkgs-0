From: "user.name" <gammieduncan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages: patch for issue#434096 modifying setup hook
Date: Fri, 12 Sep 2025 21:20:28 +0000
Message-ID: <442479.patch.64169e994ab6@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479/commits/64169e994ab641838b9ca76f9a642613f674bd90
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/saxpy/package.nix | 9 ---------
 .../packages/setupCudaHook/setup-cuda-hook.sh            | 9 +++++++--
 2 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/saxpy/package.nix b/pkgs/development/cuda-modules/packages/saxpy/package.nix
index cb3d8bcead65..5e3c2bb168ad 100644
--- a/pkgs/development/cuda-modules/packages/saxpy/package.nix
+++ b/pkgs/development/cuda-modules/packages/saxpy/package.nix
@@ -43,15 +43,6 @@ backendStdenv.mkDerivation {
   cmakeFlags = [
     (lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true)
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
-    (lib.cmakeBool "CMAKE_SKIP_INSTALL_RPATH" false)
-    (lib.cmakeBool "CMAKE_SKIP_RPATH" false)
-    (lib.cmakeBool "CMAKE_INSTALL_RPATH_USE_LINK_PATH" true)
-    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" (
-      lib.makeLibraryPath [
-        (getLib libcublas)
-        cuda_cudart
-      ]
-    ))
   ];
 
   passthru.gpuCheck = saxpy.overrideAttrs (_: {
diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
index 7586f9f4b414..95d1cee2c14a 100644
--- a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
+++ b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
@@ -54,8 +54,13 @@ setupCUDAToolkit_ROOT() {
         fi
     done
 
-    appendToVar cmakeFlags "-DCUDAToolkit_INCLUDE_DIR=$CUDAToolkit_INCLUDE_DIR"
-    appendToVar cmakeFlags "-DCUDAToolkit_ROOT=$CUDAToolkit_ROOT"
+    # Use array form so semicolon-separated lists are passed safely.
+    if [[ -n "${CUDAToolkit_INCLUDE_DIR-}" ]]; then
+        cmakeFlagsArray+=("-DCUDAToolkit_INCLUDE_DIR=${CUDAToolkit_INCLUDE_DIR}")
+    fi
+    if [[ -n "${CUDAToolkit_ROOT-}" ]]; then
+        cmakeFlagsArray+=("-DCUDAToolkit_ROOT=${CUDAToolkit_ROOT}")
+    fi
 }
 preConfigureHooks+=(setupCUDAToolkit_ROOT)
 
