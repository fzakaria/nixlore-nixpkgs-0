From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minimal-bootstrap.gawk{,-static}: 5.4.1 -> 5.4.2
Date: Mon, 16 Nov 2026 14:21:36 +0000
Message-ID: <589046.patch.cded1cdd3897@nixpkgs.nixlore.dev>
In-Reply-To: <589046@nixpkgs.nixlore.dev>
References: <589046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589046/commits/cded1cdd38974330603324a13ee0d6d61030c835
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.gnu.org/archive/html/bug-gawk/2026-11/msg00019.html
---
 .../linux/minimal-bootstrap/gawk/default.nix  | 11 +--
 .../gawk/node-struct-without-gmp-mpfr.patch   | 79 -------------------
 .../linux/minimal-bootstrap/gawk/static.nix   | 11 +--
 3 files changed, 4 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gawk/node-struct-without-gmp-mpfr.patch

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix
index 91158c05a727..a55d44aa87a3 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gawk/default.nix
@@ -17,15 +17,12 @@ let
   inherit (import ./common.nix { inherit lib; }) meta;
   pname = "gawk";
 
-  version = "5.4.1";
+  version = "5.4.2";
 
   src = fetchurl {
     url = "mirror://gnu/gawk/gawk-${version}.tar.gz";
-    hash = "sha256-izsOqDkwMRo/MJBdPOiY0yxhA8L+INapC0A0EXGxdN4=";
+    hash = "sha256-ecRvXeFEAWY8Y8jfT8RcO9p29jKdc7ITUjp8cfMvckM=";
   };
-  patches = [
-    ./node-struct-without-gmp-mpfr.patch
-  ];
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -33,7 +30,6 @@ bash.runCommand "${pname}-${version}"
 
     nativeBuildInputs = [
       tinycc.compiler
-      gnupatch
       gnumake
       gnused
       gnugrep
@@ -54,9 +50,6 @@ bash.runCommand "${pname}-${version}"
     tar xzf ${src}
     cd gawk-${version}
 
-    # Patch
-    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
-
     # Configure
     export CC="tcc -B ${tinycc.libs}/lib"
     export AR="tcc -ar"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gawk/node-struct-without-gmp-mpfr.patch b/pkgs/os-specific/linux/minimal-bootstrap/gawk/node-struct-without-gmp-mpfr.patch
deleted file mode 100644
index 01f660c191e8..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/gawk/node-struct-without-gmp-mpfr.patch
+++ /dev/null
@@ -1,79 +0,0 @@
-From bf85f8a3175af703597082d4c7e0abc2066a44d3 Mon Sep 17 00:00:00 2001
-From: "Arnold D. Robbins" <arnold@skeeve.com>
-Date: Tue, 14 Jul 2026 10:14:50 +0300
-Subject: [PATCH] Workaround fix for systems without MPFR and GMP.
-
----
- ChangeLog |  8 ++++++++
- awk.h     | 23 ++++++++++++++---------
- 2 files changed, 22 insertions(+), 9 deletions(-)
-
-diff --git a/ChangeLog b/ChangeLog
-index 6a955eed..42bd2c48 100644
---- a/ChangeLog
-+++ b/ChangeLog
-@@ -3,6 +3,14 @@
- 	* builtin.c (do_dump_node): Add the size of each object to
- 	the printout.
- 
-+	Unrelated: Make things works when built on systems without
-+	the GMP and MPFR libraries.  Thanks to Thomas Trepl <ttrepl@yahoo.de>
-+	and Bruce Dubbs <bdubbs@linuxfromscratch.org> for the reports.
-+
-+	* awk.h (struct exp_node): Add alignment padding when we don't
-+	have MPFR. This is a hack, pending a total refactoring of
-+	the NODE structure.
-+
- 2026-07-08         Arnold D. Robbins     <arnold@skeeve.com>
- 
- 	* 5.4.1: Release tar ball made.
-diff --git a/awk.h b/awk.h
-index dbad0d81..f4a84300 100644
---- a/awk.h
-+++ b/awk.h
-@@ -406,17 +406,24 @@ typedef struct exp_node {
- 		} nodep;
- 
- 		struct {
--#ifdef HAVE_MPFR
- 			union {
- 				AWKNUM fltnum;
-+#ifdef HAVE_MPFR
- 				mpfr_t mpnum;
- 				mpz_t mpi;
--			} nm;
--			int rndmode;
- #else
--			AWKNUM fltnum;
--			int for_alignment_only;	// especially on 32-bit
--#endif
-+				// 7/2026:
-+				// This is a workaround for systems that build
-+				// gawk without MPFR and GMP.  The NODE struct
-+				// desperately needs to be refactored.
-+#if SIZEOF_VOID_P == 4
-+				char alignment[28];
-+#else	// SIZEOF_VOID_P != 4
-+				char alignment[48];
-+#endif	// SIZEOF_VOID_P != 4
-+#endif	// HAVE_MPFR
-+			} nm;
-+			int rndmode;	// only used for MPFR.
- 			char *sp;
- 			size_t slen;
- 			int idx;
-@@ -561,10 +568,8 @@ typedef struct exp_node {
- #ifdef HAVE_MPFR
- #define mpg_numbr	sub.val.nm.mpnum
- #define mpg_i		sub.val.nm.mpi
--#define numbr		sub.val.nm.fltnum
--#else
--#define numbr		sub.val.fltnum
- #endif
-+#define numbr		sub.val.nm.fltnum
- #define typed_re	sub.val.typre
- 
- /*
--- 
-2.54.0
-
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix
index 861d4a7f36b7..27e7932e5381 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix
@@ -19,15 +19,12 @@
 let
   inherit (import ./common.nix { inherit lib; }) meta;
   pname = "gawk-static";
-  version = "5.4.1";
+  version = "5.4.2";
 
   src = fetchurl {
     url = "mirror://gnu/gawk/gawk-${version}.tar.gz";
-    hash = "sha256-izsOqDkwMRo/MJBdPOiY0yxhA8L+INapC0A0EXGxdN4=";
+    hash = "sha256-ecRvXeFEAWY8Y8jfT8RcO9p29jKdc7ITUjp8cfMvckM=";
   };
-  patches = [
-    ./node-struct-without-gmp-mpfr.patch
-  ];
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -36,7 +33,6 @@ bash.runCommand "${pname}-${version}"
     nativeBuildInputs = [
       gcc
       binutils
-      gnupatch
       gnumake
       gnused
       gnugrep
@@ -60,9 +56,6 @@ bash.runCommand "${pname}-${version}"
     tar xf ${src}
     cd gawk-${version}
 
-    # Patch
-    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
-
     # Configure
     bash ./configure \
       --prefix=$out \
