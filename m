From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elpa: fix cuda build, modernize
Date: Sat, 28 Nov 2026 21:17:33 +0000
Message-ID: <594725.patch.8d8a5bab0c5b@nixpkgs.nixlore.dev>
In-Reply-To: <594725@nixpkgs.nixlore.dev>
References: <594725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594725/commits/8d8a5bab0c5bc9c631a038813a867995e75765f1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/el/elpa/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/el/elpa/package.nix b/pkgs/by-name/el/elpa/package.nix
index aceccd38a52e..71364b703546 100644
--- a/pkgs/by-name/el/elpa/package.nix
+++ b/pkgs/by-name/el/elpa/package.nix
@@ -20,7 +20,7 @@
   # present for the tests to succeed.
   enableCuda ? config.cudaSupport,
   # type of GPU architecture
-  nvidiaArch ? "sm_60",
+  nvidiaArch ? lib.head cudaPackages.flags.realArches,
   cudaPackages,
 }:
 
@@ -31,11 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "elpa";
   version = "2026.02.002";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru = { inherit (blas) isILP64; };
 
   src = fetchurl {
     url = "https://elpa.mpcdf.mpg.de/software/tarball-archive/Releases/${finalAttrs.version}/elpa-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-AuPFn+xTzY62akzBX6T78ZDPllQiciP7itVXE+lCeTI=";
+    hash = "sha256-AuPFn+xTzY62akzBX6T78ZDPllQiciP7itVXE+lCeTI=";
   };
 
   patches = [
@@ -51,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs --build ./fdep/fortran_dependencies.pl
 
     # Fix the test script generator
-    substituteInPlace Makefile.am --replace '#!/bin/bash' '#!${stdenv.shell}'
+    substituteInPlace Makefile.am --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
   ''
   + lib.optionalString enableCuda ''
     patchShebangs --build ./nvcc_wrap ./manual_cpp
@@ -66,11 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
+    mpi
     perl
   ]
   ++ lib.optionals enableCuda [
     cudaPackages.cuda_nvcc
-    cudaPackages.libcusolver
     python3
   ];
 
@@ -83,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableCuda [
     cudaPackages.cuda_cudart
     cudaPackages.libcublas
+    cudaPackages.libcusolver
   ];
 
   env =
