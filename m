From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/99] cudaPackages.cuda_cudart: cuda_compat can be null or unavailable
Date: Thu, 28 Aug 2025 00:24:09 +0000
Message-ID: <437723.patch.20f3fc3cfd72@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/20f3fc3cfd72bb9350a208b458a161ed47706ae3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/packages/cuda_cudart.nix     | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index 4b1619fa40ba..f85a8dc23295 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -3,7 +3,6 @@
 {
   _cuda,
   addDriverRunpath,
-  backendStdenv,
   buildRedist,
   cuda_cccl,
   cuda_compat,
@@ -12,7 +11,7 @@
   cudaAtLeast,
   lib,
 }:
-buildRedist {
+buildRedist (finalAttrs: {
   redistName = "cuda";
   pname = "cuda_cudart";
 
@@ -28,10 +27,11 @@ buildRedist {
     "stubs"
   ];
 
-  propagatedBuildOutputs = [
-    "static" # required by CMake
-    "stubs" # always propagate, even when cuda_compat is used, to avoid symbol linking errors
-  ];
+  propagatedBuildOutputs =
+    # required by CMake
+    lib.optionals (lib.elem "static" finalAttrs.outputs) [ "static" ]
+    # always propagate, even when cuda_compat is used, to avoid symbol linking errors
+    ++ lib.optionals (lib.elem "stubs" finalAttrs.outputs) [ "stubs" ];
 
   # When cuda_compat is available, propagate it.
   # NOTE: `cuda_compat` can be disabled by setting the package to `null`. This is useful in cases where
@@ -47,9 +47,8 @@ buildRedist {
     # - nv/target
     # TODO(@connorbaker): Check that the dependency offset for this is correct.
     ++ [ (lib.getOutput "include" cuda_cccl) ]
-    ++ lib.optionals (backendStdenv.hasJetsonCudaCapability && cuda_compat != null) [
-      cuda_compat
-    ];
+    # NOTE: cuda_compat may be null or unavailable
+    ++ lib.optionals (cuda_compat.meta.available or false) [ cuda_compat ];
 
   allowFHSReferences = false;
 
@@ -95,4 +94,4 @@ buildRedist {
   '';
 
   meta.description = "CUDA Runtime";
-}
+})
