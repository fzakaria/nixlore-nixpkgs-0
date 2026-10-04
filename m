From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spfft: modernize
Date: Sun, 04 Oct 2026 05:20:00 +0000
Message-ID: <570067.patch.7219f0c4c295@nixpkgs.nixlore.dev>
In-Reply-To: <570067@nixpkgs.nixlore.dev>
References: <570067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570067/commits/7219f0c4c295074554e061c60cfec92f4c2a3fa3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sp/spfft/package.nix | 45 ++++++++++++++++++++++---------
 1 file changed, 32 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sp/spfft/package.nix b/pkgs/by-name/sp/spfft/package.nix
index c112b5a02804..648c1b1cb12e 100644
--- a/pkgs/by-name/sp/spfft/package.nix
+++ b/pkgs/by-name/sp/spfft/package.nix
@@ -9,6 +9,7 @@
   llvmPackages,
   cudaPackages,
   rocmPackages,
+  testers,
   config,
   gpuBackend ? (
     if config.cudaSupport then
@@ -30,22 +31,25 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "SpFFT";
   version = "1.1.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "eth-cscs";
     repo = "SpFFT";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Qc/omdRv7dW9NJUOczMZJKhc+Z/sXeIxv3SbpegAGdU=";
   };
 
   nativeBuildInputs = [
     cmake
     gfortran
+    mpi
   ]
-  ++ lib.optional (gpuBackend == "cuda") cudaPackages.cuda_nvcc;
+  ++ lib.optionals (gpuBackend == "cuda") [ cudaPackages.cuda_nvcc ];
 
   buildInputs = [
     fftw
-    mpi
   ]
   ++ lib.optionals (gpuBackend == "cuda") [
     cudaPackages.libcufft
@@ -56,28 +60,43 @@ stdenv.mkDerivation (finalAttrs: {
     rocmPackages.rocfft
     rocmPackages.hipfft
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
+
+  # exposes <mpi.h> for cmake config check
+  propagatedBuildInputs = [ mpi ];
 
   cmakeFlags = [
-    "-DSPFFT_OMP=ON"
-    "-DSPFFT_MPI=ON"
-    "-DSPFFT_SINGLE_PRECISION=OFF"
-    "-DSPFFT_FORTRAN=ON"
+    (lib.cmakeBool "SPFFT_OMP" true)
+    (lib.cmakeBool "SPFFT_MPI" true)
+    (lib.cmakeBool "SPFFT_SINGLE_PRECISION" false)
+    (lib.cmakeBool "SPFFT_FORTRAN" true)
     # Required due to broken CMake files
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+  ]
+  ++ lib.optionals (gpuBackend == "cuda") [
+    (lib.cmakeFeature "SPFFT_GPU_BACKEND" "CUDA")
   ]
-  ++ lib.optional (gpuBackend == "cuda") "-DSPFFT_GPU_BACKEND=CUDA"
   ++ lib.optionals (gpuBackend == "rocm") [
-    "-DSPFFT_GPU_BACKEND=ROCM"
-    "-DHIP_ROOT_DIR=${rocmPackages.clr}"
+    (lib.cmakeFeature "SPFFT_GPU_BACKEND" "ROCM")
+    (lib.cmakeFeature "HIP_ROOT_DIR" rocmPackages.clr.outPath)
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "SpFFT" ];
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "Sparse 3D FFT library with MPI, OpenMP, CUDA and ROCm support";
     homepage = "https://github.com/eth-cscs/SpFFT";
+    changelog = "https://github.com/eth-cscs/SpFFT/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.sheepforce ];
+    pkgConfigModules = [ "SpFFT" ];
     platforms = lib.platforms.linux;
   };
 })
