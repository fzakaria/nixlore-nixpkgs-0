From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudaPackages_12_9.cuda_cccl: patch to fix missing _CCCL_PP_SPLICE_WITH_IMPL20 in preprocessor.h
Date: Wed, 11 Mar 2026 12:27:45 +0000
Message-ID: <498861.patch.49a82e7410b9@nixpkgs.nixlore.dev>
In-Reply-To: <498861@nixpkgs.nixlore.dev>
References: <498861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498861/commits/49a82e7410b95c58c5cd747a8f3c8dd1d6b776dd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR: https://github.com/NVIDIA/cccl/pull/4972

Issue: https://github.com/NVIDIA/cccl/issues/4967
---
 .../cuda-modules/packages/cuda_cccl.nix            | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cccl.nix b/pkgs/development/cuda-modules/packages/cuda_cccl.nix
index ee0839f6aa5b..e49e0aa8427c 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cccl.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cccl.nix
@@ -1,7 +1,9 @@
 {
   buildRedist,
   cudaAtLeast,
+  cudaOlder,
   lib,
+  fetchpatch,
 }:
 buildRedist {
   redistName = "cuda";
@@ -23,6 +25,18 @@ buildRedist {
     rmdir -v "$PWD/include/cccl"
   '';
 
+  patches = lib.optionals (cudaAtLeast "12.9" && cudaOlder "13.0") [
+    # Fix missing _CCCL_PP_SPLICE_WITH_IMPL20 in preprocessor.h
+    # https://github.com/NVIDIA/cccl/issues/4967
+    # https://github.com/NVIDIA/cccl/pull/4972
+    (fetchpatch {
+      name = "fix-missing-_CCCL_PP_SPLICE_WITH_IMPL20";
+      url = "https://github.com/NVIDIA/cccl/commit/2c2276d8b19d737cb16811ce2eb761030f472e60.patch";
+      stripLen = 1;
+      hash = "sha256-hYfMFsd7Y8CwuNGaPYG6uEB+lg1TmWSIIU5ToVMULKY=";
+    })
+  ];
+
   # NVIDIA, in their wisdom, expect CCCL to be a directory inside include.
   # https://github.com/NVIDIA/cutlass/blob/087c84df83d254b5fb295a7a408f1a1d554085cf/CMakeLists.txt#L773
   postInstall = lib.optionalString (cudaAtLeast "13.0") ''
