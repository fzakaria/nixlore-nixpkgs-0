From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freebsd.compat: fix building on Darwin
Date: Fri, 16 Oct 2026 21:07:27 +0000
Message-ID: <574986.patch.d07d43d7ac2f@nixpkgs.nixlore.dev>
In-Reply-To: <574986@nixpkgs.nixlore.dev>
References: <574986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574986/commits/d07d43d7ac2f73baf164a71b103b89d6b0f3fc3f
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../bsd/freebsd/pkgs/compat/package.nix            | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
index 6a23150dd323..0b4b3c0930d2 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
@@ -11,6 +11,7 @@
   freebsd-lib,
   expat,
   zlib,
+  apple-sdk,
   extraSrc ? [ ],
 }:
 
@@ -29,9 +30,9 @@ mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "lib/libc/string" # strlcpy
-    "lib/libutil"
   ]
   ++ [
+    "lib/libutil"
     "contrib/libc-pwcache"
     "contrib/libc-vis"
     "sys/libkern"
@@ -177,6 +178,9 @@ mkDerivation {
   ''
   + lib.optionalString stdenv.hostPlatform.isx86 ''
     cp ../../sys/x86/include/elf.h ../../sys/x86
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    NIX_CFLAGS_COMPILE+=" -I$PWD"
   '';
 
   setupHooks = [
@@ -205,7 +209,9 @@ mkDerivation {
   makeFlags = [
     "STRIP=-s" # flag to install, not command
     "MK_WERROR=no"
-    "HOST_INCLUDE_ROOT=${lib.getDev stdenv.cc.libc}/include"
+    "HOST_INCLUDE_ROOT=${
+      if stdenv.hostPlatform.isDarwin then "${apple-sdk.sdkroot}/usr" else lib.getDev stdenv.cc.libc
+    }/include"
     "INSTALL=boot-install"
   ];
 
@@ -217,7 +223,9 @@ mkDerivation {
     cp --no-preserve=mode -r cross-build/include/linux/* $out/1-include
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    cp --no-preserve=mode -r cross-build/include/darwin/* $out/1-include
+    cp --no-preserve=mode -r cross-build/include/mac/* $out/1-include
+    substituteInPlace $out/1-include/libutil.h \
+      --replace-fail '#include_next <util.h>' '#include "${apple-sdk.sdkroot}/usr/include/util.h"'
   '';
 
   # Compat is for making other platforms look like FreeBSD (e.g. to
