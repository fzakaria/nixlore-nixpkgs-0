From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] magma: apply magma-split-cuda-libs.patch
Date: Sat, 07 Mar 2026 18:50:00 +0000
Message-ID: <497669.patch.f594eadff4b4@nixpkgs.nixlore.dev>
In-Reply-To: <497669@nixpkgs.nixlore.dev>
References: <497669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497669/commits/f594eadff4b44f01ccc774cb2e3861eeb89da168
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magma/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index 69a962acb830..6217a5553543 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -5,6 +5,7 @@
   cudaPackages,
   cudaSupport ? config.cudaSupport,
   fetchFromGitHub,
+  fetchpatch,
   gfortran,
   gpuTargets ? [ ], # Non-CUDA targets, that is HIP
   rocmPackages,
@@ -121,6 +122,17 @@ stdenv.mkDerivation (finalAttrs: {
     "test"
   ];
 
+  patches = lib.optionals cudaSupport [
+    # Split CUDA kernels into separate libraries to avoid relocation overflow
+    # when building for many CUDA architectures.
+    # https://github.com/icl-utk-edu/magma/pull/82
+    (fetchpatch {
+      name = "magma-split-cuda-libs.patch";
+      url = "https://github.com/icl-utk-edu/magma/commit/9bc78f5250c23582d2a5c5ff1fddc7deea0d42b0.patch";
+      hash = "sha256-iRh4MszeLEeHwtU1mcbLUASUUlboqi1JyGmXj10AlAk=";
+    })
+  ];
+
   postPatch = ''
     # For rocm version script invoked by cmake
     patchShebangs tools/
@@ -195,6 +207,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lists.optionals cudaSupport [
     (strings.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
+    # Split CUDA kernels into separate libraries to avoid relocation overflow
+    # when building for many CUDA architectures.
+    (strings.cmakeBool "MAGMA_BUILD_SPLIT_CUDA" true)
   ]
   ++ lists.optionals rocmSupport [
     (strings.cmakeFeature "CMAKE_C_COMPILER" "${rocmPackages.clang}/bin/clang")
@@ -389,9 +404,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Cf. https://github.com/icl-utk-edu/magma/blob/v2.10.0/CMakeLists.txt#L24-L31
     broken =
-      # dynamic CUDA support is broken https://github.com/NixOS/nixpkgs/issues/239237
-      (cudaSupport && !static)
-      || !(cudaSupport || rocmSupport) # At least one back-end enabled
+      !(cudaSupport || rocmSupport) # At least one back-end enabled
       || (cudaSupport && rocmSupport); # Mutually exclusive
   };
 })
