From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensplat: build for `cudaCapabilities`
Date: Mon, 16 Nov 2026 22:00:53 +0000
Message-ID: <589194.patch.317df2d62d49@nixpkgs.nixlore.dev>
In-Reply-To: <589194@nixpkgs.nixlore.dev>
References: <589194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589194/commits/317df2d62d49c8bdaa05547450a68186ddf2819d
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `CMAKE_CUDA_ARCHITECTURES`, [OpenSplat builds only for `75;80`](https://github.com/WebODM/OpenSplat/blob/4eb1c5e157853bd2742e3c9907a4ffb861a46b1c/CMakeLists.txt#L131-L133).

Now we pass `cudaPackages.flags.cmakeCudaArchitecturesString` instead.

Assisted-By: Claude Opus 5.5

Ref: #587421
---
 pkgs/by-name/op/opensplat/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index 9af05e0fe70f..d37a318bfac6 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -10,6 +10,8 @@
   nanoflann,
   glm,
   cxxopts,
+  zlib,
+  zstd,
   nix-update-script,
   config,
   cudaSupport ? config.cudaSupport,
@@ -17,7 +19,6 @@
   rocmSupport ? config.rocmSupport,
   rocmPackages,
   autoAddDriverRunpath,
-  fetchpatch2,
 }:
 let
   torch = python3.pkgs.torch.override { inherit cudaSupport rocmSupport; };
@@ -27,7 +28,7 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "opensplat";
-  version = "1.1.4";
+  version = "1.1.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -36,16 +37,9 @@ stdenv'.mkDerivation (finalAttrs: {
     owner = "WebODM";
     repo = "OpenSplat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u2UmD0O3sUWELYb4CjQE19i4HUjLMcaWqOinQH0PPTM=";
+    hash = "sha256-quMsTtW0NeYxxGU3DRINuzxqPo1VR4Auhq5P5+X9VTA=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/WebODM/OpenSplat/commit/7fb96e86a43ac6cfd3eb3a7f6be190c5f2dbeb73.patch";
-      hash = "sha256-hWJWU/n1pRAAbExAYUap6CoSjIu2dzCToUmacSSpa0I=";
-    })
-  ];
-
   postPatch = lib.optionalString rocmSupport (
     # Recent PyTorch HIP builds no longer hipify the caching allocator namespace:
     # the symbol stays c10::cuda::CUDACachingAllocator instead of c10::hip::HIPCachingAllocator.
@@ -95,6 +89,8 @@ stdenv'.mkDerivation (finalAttrs: {
     torch.cxxdev
     torch
     opencv
+    zlib
+    zstd
   ]
   ++ lib.optionals rocmSupport [
     rocmPackages.clr
@@ -136,6 +132,7 @@ stdenv'.mkDerivation (finalAttrs: {
   ++ lib.optionals cudaSupport [
     (lib.cmakeFeature "GPU_RUNTIME" "CUDA")
     (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" cudaPackages.cuda_nvcc.outPath)
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
   passthru.updateScript = nix-update-script { };
