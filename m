From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xyce: 7.9 -> 7.10
Date: Mon, 08 Dec 2025 01:55:43 +0000
Message-ID: <468848.patch.329f712d5c26@nixpkgs.nixlore.dev>
In-Reply-To: <468848@nixpkgs.nixlore.dev>
References: <468848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468848/commits/329f712d5c26d3f303f7f799439c727081ddaecc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12140ab330d1ec572d88450af09540599779953f)
---
 pkgs/by-name/xy/xyce/package.nix | 35 ++++++++++++--------------------
 1 file changed, 13 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
index 56fa6243fdeb..b8eba42a7ccf 100644
--- a/pkgs/by-name/xy/xyce/package.nix
+++ b/pkgs/by-name/xy/xyce/package.nix
@@ -3,10 +3,9 @@
   fetchFromGitHub,
   fetchgit,
   lib,
-  autoconf,
-  automake,
   bison,
   blas,
+  cmake,
   flex,
   fftw,
   gfortran,
@@ -31,21 +30,23 @@
 assert withMPI -> trilinos.withMPI;
 
 let
-  version = "7.9.0";
+  version = "7.10.0";
 
   # using fetchurl or fetchFromGitHub doesn't include the manuals
   # due to .gitattributes files
   xyce_src = fetchgit {
+    name = "Xyce";
     url = "https://github.com/Xyce/Xyce.git";
     rev = "Release-${version}";
-    sha256 = "sha256-m8tHQYBs0hjepTDswrDJFRCPY941Ew98gYRPuQMdKZA=";
+    hash = "sha256-8cvglBCykZVQk3BD7VE3riXfJ0PAEBwsoloqUsrMlBc=";
   };
 
   regression_src = fetchFromGitHub {
+    name = "Xyce_Regression";
     owner = "Xyce";
     repo = "Xyce_Regression";
     rev = "Release-${version}";
-    sha256 = "sha256-7Jvt2LUw2C201pMp9CHnhOwMzxU7imfrRKCb3wu3Okk=";
+    hash = "sha256-aA/4UpzSb+EeJ1RVkVwSKiNh7BDcLHxNDnKXZmnCBmI=";
   };
 in
 
@@ -60,27 +61,15 @@ stdenv.mkDerivation rec {
 
   sourceRoot = xyce_src.name;
 
-  preConfigure = "./bootstrap";
-
-  configureFlags = [
-    "CXXFLAGS=-O3"
-    "--enable-xyce-shareable"
-    "--enable-shared"
-    "--enable-stokhos"
-    "--enable-amesos2"
-  ]
-  ++ lib.optionals withMPI [
-    "--enable-mpi"
-    "CXX=mpicxx"
-    "CC=mpicc"
-    "F77=mpif77"
+  cmakeFlags = lib.optionals withMPI [
+    "-DCMAKE_C_COMPILER=mpicc"
+    "-DCMAKE_CXX_COMPILER=mpicxx"
   ];
 
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    autoconf
-    automake
+    cmake
     gfortran
     libtool_2
   ]
@@ -145,7 +134,7 @@ stdenv.mkDerivation rec {
   checkPhase = ''
     XYCE_BINARY="$(pwd)/src/Xyce"
     EXECSTRING="${lib.optionalString withMPI "mpirun -np 2 "}$XYCE_BINARY"
-    TEST_ROOT="$(pwd)/../${regression_src.name}"
+    TEST_ROOT="$(pwd)/../../${regression_src.name}"
 
     # Honor the TMP variable
     sed -i -E 's|/tmp|\$TMP|' $TEST_ROOT/TestScripts/suggestXyceTagList.sh
@@ -171,6 +160,7 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = lib.optionalString enableDocs ''
+    pushd ../../${xyce_src.name}
     local docFiles=("doc/Users_Guide/Xyce_UG"
       "doc/Reference_Guide/Xyce_RG"
       "doc/Release_Notes/Release_Notes_${lib.versions.majorMinor version}/Release_Notes_${lib.versions.majorMinor version}")
@@ -192,6 +182,7 @@ stdenv.mkDerivation rec {
       install -t $doc/share/doc/${pname}-${version}/ $(basename $d.pdf)
       popd
     done
+    popd
   '';
 
   meta = with lib; {
