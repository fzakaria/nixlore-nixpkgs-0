From: "Gregor Burger" <gregor.burger@bhs-technologies.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libjpeg-turbo: fix mingw build
Date: Wed, 18 Mar 2026 10:03:38 +0000
Message-ID: <500981.patch.78dd286f1c37@nixpkgs.nixlore.dev>
In-Reply-To: <500981@nixpkgs.nixlore.dev>
References: <500981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500981/commits/78dd286f1c379a9cc1677bcdf4ecdb0b00e35eed
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- old patch did not apply cleanly anymore and is not needed anymore,
therefore it was removed
- add updated patch from https://github.com/msys2/MINGW-packages/blob/master/mingw-w64-libjpeg-turbo/0001-header-compat.mingw.patch
---
 .../0001-header-compat.mingw.patch            | 31 +++++++++++++++++++
 .../li/libjpeg_turbo/mingw-boolean.patch      | 19 ------------
 pkgs/by-name/li/libjpeg_turbo/package.nix     |  2 +-
 3 files changed, 32 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/li/libjpeg_turbo/0001-header-compat.mingw.patch
 delete mode 100644 pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch

diff --git a/pkgs/by-name/li/libjpeg_turbo/0001-header-compat.mingw.patch b/pkgs/by-name/li/libjpeg_turbo/0001-header-compat.mingw.patch
new file mode 100644
index 000000000000..b9ab3cc3f8de
--- /dev/null
+++ b/pkgs/by-name/li/libjpeg_turbo/0001-header-compat.mingw.patch
@@ -0,0 +1,31 @@
+--- libjpeg-turbo-1.2.90/src/jmorecfg.h.orig	2013-04-04 15:08:10 +0400
++++ libjpeg-turbo-1.2.90/src/jmorecfg.h	2013-04-04 16:23:13 +0400
+@@ -12,6 +12,12 @@
+  * optimizations.  Most users will not need to touch this file.
+  */
+ 
++/* prevents conflicts */
++#if defined(__MINGW32__)
++#include <shlwapi.h> /* typedefs INT16 and INT32 */
++
++#define HAVE_BOOLEAN
++#endif
+ 
+ /*
+  * Define BITS_IN_JSAMPLE as either
+@@ -118,6 +118,7 @@
+ #endif /* HAVE_UNSIGNED_CHAR */
+ 
+ 
++#ifndef _BASETSD_H_		/* basestd.h from mingw-w64 defines UINT8, UINT16, INT16, INT32 */
+ /* These typedefs are used for various table entries and so forth.
+  * They must be at least as wide as specified; but making them too big
+  * won't cost a huge amount of memory, so we don't provide special
+@@ -158,6 +158,7 @@
+ #ifndef XMD_H                   /* X11/xmd.h correctly defines INT32 */
+ typedef long INT32;
+ #endif
++#endif
+ 
+ /* Datatype used for image dimensions.  The JPEG standard only supports
+  * images up to 64K*64K due to 16-bit fields in SOF markers.  Therefore
diff --git a/pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch b/pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch
deleted file mode 100644
index c68ee5afcfb6..000000000000
--- a/pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Ported to updated libjpeg-turbo from
-https://github.com/msys2/MINGW-packages/blob/master/mingw-w64-libjpeg-turbo/jpeg-typedefs.patch
---- a/src/jmorecfg.h
-+++ b/src/jmorecfg.h
-@@ -200,6 +200,14 @@
-  */
- 
- #ifndef HAVE_BOOLEAN
-+#if defined(_WIN32) && !defined(HAVE_BOOLEAN)
-+#ifndef __RPCNDR_H__
-+typedef unsigned char boolean;
-+#endif
-+#define HAVE_BOOLEAN
-+#endif
-+#if !defined(HAVE_BOOLEAN) && !defined(__RPCNDR_H__)
- typedef int boolean;
- #endif
-+#endif
- #ifndef FALSE                   /* in case these macros already exist */
diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index deeed0c7d87d..e59e36c92ede 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches =
     [ ]
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
-      ./mingw-boolean.patch
+      ./0001-header-compat.mingw.patch
     ];
 
   outputs = [
