From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: add withCusparselt and withCufile options
Date: Tue, 13 Oct 2026 12:18:05 +0000
Message-ID: <573577.patch.5b3d6760757b@nixpkgs.nixlore.dev>
In-Reply-To: <573577@nixpkgs.nixlore.dev>
References: <573577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573577/commits/5b3d6760757b8d1695cdf58dcec2d3c4e65eb86b
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add withCusparselt and withCufile, both enabled when the library is
available. They set USE_CUSPARSELT and USE_CUFILE, and libcusparse_lt
and libcufile are only added to buildInputs when enabled. Also set
USE_CUDSS=0 explicitly on CUDA builds.

PyTorch enables cuSPARSELt, cuDSS and cuFile by default on CUDA builds,
and silently turns each one off when the library is not found. Until
now they were only picked up implicitly through buildInputs, with no way
to control them.

cuDSS is disabled because torch's cuDSS backend still uses the pre-0.8
cudssMatrixCreateCsr API and fails to compile against cuDSS 0.8.

The CPU and ROCm derivations are unchanged.

Assisted-by: Claude Code (Opus 5.5)
---
 .../python-modules/torch/source/default.nix        | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index d462c1cd428b..3586dc3750c5 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -26,6 +26,8 @@
   # Use the system NCCL as long as we're targeting CUDA on a supported platform.
   useSystemNccl ? (cudaSupport && cudaPackages.nccl.meta.available || rocmSupport),
   withNvshmem ? (cudaSupport && cudaPackages.libnvshmem.meta.available),
+  withCusparselt ? (cudaSupport && cudaPackages.libcusparse_lt.meta.available),
+  withCufile ? (cudaSupport && cudaPackages.libcufile.meta.available),
   withTensorboard ? false,
   MPISupport ? false,
   mpi,
@@ -507,6 +509,12 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     );
     USE_VULKAN = setBool vulkanSupport;
   }
+  // lib.optionalAttrs cudaSupport {
+    USE_CUSPARSELT = setBool withCusparselt;
+    # torch's cuDSS backend doesn't build against cuDSS >= 0.8
+    USE_CUDSS = setBool false;
+    USE_CUFILE = setBool withCufile;
+  }
   // lib.optionalAttrs vulkanSupport {
     VULKAN_SDK = shaderc.bin;
   }
@@ -598,11 +606,9 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       cuda_nvtx # -llibNVToolsExt
       libcublas
       libcufft
-      libcufile
       libcurand
       libcusolver
       libcusparse
-      libcusparse_lt
     ]
     ++ lists.optionals (cudaPackages ? cudnn) [ cudnn ]
     ++ lists.optionals useSystemNccl [
@@ -613,6 +619,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     ++ lists.optionals withNvshmem [
       cudaPackages.libnvshmem
     ]
+    ++ lists.optionals withCufile [ cudaPackages.libcufile ]
+    ++ lists.optionals withCusparselt [ cudaPackages.libcusparse_lt ]
     ++ [
       cuda_profiler_api # <cuda_profiler_api.h>
     ]
@@ -772,6 +780,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       unroll-src
       gpuTargetString
       rocmtoolkit_joined
+      withCusparselt
+      withCufile
       ;
     cudaCapabilities = if cudaSupport then supportedCudaCapabilities else [ ];
     # At least for 1.10.2 `torch.fft` is unavailable unless BLAS provider is MKL. This attribute allows for easy detection of its availability.
