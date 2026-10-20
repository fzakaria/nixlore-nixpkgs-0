From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppcheck: remove rules support to drop pcre
Date: Tue, 20 Oct 2026 15:29:31 +0000
Message-ID: <576448.patch.15107a0fd05b@nixpkgs.nixlore.dev>
In-Reply-To: <576448@nixpkgs.nixlore.dev>
References: <576448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576448/commits/15107a0fd05b165fd4742b594d4d758e25783c04
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre support is optional as it's only used for the rules feature. Other
distros do the same, such as Arch Linux[^0] or Debian[^1].

[^0]: https://gitlab.archlinux.org/archlinux/packaging/packages/cppcheck/-/commit/9b32321f68eab7519b6f46dc04fedcbd894462b2
[^1]: https://salsa.debian.org/reichel/cppcheck/-/commit/82df7e7d2aaa717eb594d69861f10d2e4d383ad7

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/cp/cppcheck/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
index a3acf57ec9b3..7bbc88bff597 100644
--- a/pkgs/by-name/cp/cppcheck/package.nix
+++ b/pkgs/by-name/cp/cppcheck/package.nix
@@ -12,9 +12,6 @@
   python3,
   which,
 
-  # buildInputs
-  pcre,
-
   versionCheckHook,
   gitUpdater,
 }:
@@ -46,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    pcre
     (python3.withPackages (ps: [ ps.pygments ]))
   ];
 
@@ -54,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=$(out)"
     "MATCHCOMPILER=yes"
     "FILESDIR=$(out)/share/cppcheck"
-    "HAVE_RULES=yes"
+    "HAVE_RULES=" # Requires pcre1. See https://github.com/cppcheck-opensource/cppcheck/pull/8382
   ];
 
   enableParallelBuilding = true;
@@ -64,16 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
   doInstallCheck = true;
 
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail 'PCRE_CONFIG = $(shell which pcre-config)' 'PCRE_CONFIG = $(PKG_CONFIG) libpcre'
-  ''
   # Expected:
   # Internal Error. MathLib::toDoubleNumber: conversion failed: 1invalid
   #
   # Actual:
   # Internal Error. MathLib::toDoubleNumber: input was not completely consumed: 1invalid
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace test/testmathlib.cpp \
       --replace-fail \
         'ASSERT_THROW_INTERNAL_EQUALS(MathLib::toDoubleNumber("1invalid"), INTERNAL, "Internal Error. MathLib::toDoubleNumber: conversion failed: 1invalid");' \
