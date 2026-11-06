From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer-python: add missing CUDA libraries to cudaHome
Date: Fri, 06 Nov 2026 00:13:10 +0000
Message-ID: <583827.patch.c084c127b0a9@nixpkgs.nixlore.dev>
In-Reply-To: <583827@nixpkgs.nixlore.dev>
References: <583827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583827/commits/c084c127b0a92d8d8159cef35ad493b4c656f30f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cudaHome is the CUDA_HOME of flashinfer's JIT, and of the flashinfer-jit-cache build. It lacked:
- cuda_nvrtc: the CUTLASS fused MoE module includes nvrtc.h and links -lnvrtc;
- libcusparse, libcusolver and nccl: dcp_lse_reduce includes torch's ATen/cuda/CUDAContext.h
  (cusparse.h, cusolverDn.h) and c10d's NCCLUtils.hpp (nccl.h), and links -lnccl.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/flashinfer-python/default.nix            | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index 5f0859e95765..cccf61350789 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -175,8 +175,14 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
             cuda_crt
             cuda_cudart
             cuda_nvcc
+            cuda_nvrtc # nvrtc.h and libnvrtc, for the CUTLASS fused MoE module
             libcublas
             libcurand
+            # dcp_lse_reduce includes torch's ATen/cuda/CUDAContext.h (cusparse.h, cusolverDn.h) and
+            # c10d's NCCLUtils.hpp (nccl.h), and links -lnccl
+            libcusolver
+            libcusparse
+            nccl
           ]
         )
       );
