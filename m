From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensplat: 1.1.4 -> 1.1.5
Date: Sun, 16 Aug 2026 02:51:29 +0000
Message-ID: <553190.patch.bfd6a75c6c0f@nixpkgs.nixlore.dev>
In-Reply-To: <553190@nixpkgs.nixlore.dev>
References: <553190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553190/commits/bfd6a75c6c0f62f73f562d6de2e3b00b94ffd653
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensplat/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index acc14b72588c..595af5c23f85 100644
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
     owner = "pierotofy";
     repo = "OpenSplat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u2UmD0O3sUWELYb4CjQE19i4HUjLMcaWqOinQH0PPTM=";
+    hash = "sha256-quMsTtW0NeYxxGU3DRINuzxqPo1VR4Auhq5P5+X9VTA=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/pierotofy/OpenSplat/commit/7fb96e86a43ac6cfd3eb3a7f6be190c5f2dbeb73.patch";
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
