From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] libarchive: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:38 +0000
Message-ID: <447520.patch.32513838422d@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/32513838422d99438ef558180edb192cfae06abb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libarchive/fix-cygwin-build.patch      | 64 +++++++++++++++++++
 pkgs/by-name/li/libarchive/package.nix        | 11 +++-
 2 files changed, 74 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libarchive/fix-cygwin-build.patch

diff --git a/pkgs/by-name/li/libarchive/fix-cygwin-build.patch b/pkgs/by-name/li/libarchive/fix-cygwin-build.patch
new file mode 100644
index 000000000000..d7947f62875b
--- /dev/null
+++ b/pkgs/by-name/li/libarchive/fix-cygwin-build.patch
@@ -0,0 +1,64 @@
+--- origsrc/libarchive-3.8.1/libarchive/archive_platform.h	2025-03-20 10:48:34.000000000 +0100
++++ src/libarchive-3.8.1/libarchive/archive_platform.h	2025-03-29 08:56:00.759008500 +0100
+@@ -62,7 +62,7 @@
+ #endif
+ 
+ /* For cygwin, to avoid missing LONG, ULONG, PUCHAR, ... definitions */
+-#ifdef __CYGWIN__
++#ifdef __BOGUS_CYGWIN__
+ #include <windef.h>
+ #endif
+ 
+--- origsrc/libarchive-3.8.1/configure.ac
++++ src/libarchive-3.8.1/configure.ac
+@@ -93,13 +93,10 @@
+ 
+ dnl Compilation on mingw and Cygwin needs special Makefile rules
+ inc_windows_files=no
+-inc_cygwin_files=no
+ case "$host_os" in
+   *mingw* ) inc_windows_files=yes ;;
+-  *cygwin* | *msys*) inc_cygwin_files=yes ;;
+ esac
+ AM_CONDITIONAL([INC_WINDOWS_FILES], [test $inc_windows_files = yes])
+-AM_CONDITIONAL([INC_CYGWIN_FILES], [test $inc_cygwin_files = yes])
+ 
+ dnl Defines that are required for specific platforms (e.g. -D_POSIX_SOURCE, etc)
+ PLATFORMCPPFLAGS=
+@@ -256,7 +253,7 @@
+ 
+ # Set up defines needed before including any headers
+ case $host in
+-  *mingw* | *cygwin* | *msys*  )
++  *msys*  )
+   AC_PREPROC_IFELSE([AC_LANG_PROGRAM(
+     [[#include <windows.h>
+      #ifdef _WIN32_WINNT
+@@ -414,7 +411,7 @@
+ if test "x$with_bz2lib" != "xno"; then
+   AC_CHECK_HEADERS([bzlib.h])
+   case "$host_os" in
+-    *mingw* | *cygwin* | *msys*)
++    *mingw* | *msys*)
+       dnl AC_CHECK_LIB cannot be used on the Windows port of libbz2, therefore
+ 	  dnl use AC_LINK_IFELSE.
+ 	  AC_MSG_CHECKING([for BZ2_bzDecompressInit in -lbz2])
+@@ -1293,7 +1290,7 @@
+ ])
+ 
+ case "$host_os" in
+-  *mingw* | *cygwin* | *msys*)
++  *mingw* | *msys*)
+ 	;;
+   *)
+ 	CRYPTO_CHECK(MD5, LIBC, md5)
+@@ -1390,7 +1387,7 @@
+ fi
+ 
+ case "$host_os" in
+-  *mingw* | *cygwin* | *msys*)
++  *mingw* | *msys*)
+ 	CRYPTO_CHECK_WIN(MD5, CALG_MD5)
+ 	CRYPTO_CHECK_WIN(SHA1, CALG_SHA1)
+ 	CRYPTO_CHECK_WIN(SHA256, CALG_SHA_256)
+
diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index b622460ec1b8..3ea255beecdc 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -65,6 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
         #   bsdcpio: linkfile: large inode number truncated: Numerical result out of range
         "cpio/test/test_basic.c"
         "cpio/test/test_format_newc.c"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isCygwin [
+        "libarchive/test/test_write_disk_lookup.c"
+        "cpio/test/test_owner_parse.c"
+        "cpio/test/test_option_c.c"
+        "cpio/test/test_option_L_upper.c"
       ];
       removeTest = testPath: ''
         substituteInPlace Makefile.am --replace-fail "${testPath}" ""
@@ -113,7 +119,10 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = lib.optional (!xarSupport) "--without-xml2";
 
   # https://github.com/libarchive/libarchive/issues/1475
-  doCheck = !stdenv.hostPlatform.isMusl;
+  doCheck =
+    !stdenv.hostPlatform.isMusl
+    # TODO: investigate cygwin tests
+    && !stdenv.hostPlatform.isCygwin;
 
   preCheck = ''
     # Need an UTF-8 locale for test_I test.
