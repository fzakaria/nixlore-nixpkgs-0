From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libedit: fix cygwin build
Date: Fri, 05 Dec 2025 19:26:45 +0000
Message-ID: <468201.patch.950ab449144c@nixpkgs.nixlore.dev>
In-Reply-To: <468201@nixpkgs.nixlore.dev>
References: <468201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468201/commits/950ab449144c3dd4408b7d3bf7061053b1d6a5cd
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libedit/01-cygwin.patch | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/li/libedit/01-cygwin.patch b/pkgs/by-name/li/libedit/01-cygwin.patch
index 33bd39ed61e5..ef6aa79c9561 100644
--- a/pkgs/by-name/li/libedit/01-cygwin.patch
+++ b/pkgs/by-name/li/libedit/01-cygwin.patch
@@ -1,17 +1,3 @@
---- libedit-20120311-3.0/src/chartype.h	2012-03-11 10:54:58.000000000 +0100
-+++ libedit-20120311-3.0/src/chartype.h	2012-05-03 19:00:20.651847423 +0200
-@@ -56,9 +56,11 @@
- /* Oh for a <uchar.h> with char32_t and __STDC_UTF_32__ in it...
-  * ref: ISO/IEC DTR 19769
-  */
-+#ifndef __CYGWIN__
- #if WCHAR_MAX < INT32_MAX
- #warning Build environment does not support non-BMP characters
- #endif
-+#endif
- 
- #ifndef HAVE_WCSDUP
- wchar_t *wcsdup(const wchar_t *s);
 --- libedit-20120311-3.0/src/editline/readline.h	2011-02-26 23:42:59.000000000 +0100
 +++ libedit-20120311-3.0/src/editline/readline.h	2012-05-03 19:00:49.211244803 +0200
 @@ -75,7 +75,7 @@ typedef KEYMAP_ENTRY *Keymap;
@@ -23,3 +9,14 @@
  #include <sys/ttydefaults.h>
  #endif
  #ifndef CTRL
+
+--- a/src/read.c
++++ b/src/read.c
+@@ -51,6 +51,7 @@ __RCSID("$NetBSD: read.c,v 1.109 2025/01/03 00:40:08 rillig Exp $");
+ #include <stdlib.h>
+ #include <string.h>
+ #include <unistd.h>
++#include <sys/ioctl.h>
+ 
+ #include "el.h"
+ #include "fcns.h"
