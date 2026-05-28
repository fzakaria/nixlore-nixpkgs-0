From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_cccl: fix cpp syntax error on CUDA 13.2
Date: Thu, 28 May 2026 22:03:04 +0000
Message-ID: <525369.patch.4b31bed9830c@nixpkgs.nixlore.dev>
In-Reply-To: <525369@nixpkgs.nixlore.dev>
References: <525369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525369/commits/4b31bed9830caae394411c9fd9be39f3080c19b9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NVIDIA/cccl/pull/8771

Fixes onnxruntime: https://github.com/microsoft/onnxruntime/issues/28023
---
 .../cuda-modules/packages/cuda_cccl.nix       | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cccl.nix b/pkgs/development/cuda-modules/packages/cuda_cccl.nix
index e49e0aa8427c..a10f165f2543 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cccl.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cccl.nix
@@ -25,17 +25,29 @@ buildRedist {
     rmdir -v "$PWD/include/cccl"
   '';
 
-  patches = lib.optionals (cudaAtLeast "12.9" && cudaOlder "13.0") [
-    # Fix missing _CCCL_PP_SPLICE_WITH_IMPL20 in preprocessor.h
-    # https://github.com/NVIDIA/cccl/issues/4967
-    # https://github.com/NVIDIA/cccl/pull/4972
-    (fetchpatch {
-      name = "fix-missing-_CCCL_PP_SPLICE_WITH_IMPL20";
-      url = "https://github.com/NVIDIA/cccl/commit/2c2276d8b19d737cb16811ce2eb761030f472e60.patch";
-      stripLen = 1;
-      hash = "sha256-hYfMFsd7Y8CwuNGaPYG6uEB+lg1TmWSIIU5ToVMULKY=";
-    })
-  ];
+  patches =
+    lib.optionals (cudaAtLeast "12.9" && cudaOlder "13.0") [
+      # Fix missing _CCCL_PP_SPLICE_WITH_IMPL20 in preprocessor.h
+      # https://github.com/NVIDIA/cccl/issues/4967
+      # https://github.com/NVIDIA/cccl/pull/4972
+      (fetchpatch {
+        name = "fix-missing-_CCCL_PP_SPLICE_WITH_IMPL20";
+        url = "https://github.com/NVIDIA/cccl/commit/2c2276d8b19d737cb16811ce2eb761030f472e60.patch";
+        stripLen = 1;
+        hash = "sha256-hYfMFsd7Y8CwuNGaPYG6uEB+lg1TmWSIIU5ToVMULKY=";
+      })
+    ]
+    ++ lib.optionals (cudaAtLeast "13.2") [
+      # Fix onnxruntime compilation error: https://github.com/microsoft/onnxruntime/issues/28023
+      # Backport: https://github.com/NVIDIA/cccl/pull/8771
+      (fetchpatch {
+        name = "fix-invalid-cpp-syntax";
+        url = "https://github.com/NVIDIA/cccl/commit/8e41eeabe54ab9ae48ad5640cfa7153b0a1071af.patch";
+        stripLen = 2;
+        extraPrefix = "include/";
+        hash = "sha256-eko1GSD2NPSLtbQ3diwgKMbuS6wU9lHDOajLJy5lBwM=";
+      })
+    ];
 
   # NVIDIA, in their wisdom, expect CCCL to be a directory inside include.
   # https://github.com/NVIDIA/cutlass/blob/087c84df83d254b5fb295a7a408f1a1d554085cf/CMakeLists.txt#L773
