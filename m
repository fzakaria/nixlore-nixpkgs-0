From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gawk: 5.4.1 -> 5.4.2
Date: Mon, 16 Nov 2026 14:21:37 +0000
Message-ID: <589046.patch.9b8cac3489f0@nixpkgs.nixlore.dev>
In-Reply-To: <589046@nixpkgs.nixlore.dev>
References: <589046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589046/commits/9b8cac3489f07cd124695de2d7dc5874965c7b49
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.gnu.org/archive/html/bug-gawk/2026-11/msg00019.html
---
 pkgs/tools/text/gawk/default.nix              | 14 +---
 .../gawk/node-struct-without-gmp-mpfr.patch   | 79 -------------------
 2 files changed, 2 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/tools/text/gawk/node-struct-without-gmp-mpfr.patch

diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index 955c6b8d892f..09afabff4b82 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -25,23 +25,13 @@ assert (doCheck && stdenv.hostPlatform.isLinux) -> glibcLocales != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gawk" + lib.optionalString interactive "-interactive";
-  version = "5.4.1";
+  version = "5.4.2";
 
   src = fetchurl {
     url = "mirror://gnu/gawk/gawk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-B/b3NCt/6+QxP8LCVCrZPWT+IK2HFyABCfEFqCb1/Tc=";
+    hash = "sha256-uV5JCVM7X5iMa15VObOz3fdufX3wLKLltbfW9i23jmo=";
   };
 
-  patches = [
-    # When building gawk without gmp and mpfr, gawk 5.4.1 causes build failures
-    # in downstream packages such as GCC and libpng.
-    # Discussion on bug-gawk:
-    # https://lists.gnu.org/archive/html/bug-gawk/2026-07/msg00013.html
-    # Vendored since we can't use fetchpatch:
-    # https://gitweb.git.savannah.gnu.org/gitweb/?p=gawk.git;a=commit;h=bf85f8a3175af703597082d4c7e0abc2066a44d3
-    ./node-struct-without-gmp-mpfr.patch
-  ];
-
   # When we do build separate interactive version, it makes sense to always include man.
   outputs = [
     "out"
diff --git a/pkgs/tools/text/gawk/node-struct-without-gmp-mpfr.patch b/pkgs/tools/text/gawk/node-struct-without-gmp-mpfr.patch
deleted file mode 100644
index 01f660c191e8..000000000000
--- a/pkgs/tools/text/gawk/node-struct-without-gmp-mpfr.patch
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
