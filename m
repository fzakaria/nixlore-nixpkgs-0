From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] gcc: drop Darwin Ada patches
Date: Sat, 29 Aug 2026 00:48:21 +0000
Message-ID: <557566.patch.e80c46c1a0da@nixpkgs.nixlore.dev>
In-Reply-To: <557566@nixpkgs.nixlore.dev>
References: <557566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557566/commits/e80c46c1a0dac6744a7dd8b101d6f85f685e62c6
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m pretty sure these should no longer be required after the
toolchain update and SDK rework.

(cherry picked from commit 28aa84b9648a1c95e1ee9de77aa2afdd2b2c4406)
---
 .../14/gcc-darwin-remove-coreservices.patch   | 39 -------------------
 .../ada-cctools-as-detection-configure.patch  | 33 ----------------
 .../compilers/gcc/patches/default.nix         |  8 ----
 3 files changed, 80 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/14/gcc-darwin-remove-coreservices.patch
 delete mode 100644 pkgs/development/compilers/gcc/patches/ada-cctools-as-detection-configure.patch

diff --git a/pkgs/development/compilers/gcc/patches/14/gcc-darwin-remove-coreservices.patch b/pkgs/development/compilers/gcc/patches/14/gcc-darwin-remove-coreservices.patch
deleted file mode 100644
index 9d21a3c4c438..000000000000
--- a/pkgs/development/compilers/gcc/patches/14/gcc-darwin-remove-coreservices.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/config/intlmacosx.m4 b/config/intlmacosx.m4
-index 3141bf8c5..7a31862b9 100644
---- a/config/intlmacosx.m4
-+++ b/config/intlmacosx.m4
-@@ -63,7 +63,7 @@ AC_DEFUN([gt_INTL_MACOSX],
-     dnl and we have to link it in explicitly, otherwise an exception
-     dnl NSInvalidArgumentException "unrecognized selector sent to instance"
-     dnl occurs.
--    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation -Wl,-framework -Wl,CoreServices"
-+    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation"
-   fi
-   AC_SUBST([INTL_MACOSX_LIBS])
- ])
-diff --git a/gcc/configure b/gcc/configure
-index 23da7d55d..8bd09364d 100755
---- a/gcc/configure
-+++ b/gcc/configure
-@@ -13932,7 +13932,7 @@ $as_echo "#define HAVE_CFLOCALECOPYPREFERREDLANGUAGES 1" >>confdefs.h
-   INTL_MACOSX_LIBS=
-   if test $gt_cv_func_CFPreferencesCopyAppValue = yes \
-      || test $gt_cv_func_CFLocaleCopyPreferredLanguages = yes; then
--                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation -Wl,-framework -Wl,CoreServices"
-+                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation"
-   fi
- 
- 
-diff --git a/libcpp/configure b/libcpp/configure
-index 32d6aaa30..592c33881 100755
---- a/libcpp/configure
-+++ b/libcpp/configure
-@@ -7570,7 +7570,7 @@ $as_echo "#define HAVE_CFLOCALECOPYPREFERREDLANGUAGES 1" >>confdefs.h
-   INTL_MACOSX_LIBS=
-   if test $gt_cv_func_CFPreferencesCopyAppValue = yes \
-      || test $gt_cv_func_CFLocaleCopyPreferredLanguages = yes; then
--                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation -Wl,-framework -Wl,CoreServices"
-+                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation"
-   fi
- 
- 
diff --git a/pkgs/development/compilers/gcc/patches/ada-cctools-as-detection-configure.patch b/pkgs/development/compilers/gcc/patches/ada-cctools-as-detection-configure.patch
deleted file mode 100644
index e6b5b3653322..000000000000
--- a/pkgs/development/compilers/gcc/patches/ada-cctools-as-detection-configure.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-As originally implemented, the error message check
-described in the configure script
-breaks detection of Ada compiler support on x86_64-darwin,
-because the assembler in the version of cctools currently used
-unconditionally emits a deprecation message to stdout,
-with no way to disable it.
-
-Furthermore, GCC 3.4 was the minimum version needed to build GNAT
-as far back as GCC 4.4 (see the GCC git repo, tags/releases/gcc-4.4.0,
-gcc/doc/install.texi, lines 2052-2053 [1]);
-GCC 3.4 is newer than any of the broken GCC versions
-that the configure script works around
-(see the part of the comment in the configure script
-before the context in the patch below),
-and GCC 4.4 is older than any GCC that Nix currently packages (GCC 4.8).
-
-We therefore choose to not check for error messages,
-and just check for an error code.
-There's no harm in still checking for an object file being created, though.
-
-[1]: https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/doc/install.texi;h=6bdfbece981f7fb6c26da672d45e5d3ba7879c69;hb=b7fc996728085c0591ea7c5d0e1c84a8f6a29bd8#l2052
---- a/configure        2022-08-19 18:09:52.000000000 +1000
-+++ b/configure        2022-12-26 17:30:49.000000000 +1100
-@@ -5622,8 +5622,7 @@
- # Other compilers, like HP Tru64 UNIX cc, exit successfully when
- # given a .adb file, but produce no object file.  So we must check
- # if an object file was really produced to guard against this.
--errors=`(${CC} -c conftest.adb) 2>&1 || echo failure`
--if test x"$errors" = x && test -f conftest.$ac_objext; then
-+if ${CC} -c conftest.adb && test -f conftest.$ac_objext; then
-   acx_cv_cc_gcc_supports_ada=yes
- fi
- rm -f conftest.*
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index cc0b5b47e9b4..5594299e447c 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -132,14 +132,6 @@ optionals noSysDirs (
   atLeast15 && stdenv.hostPlatform.isDarwin
 ) ../patches/15/libgcc-darwin-fix-reexport.patch
 
-# Fix detection of bootstrap compiler Ada support (cctools as) on Nix Darwin
-++ optional (stdenv.hostPlatform.isDarwin && langAda) ./ada-cctools-as-detection-configure.patch
-
-# Remove CoreServices on Darwin, as it is only needed for macOS SDK 14+
-++ optional (
-  atLeast14 && stdenv.hostPlatform.isDarwin && langAda
-) ../patches/14/gcc-darwin-remove-coreservices.patch
-
 # Here we apply patches by Iains (https://github.com/iains)
 # GitHub's "compare" API produces unstable diffs, so we resort to reusing
 # diffs from the Homebrew repo.
