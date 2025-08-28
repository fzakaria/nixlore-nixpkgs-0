From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/99] cudaPackages.libcublasmp: use newly packaged libnvshmem
Date: Thu, 28 Aug 2025 00:24:35 +0000
Message-ID: <437723.patch.04cfbd0435af@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/04cfbd0435af59dc2321b5f727407358ae54240d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/packages/libcublasmp.nix            | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libcublasmp.nix b/pkgs/development/cuda-modules/packages/libcublasmp.nix
index 92130c135a06..8c0b7a5482f9 100644
--- a/pkgs/development/cuda-modules/packages/libcublasmp.nix
+++ b/pkgs/development/cuda-modules/packages/libcublasmp.nix
@@ -1,8 +1,11 @@
 {
   _cuda,
   buildRedist,
+  cuda_cudart,
+  lib,
   libcublas,
-  nvshmem ? null, # TODO(@connorbaker): package this
+  libnvshmem,
+  nccl,
 }:
 buildRedist {
   redistName = "cublasmp";
@@ -18,10 +21,15 @@ buildRedist {
   # TODO: Looks like the minimum supported capability is 7.0 as of the latest:
   # https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html
   buildInputs = [
+    (lib.getOutput "stubs" cuda_cudart)
     libcublas
+    libnvshmem
+    nccl
   ];
 
-  platformAssertions = _cuda.lib._mkMissingPackagesAssertions { inherit nvshmem; };
+  extraAutoPatchelfLibs = [
+    "${lib.getOutput "stubs" cuda_cudart}/lib/stubs"
+  ];
 
   meta = {
     description = "High-performance, multi-process, GPU-accelerated library for distributed basic dense linear algebra";
