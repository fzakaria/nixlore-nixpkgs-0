From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: fix cmake minimum version error - Fix RPATH error in gfal2
Date: Wed, 08 Oct 2025 21:09:55 +0000
Message-ID: <450067.patch.c908ca1c5193@nixpkgs.nixlore.dev>
In-Reply-To: <450067@nixpkgs.nixlore.dev>
References: <450067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450067/commits/c908ca1c519388c6c5ad38bb3f44413b15c378b1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applgrid: fix error with rootcling

xfitter: fix minimum cmake version
---
 pkgs/by-name/ap/applgrid/package.nix                  | 8 ++++++--
 pkgs/by-name/as/aspcud/package.nix                    | 1 +
 pkgs/by-name/cv/cvc4/package.nix                      | 4 ++++
 pkgs/by-name/da/davix/package.nix                     | 1 +
 pkgs/by-name/gf/gfal2/package.nix                     | 3 +++
 pkgs/by-name/he/hepmc2/package.nix                    | 1 +
 pkgs/by-name/sa/saga/package.nix                      | 1 +
 pkgs/by-name/xf/xfitter/package.nix                   | 4 ++++
 pkgs/development/libraries/physics/hepmc3/default.nix | 1 +
 9 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/applgrid/package.nix b/pkgs/by-name/ap/applgrid/package.nix
index e239286c4151..2fc6347fa9bf 100644
--- a/pkgs/by-name/ap/applgrid/package.nix
+++ b/pkgs/by-name/ap/applgrid/package.nix
@@ -20,15 +20,19 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     sed -i appl_grid/serialise_base.h -e '1i#include <cstdint>'
+    substituteInPlace src/Makefile.in \
+    --replace rootcint rootcling
   '';
 
-  nativeBuildInputs = [ gfortran ];
+  nativeBuildInputs = [
+    gfortran
+    root
+  ];
 
   # For some reason zlib was only needed after bump to gfortran8
   buildInputs = [
     hoppet
     lhapdf
-    root
     zlib
   ];
 
diff --git a/pkgs/by-name/as/aspcud/package.nix b/pkgs/by-name/as/aspcud/package.nix
index 4c72083c2c76..99b2164e9467 100644
--- a/pkgs/by-name/as/aspcud/package.nix
+++ b/pkgs/by-name/as/aspcud/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DASPCUD_GRINGO_PATH=${clingo}/bin/gringo"
     "-DASPCUD_CLASP_PATH=${clingo}/bin/clasp"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/cv/cvc4/package.nix b/pkgs/by-name/cv/cvc4/package.nix
index 8748d1e57926..2e3f6ad72ce4 100644
--- a/pkgs/by-name/cv/cvc4/package.nix
+++ b/pkgs/by-name/cv/cvc4/package.nix
@@ -61,6 +61,10 @@ stdenv.mkDerivation rec {
     ./cvc4-bash-patsub-replacement.patch
   ];
 
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   postPatch = ''
         # Fix missing size_t declarations by adding after pragma once or include guards
         sed -i '/#pragma once/a\
diff --git a/pkgs/by-name/da/davix/package.nix b/pkgs/by-name/da/davix/package.nix
index 5bdecbd6dff3..2a5399ff0332 100644
--- a/pkgs/by-name/da/davix/package.nix
+++ b/pkgs/by-name/da/davix/package.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
     "-DENABLE_IPV6=${boolToUpper enableIpv6}"
     "-DENABLE_TCP_NODELAY=${boolToUpper enableTcpNodelay}"
     "-DENABLE_THIRD_PARTY_COPY=${boolToUpper enableThirdPartyCopy}"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/gf/gfal2/package.nix b/pkgs/by-name/gf/gfal2/package.nix
index 63ea071efaee..756200b0b962 100644
--- a/pkgs/by-name/gf/gfal2/package.nix
+++ b/pkgs/by-name/gf/gfal2/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  autoPatchelfHook,
   # Native build inputs
   cmake,
   pkg-config,
@@ -83,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    autoPatchelfHook
   ];
 
   buildInputs = lib.unique (
@@ -123,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals finalAttrs.passthru.enablePluginStatus.xrootd [
       "-DXROOTD_INCLUDE_DIR=${xrootd.dev}/include/xrootd"
+      "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     ];
 
   doCheck = stdenv.hostPlatform.isLinux;
diff --git a/pkgs/by-name/he/hepmc2/package.nix b/pkgs/by-name/he/hepmc2/package.nix
index 6944031910ed..fcf852d8f3f5 100644
--- a/pkgs/by-name/he/hepmc2/package.nix
+++ b/pkgs/by-name/he/hepmc2/package.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-Dmomentum:STRING=GEV"
     "-Dlength:STRING=MM"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 691268e2d6a3..92cab98abf61 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     (lib.cmakeBool "OpenMP_SUPPORT" (!stdenv.hostPlatform.isDarwin))
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   meta = {
diff --git a/pkgs/by-name/xf/xfitter/package.nix b/pkgs/by-name/xf/xfitter/package.nix
index 7d54c0a76891..17a9ce3cbb10 100644
--- a/pkgs/by-name/xf/xfitter/package.nix
+++ b/pkgs/by-name/xf/xfitter/package.nix
@@ -60,6 +60,10 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional (stdenv.hostPlatform.libc == "glibc") libtirpc;
 
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString (
     stdenv.hostPlatform.libc == "glibc"
   ) "-I${libtirpc.dev}/include/tirpc";
diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
index 003f60680d04..85fc449d58a2 100644
--- a/pkgs/development/libraries/physics/hepmc3/default.nix
+++ b/pkgs/development/libraries/physics/hepmc3/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DHEPMC3_CXX_STANDARD=17"
     "-DHEPMC3_ENABLE_PYTHON=${if withPython then "ON" else "OFF"}"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ]
   ++ lib.optionals withPython [
     "-DHEPMC3_PYTHON_VERSIONS=${if python.isPy3k then "3.X" else "2.X"}"
