From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hdf5: move all arguments out of top-level
Date: Fri, 24 Apr 2026 13:58:37 +0000
Message-ID: <513085.patch.faa1ddd92a25@nixpkgs.nixlore.dev>
In-Reply-To: <513085@nixpkgs.nixlore.dev>
References: <513085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513085/commits/faa1ddd92a253847aff11fe0a220f1b9b1a76783
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - use finalAttrs, use strictDeps and structuredAttrs, use tag, remove optionals from let binding, add cmakeFeature to let binding, and move args out of top-level

Assisted-by: Cursor Composer 2.5
---
 pkgs/tools/misc/hdf5/default.nix | 16 ++++++++++------
 pkgs/top-level/all-packages.nix  |  5 +----
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 2b336f722305..e24cd781a8bf 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -8,7 +8,8 @@
   removeReferencesTo,
   cppSupport ? true,
   fortranSupport ? false,
-  fortran,
+  gfortran,
+  fortran ? gfortran,
   zlibSupport ? true,
   zlib,
   szipSupport ? true,
@@ -29,10 +30,10 @@
 assert !cppSupport || !mpiSupport;
 
 let
-  inherit (lib) optional optionals;
+  inherit (lib) cmakeFeature optional;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.14.6";
   pname =
     "hdf5"
@@ -41,10 +42,13 @@ stdenv.mkDerivation rec {
     + lib.optionalString mpiSupport "-mpi"
     + lib.optionalString threadsafe "-threadsafe";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "HDFGroup";
     repo = "hdf5";
-    rev = "hdf5_${version}";
+    tag = "hdf5_${finalAttrs.version}";
     hash = "sha256-mJTax+VWAL3Amkq3Ij8fxazY2nfpMOTxYMUQlTvY/rg=";
   };
 
@@ -105,7 +109,7 @@ stdenv.mkDerivation rec {
       with stdenv.hostPlatform; !(isDarwin && isx86_64)
     ))
   ]
-  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion);
+  ++ optional (apiVersion != null) (cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion);
 
   postInstall = ''
     find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
@@ -152,4 +156,4 @@ stdenv.mkDerivation rec {
     homepage = "https://www.hdfgroup.org/HDF5/";
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88ec193a91e8..4d99b8385894 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2343,10 +2343,7 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5 = callPackage ../tools/misc/hdf5 {
-    fortranSupport = false;
-    fortran = gfortran;
-  };
+  hdf5 = callPackage ../tools/misc/hdf5 { };
 
   hdf5_1_10 = callPackage ../tools/misc/hdf5/1.10.nix { };
 
