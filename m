From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magma: apply patch for CMake 4
Date: Sat, 20 Sep 2025 00:37:59 +0000
Message-ID: <444478.patch.87b86d0457eb@nixpkgs.nixlore.dev>
In-Reply-To: <444478@nixpkgs.nixlore.dev>
References: <444478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444478/commits/87b86d0457ebc5eeda5f2306278cd423b64a02aa
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

magma had an unnecessary CMP0037 OLD set which has been
removed upstream but not yet made it into a tagged release
---
 pkgs/by-name/ma/magma/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index 06fbe93a003d..29a0104c66e1 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -4,6 +4,7 @@
   cmake,
   cudaPackages,
   cudaSupport ? config.cudaSupport,
+  fetchpatch,
   fetchurl,
   gfortran,
   gpuTargets ? [ ], # Non-CUDA targets, that is HIP
@@ -126,6 +127,15 @@ stdenv.mkDerivation (finalAttrs: {
     "test"
   ];
 
+  patches = [
+    (fetchpatch {
+      # [PATCH] Drop CMP0037 to fix cmake 4.0 build error
+      name = "drop-cmp0037-old.patch";
+      url = "https://github.com/icl-utk-edu/magma/commit/2fecaf3f0c811344363f713669c1fe30f6879acd.patch";
+      hash = "sha256-Dfzq2gqoLSByCLWV5xvY/lXZeVa/yQ67lDSoIAa9jUU=";
+    })
+  ];
+
   postPatch = ''
     # For rocm version script invoked by cmake
     patchShebangs tools/
