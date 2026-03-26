From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.libnvshmem: 3.4.5-0 -> 3.6.5-0
Date: Thu, 26 Mar 2026 21:11:45 +0000
Message-ID: <503855.patch.8639b5c1d0d1@nixpkgs.nixlore.dev>
In-Reply-To: <503855@nixpkgs.nixlore.dev>
References: <503855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503855/commits/8639b5c1d0d1482288f0e159361133af7be4c654
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nvshmem/compare/v3.4.5-0...v3.6.5-0

Changelog: https://github.com/NVIDIA/nvshmem/releases/tag/v3.6.5-0
---
 pkgs/development/cuda-modules/packages/libnvshmem.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 0f92bcee6432..f8a0dddad6a8 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -7,6 +7,7 @@
   cuda_cudart,
   cuda_nvcc,
   cuda_nvml_dev,
+  cuda_nvrtc,
   cuda_nvtx,
   cudaAtLeast,
   cudaMajorMinorVersion,
@@ -16,6 +17,7 @@
   gdrcopy,
   lib,
   libfabric,
+  libnvjitlink,
   mpi,
   nccl,
   ninja,
@@ -46,13 +48,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "libnvshmem";
-  version = "3.4.5-0";
+  version = "3.6.5-0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvshmem";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RHZzjDMYlL7vAVP1/UXM/Pt4bhajeWdCi3ihICeD2mc=";
+    hash = "sha256-2E3/WGbg6srT/e3ykK0qxTy1ZlJ9JGGLlergG0ITwTY=";
   };
 
   outputs = [ "out" ];
@@ -94,9 +96,11 @@ backendStdenv.mkDerivation (finalAttrs: {
     cuda_cccl
     cuda_cudart
     cuda_nvml_dev
+    cuda_nvrtc
     cuda_nvtx
     gdrcopy
     libfabric
+    libnvjitlink
     nccl
     pmix
     rdma-core
@@ -179,6 +183,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Parallel programming interface for NVIDIA GPUs based on OpenSHMEM";
     homepage = "https://github.com/NVIDIA/nvshmem";
+    changelog = "https://github.com/NVIDIA/nvshmem/releases/tag/${finalAttrs.src.tag}";
     broken = _cuda.lib._mkMetaBroken finalAttrs;
     # NOTE: There are many licenses:
     # https://github.com/NVIDIA/nvshmem/blob/7dd48c9fd7aa2134264400802881269b7822bd2f/License.txt
