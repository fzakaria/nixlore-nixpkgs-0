From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.torch: add uccSupport
Date: Fri, 20 Nov 2026 03:52:46 +0000
Message-ID: <590726.patch.10f4370f7725@nixpkgs.nixlore.dev>
In-Reply-To: <590726@nixpkgs.nixlore.dev>
References: <590726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590726/commits/10f4370f77259a052309c0e663438f7fd9628715
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an off-by-default option to build c10d's UCC process group
(ProcessGroupUCC, `torch.distributed` backend "ucc") against Nixpkgs' ucc
and ucx.

torch only supports a system UCC: cmake/External/ucc.cmake fails with
USE_SYSTEM_UCC=OFF, and otherwise links ucc::ucc, ucx::ucs and ucx::ucp
from find_package(UCC) and find_package(UCX). UCC is Linux-only, so other
platforms are marked broken:
https://github.com/pytorch/pytorch/blob/v2.15.0/CMakeLists.txt#L478-L483
https://github.com/pytorch/pytorch/blob/v2.15.0/cmake/Dependencies.cmake#L1236-L1244
https://github.com/pytorch/pytorch/blob/v2.15.0/cmake/External/ucc.cmake

ucc and ucx are also propagated to CMake consumers of libtorch through
cxxdev, as mpi is.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/torch/source/default.nix   | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 2acd67cfe3f8..dc14fd773f6b 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -34,6 +34,10 @@
   withTensorboard ? false,
   MPISupport ? false,
   mpi,
+  # c10d's UCC process group (ProcessGroupUCC)
+  uccSupport ? false,
+  ucc,
+  ucx,
   buildDocs ? false,
   targetPackages,
 
@@ -264,6 +268,8 @@ let
     "CUDA is not targeting Linux" = cudaSupport && !stdenv.hostPlatform.isLinux;
     "NVPL is not available on the host platform" =
       nvplSupport && !lib.meta.availableOn stdenv.hostPlatform cudaPackages.nvpl_blas;
+    "UCC is not available on the host platform" =
+      uccSupport && !lib.meta.availableOn stdenv.hostPlatform ucc;
     "Unsupported CUDA version" =
       cudaSupport
       && !(builtins.elem cudaPackages.cudaMajorVersion [
@@ -577,6 +583,11 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   // lib.optionalAttrs vulkanSupport {
     VULKAN_SDK = shaderc.bin;
   }
+  // lib.optionalAttrs uccSupport {
+    # cmake/External/ucc.cmake only supports a system UCC.
+    USE_UCC = setBool true;
+    USE_SYSTEM_UCC = setBool true;
+  }
   // lib.optionalAttrs nvplSupport {
     # cmake/Dependencies.cmake links nvpl::blas_lp64_omp from find_package(NVPL_BLAS);
     # cmake/Modules/FindLAPACK.cmake then uses nvpl::lapack_lp64_omp from find_package(NVPL_LAPACK).
@@ -700,6 +711,10 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_26 ]
   ++ lib.optionals tritonSupport [ _tritonEffective ]
   ++ lib.optionals MPISupport [ mpi ]
+  ++ lib.optionals uccSupport [
+    ucc
+    ucx
+  ]
   ++ lib.optionals rocmSupport [
     rocmtoolkit_joined
     rocmPackages.clr # Added separately so setup hook applies
@@ -730,7 +745,13 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ];
 
   propagatedCxxBuildInputs =
-    [ ] ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+    [ ]
+    ++ lib.optionals MPISupport [ mpi ]
+    ++ lib.optionals uccSupport [
+      ucc
+      ucx
+    ]
+    ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
 
   # Tests take a long time and may be flaky, so just sanity-check imports
   doCheck = false;
