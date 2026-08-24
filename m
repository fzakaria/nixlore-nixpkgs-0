From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] trilinos: 16.1.0 -> 17.2.0
Date: Mon, 24 Aug 2026 13:49:55 +0000
Message-ID: <556077.patch.e387082153b0@nixpkgs.nixlore.dev>
In-Reply-To: <556077@nixpkgs.nixlore.dev>
References: <556077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556077/commits/e387082153b002ea1cb23fc2e5e371df1ac0132e
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilinos/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trilinos/package.nix b/pkgs/by-name/tr/trilinos/package.nix
index 6f9be0d259e0..ea0d92d9140a 100644
--- a/pkgs/by-name/tr/trilinos/package.nix
+++ b/pkgs/by-name/tr/trilinos/package.nix
@@ -6,6 +6,7 @@
   boost,
   cmake,
   gfortran,
+  gtest,
   lapack,
   mpi,
   suitesparse,
@@ -13,7 +14,7 @@
   withMPI ? false,
 }:
 
-# NOTE: Not all packages are enabled.  We specifically enable the ones
+# NOTE: Not all packages are enabled. We specifically enable the ones
 # required to build Xyce. If the need comes, we can enable more of them.
 
 let
@@ -43,6 +44,7 @@ let
     -DTrilinos_ENABLE_Sacado=ON
     -DTrilinos_ENABLE_Stokhos=ON
     -DTrilinos_ENABLE_Kokkos=ON
+    -DTrilinos_ENABLE_ShyLU_NodeTacho=ON
     -DTrilinos_ENABLE_ALL_OPTIONAL_PACKAGES=OFF
     -DTrilinos_ENABLE_CXX11=ON
     -DTPL_ENABLE_AMD=ON
@@ -60,15 +62,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "trilinos";
-  version = "16.1.0";
+  version = "17.2.0";
 
   src = fetchFromGitHub {
     owner = "trilinos";
     repo = "Trilinos";
     tag = "trilinos-release-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-9Yn79kt7JHS30lc+qImSbLOU3Cdb87S3xmlm3v9G1uo=";
+    hash = "sha256-S05iv5f4BiQ4P5tlJcOSSDYiWyKsRy0Q15SGncuZDCw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gfortran
@@ -78,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     blas
     boost
+    gtest
     lapack
     suitesparse
   ]
@@ -108,7 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://trilinos.org";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ fbeffa ];
+    maintainers = with lib.maintainers; [
+      fbeffa
+      evanwporter
+    ];
     platforms = lib.platforms.all;
   };
 })
