From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spla: modernize
Date: Sun, 04 Oct 2026 05:50:09 +0000
Message-ID: <570071.patch.924b49f38677@nixpkgs.nixlore.dev>
In-Reply-To: <570071@nixpkgs.nixlore.dev>
References: <570071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570071/commits/924b49f386776ce374d2c1e4e956d9a0db902290
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sp/spla/package.nix | 32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sp/spla/package.nix b/pkgs/by-name/sp/spla/package.nix
index 0a42bb9fb10c..6727e4f88695 100644
--- a/pkgs/by-name/sp/spla/package.nix
+++ b/pkgs/by-name/sp/spla/package.nix
@@ -9,6 +9,7 @@
   llvmPackages,
   cudaPackages,
   rocmPackages,
+  testers,
   config,
   gpuBackend ? (
     if config.cudaSupport then
@@ -47,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/gpu_util/gpu_blas_api.hpp \
-      --replace '#include <rocblas.h>' '#include <rocblas/rocblas.h>'
+      --replace-fail '#include <rocblas.h>' '#include <rocblas/rocblas.h>'
   '';
 
   nativeBuildInputs = [
@@ -68,28 +69,41 @@ stdenv.mkDerivation (finalAttrs: {
     rocmPackages.clr
     rocmPackages.rocblas
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
+
+  # needed for cmake config check
+  propagatedBuildInputs = [ mpi ];
 
   cmakeFlags = [
-    "-DSPLA_OMP=ON"
-    "-DSPLA_FORTRAN=ON"
-    "-DSPLA_INSTALL=ON"
+    (lib.cmakeBool "SPLA_OMP" true)
+    (lib.cmakeBool "SPLA_FORTRAN" true)
+    (lib.cmakeBool "SPLA_INSTALL" true)
     # Required due to broken CMake files
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
   ]
-  ++ lib.optional (gpuBackend == "cuda") "-DSPLA_GPU_BACKEND=CUDA"
-  ++ lib.optionals (gpuBackend == "rocm") [ "-DSPLA_GPU_BACKEND=ROCM" ];
+  ++ lib.optionals (gpuBackend == "cuda") [ (lib.cmakeFeature "SPLA_GPU_BACKEND" "CUDA") ]
+  ++ lib.optionals (gpuBackend == "rocm") [ (lib.cmakeFeature "SPLA_GPU_BACKEND" "ROCM") ];
 
   preFixup = ''
     substituteInPlace $out/lib/cmake/SPLA/SPLASharedTargets-release.cmake \
       --replace-fail "\''${_IMPORT_PREFIX}" "$out"
   '';
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "SPLA" ];
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "Specialized Parallel Linear Algebra, providing distributed GEMM functionality for specific matrix distributions with optional GPU acceleration";
     homepage = "https://github.com/eth-cscs/spla";
+    changelog = "https://github.com/eth-cscs/spla/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.sheepforce ];
+    pkgConfigModules = [ "SPLA" ];
   };
 })
