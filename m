From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] gcc: 15.2.0 -> 15.3.0
Date: Sat, 29 Aug 2026 00:48:25 +0000
Message-ID: <557566.patch.6b126734564f@nixpkgs.nixlore.dev>
In-Reply-To: <557566@nixpkgs.nixlore.dev>
References: <557566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557566/commits/6b126734564f747fa11d7bded3bb56f824f8cd21
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/bugzilla/buglist.cgi?bug_status=RESOLVED&resolution=FIXED&target_milestone=15.3
(cherry picked from commit 1f0b98a288c57924e7b523f4dfa475b8d22c7e5f)
---
 .../gcc/patches/15/aarch64-sve-rtx.patch      | 87 -------------------
 .../patches/15/libgcc-darwin-detection.patch  | 12 +++
 .../compilers/gcc/patches/default.nix         | 11 +--
 pkgs/development/compilers/gcc/versions.nix   |  4 +-
 4 files changed, 18 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/15/aarch64-sve-rtx.patch
 create mode 100644 pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch

diff --git a/pkgs/development/compilers/gcc/patches/15/aarch64-sve-rtx.patch b/pkgs/development/compilers/gcc/patches/15/aarch64-sve-rtx.patch
deleted file mode 100644
index 257c76d735da..000000000000
--- a/pkgs/development/compilers/gcc/patches/15/aarch64-sve-rtx.patch
+++ /dev/null
@@ -1,87 +0,0 @@
-Without the change `libhwy-1.3.0` ICEs when built for aarch64-linux as:
-https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3764400891
-
-Upstream report: http://gcc.gnu.org/PR120718
-Upstream fix: https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=d755aa03db0ad5b71ee7f39b09c92870789f2f00
-Fetched as:
-$ curl -L 'https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff_plain;h=d755aa03db0ad5b71ee7f39b09c92870789f2f00' > aarch64-sve-rtx.patch
-
-From: Richard Sandiford <richard.sandiford@arm.com>
-Date: Thu, 14 Aug 2025 16:56:50 +0000 (+0100)
-Subject: Remove MODE_COMPOSITE_P test from simplify_gen_subreg [PR120718]
-X-Git-Url: https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff_plain;h=d755aa03db0ad5b71ee7f39b09c92870789f2f00
-
-Remove MODE_COMPOSITE_P test from simplify_gen_subreg [PR120718]
-
-simplify_gen_subreg rejected subregs of literal constants if
-MODE_COMPOSITE_P.  This was added by the fix for PR96648 in
-g:c0f772894b6b3cd8ed5c5dd09d0c7917f51cf70f.  Jakub said:
-
-  As for the simplify_gen_subreg change, I think it would be desirable
-  to just avoid creating SUBREGs of constants on all targets and for all
-  constants, if simplify_immed_subreg simplified, fine, otherwise punt,
-  but as we are late in GCC11 development, the patch instead guards this
-  behavior on MODE_COMPOSITE_P (outermode) - i.e. only conversions to
-  powerpc{,64,64le} double double long double - and only for the cases where
-  simplify_immed_subreg was called.
-
-I'm not sure about relaxing the codes further, since subregs might
-be wanted for CONST, SYMBOL_REF and LABEL_REF.  But removing the
-MODE_COMPOSITE_P is needed to fix PR120718, where we get an ICE
-from generating a subreg of a V2SI const_vector.
-
-Unlike the trunk version, this backport does not remove the
-VOIDmode test; see PR121501.
-
-gcc/
-	PR rtl-optimization/120718
-	* simplify-rtx.cc (simplify_context::simplify_gen_subreg):
-	Remove MODE_COMPOSITE_P condition.
-
-gcc/testsuite/
-	PR rtl-optimization/120718
-	* gcc.target/aarch64/sve/acle/general/pr120718.c: New test.
----
-
-diff --git a/gcc/simplify-rtx.cc b/gcc/simplify-rtx.cc
-index 88d31a71c05a..8d4cbf1371a3 100644
---- a/gcc/simplify-rtx.cc
-+++ b/gcc/simplify-rtx.cc
-@@ -8317,14 +8317,11 @@ simplify_context::simplify_gen_subreg (machine_mode outermode, rtx op,
- 
-   if (GET_CODE (op) == SUBREG
-       || GET_CODE (op) == CONCAT
--      || GET_MODE (op) == VOIDmode)
--    return NULL_RTX;
--
--  if (MODE_COMPOSITE_P (outermode)
--      && (CONST_SCALAR_INT_P (op)
--	  || CONST_DOUBLE_AS_FLOAT_P (op)
--	  || CONST_FIXED_P (op)
--	  || GET_CODE (op) == CONST_VECTOR))
-+      || GET_MODE (op) == VOIDmode
-+      || CONST_SCALAR_INT_P (op)
-+      || CONST_DOUBLE_AS_FLOAT_P (op)
-+      || CONST_FIXED_P (op)
-+      || GET_CODE (op) == CONST_VECTOR)
-     return NULL_RTX;
- 
-   if (validate_subreg (outermode, innermode, op, byte))
-diff --git a/gcc/testsuite/gcc.target/aarch64/sve/acle/general/pr120718.c b/gcc/testsuite/gcc.target/aarch64/sve/acle/general/pr120718.c
-new file mode 100644
-index 000000000000..9ca0938e36bf
---- /dev/null
-+++ b/gcc/testsuite/gcc.target/aarch64/sve/acle/general/pr120718.c
-@@ -0,0 +1,12 @@
-+/* { dg-options "-O2" } */
-+
-+#include <arm_sve.h>
-+typedef int __attribute__((vector_size(8))) v2si;
-+typedef struct { int x; int y; } A;
-+void bar(A a);
-+void foo()
-+{
-+    A a;
-+    *(v2si *)&a = (v2si){0, (int)svcntd_pat(SV_ALL)};
-+    bar(a);
-+}
diff --git a/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch b/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch
new file mode 100644
index 000000000000..20965f54be2b
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/15/libgcc-darwin-detection.patch
@@ -0,0 +1,12 @@
+--- a/libgcc/config.host
++++ b/libgcc/config.host
+@@ -236,7 +236,7 @@
+   esac
+   tmake_file="$tmake_file t-slibgcc-darwin"
+   case ${host} in
+-    *-*-darwin2*)
+-      tmake_file="t-darwin-min-11 $tmake_file"
++    *-*-darwin2* | *-*-darwin)
++      tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
+       ;;
+     *-*-darwin1[89]*)
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index bdc563d5f748..5dbb716713c2 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -105,9 +105,6 @@ optionals noSysDirs (
 # c++tools: Don't check --enable-default-pie.
 # --enable-default-pie breaks bootstrap gcc otherwise, because libiberty.a is not found
 ++ optional (is14 || is15) ./c++tools-dont-check-enable-default-pie.patch
-# http://gcc.gnu.org/PR120718 backport (will be inclkuded in 15.3.0) to
-# fix `highway-1.3.0` ICE on aarch64-linux.
-++ optional is15 ./15/aarch64-sve-rtx.patch
 
 ## 2. Patches relevant on specific platforms ####################################
 
@@ -133,14 +130,14 @@ optionals noSysDirs (
     "15" = [
       # Fix libgcc_s.1.dylib build on Darwin 11+ by not reexporting unwind symbols that don't exist
       ./15/libgcc-darwin-fix-reexport.patch
-      # Patches from https://github.com/iains/gcc-15-branch/compare/releases/gcc-15..gcc-15.1-darwin-rc1
+      # Patches from https://github.com/iains/gcc-15-branch
       (fetchpatch {
         name = "gcc-15-darwin-aarch64-support.patch";
-        url = "https://raw.githubusercontent.com/Homebrew/formula-patches/a25079204c1cb3d78ba9dd7dd22b8aecce7ce264/gcc/gcc-15.1.0.diff";
-        sha256 = "sha256-MJxSGv6LEP1sIM8cDqbmfUV7byV0bYgADeIBY/Teyu8=";
+        url = "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-15.3.0.diff";
+        hash = "sha256-PeAloBdUu+zRJlv86Z4x/FI8I7LiR5CJ3JlAJKs1iKU=";
       })
       # Fixes detection of Darwin deployment target.
-      ./14/libgcc-darwin-detection.patch
+      ./15/libgcc-darwin-detection.patch
     ];
     "14" = [
       # Patches from https://github.com/iains/gcc-14-branch
diff --git a/pkgs/development/compilers/gcc/versions.nix b/pkgs/development/compilers/gcc/versions.nix
index 571894ccc042..362e24dd2029 100644
--- a/pkgs/development/compilers/gcc/versions.nix
+++ b/pkgs/development/compilers/gcc/versions.nix
@@ -1,7 +1,7 @@
 let
   majorMinorToVersionMap = {
     "16" = "16.2.0";
-    "15" = "15.2.0";
+    "15" = "15.3.0";
     "14" = "14.4.0";
     "13" = "13.4.0";
   };
@@ -15,7 +15,7 @@ let
       # 3 digits: releases (14.2.0)
       # 4 digits: snapshots (14.2.1.20250322)
       "16.2.0" = "sha256-5nOOKVl/czJwcxqpBgDzf/3ARQed/CfsfoGSzIEIXD4=";
-      "15.2.0" = "sha256-Q4/ZloJrDIJIWinaA6ctcdbjVBqD7HAt9Ccfb+Al0k4=";
+      "15.3.0" = "sha256-+lnBvu+JlfJ8TXHB3yJ1hxiTFdPm+v8btDBuYbDFMOs=";
       "14.4.0" = "sha256-dStvVnvqyDFZx3p2gLExa914Rzi/+anQcBEsCdqQ9tk=";
       "13.4.0" = "sha256-nEzm27BAVo/cVFWIrAPFy8lajb8MeqSQFwhDr7WcqPU=";
     }
