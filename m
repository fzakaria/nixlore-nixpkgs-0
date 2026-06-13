From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppcheck: 2.18.3 -> 2.21.0
Date: Sat, 13 Jun 2026 06:12:47 +0000
Message-ID: <531250.patch.68999056492a@nixpkgs.nixlore.dev>
In-Reply-To: <531250@nixpkgs.nixlore.dev>
References: <531250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531250/commits/68999056492aaad2cf138df850c8bc718e0afbd9
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cppcheck-opensource/cppcheck/releases/tag/2.21.0
---
 pkgs/by-name/cp/cppcheck/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
index 2af1ab22eff4..3d523fa464ca 100644
--- a/pkgs/by-name/cp/cppcheck/package.nix
+++ b/pkgs/by-name/cp/cppcheck/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
 
   # nativeBuildInputs
+  cmake,
   docbook_xml_dtd_45,
   docbook_xsl,
   installShellFiles,
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    cmake
     docbook_xml_dtd_45
     docbook_xsl
     installShellFiles
@@ -50,11 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
     (python3.withPackages (ps: [ ps.pygments ]))
   ];
 
-  makeFlags = [
-    "PREFIX=$(out)"
-    "MATCHCOMPILER=yes"
-    "FILESDIR=$(out)/share/cppcheck"
-    "HAVE_RULES=yes"
+  cmakeFlags = with lib.strings; [
+    (cmakeBool "BUILD_MANPAGE" true)
+    (cmakeBool "MATCHCOMPILER" true)
+    (cmakeFeature "FILESDIR" "${placeholder "out"}/share/cppcheck")
+    (cmakeBool "HAVE_RULES" true)
+    (cmakeFeature "DB2MAN" "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl")
   ];
 
   enableParallelBuilding = true;
@@ -67,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail 'PCRE_CONFIG = $(shell which pcre-config)' 'PCRE_CONFIG = $(PKG_CONFIG) libpcre'
+    substituteInPlace man/CMakeLists.txt \
+       --replace-fail "/usr/share/sgml/docbook/stylesheet/xsl/nwalsh/manpages/docbook.xsl" \
+                     "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
   ''
   # Expected:
   # Internal Error. MathLib::toDoubleNumber: conversion failed: 1invalid
@@ -88,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    installManPage cppcheck.1
+    installManPage man/cppcheck.1
   '';
 
   nativeInstallCheckInputs = [
