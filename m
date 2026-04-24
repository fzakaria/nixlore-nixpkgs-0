From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lp_solve: 5.5.2.11 -> 5.5.2.14
Date: Fri, 24 Apr 2026 14:08:35 +0000
Message-ID: <513093.patch.8cd66cf9c889@nixpkgs.nixlore.dev>
In-Reply-To: <513093@nixpkgs.nixlore.dev>
References: <513093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513093/commits/8cd66cf9c88927f6c1bac10f1311cd7a20d99003
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lp_solve/0001-fix-cross-compilation.patch  | 16 ----------------
 pkgs/by-name/lp/lp_solve/package.nix           | 18 ++++++++++--------
 2 files changed, 10 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/lp/lp_solve/0001-fix-cross-compilation.patch b/pkgs/by-name/lp/lp_solve/0001-fix-cross-compilation.patch
index 5dd5ef2bc9c0..10c5eac626b3 100644
--- a/pkgs/by-name/lp/lp_solve/0001-fix-cross-compilation.patch
+++ b/pkgs/by-name/lp/lp_solve/0001-fix-cross-compilation.patch
@@ -2,14 +2,6 @@ diff --git a/lp_solve/ccc b/lp_solve/ccc
 index bd5a938..7fe0427 100644
 --- a/lp_solve/ccc
 +++ b/lp_solve/ccc
-@@ -1,6 +1,6 @@
- :
- src='../lp_MDO.c ../shared/commonlib.c ../colamd/colamd.c ../shared/mmio.c ../shared/myblas.c ../ini.c ../fortify.c ../lp_rlp.c ../lp_crash.c ../bfp/bfp_LUSOL/lp_LUSOL.c ../bfp/bfp_LUSOL/LUSOL/lusol.c ../lp_Hash.c ../lp_lib.c ../lp_wlp.c ../lp_matrix.c ../lp_mipbb.c ../lp_MPS.c ../lp_params.c ../lp_presolve.c ../lp_price.c ../lp_pricePSE.c ../lp_report.c ../lp_scale.c ../lp_simplex.c lp_solve.c ../lp_SOS.c ../lp_utils.c ../yacc_read.c'
--c=cc
-+c=$CC
- 
- MYTMP=`mktemp -d "${TMPDIR:-/tmp}"/lp_solve_XXXXXX`
- 
 @@ -10,7 +10,7 @@ echo '#include <stdlib.h>'>>"$MYTMP"/platform.c
  echo '#include <stdio.h>'>>"$MYTMP"/platform.c
  echo 'main(){printf("ux%d", (int) (sizeof(void *)*8));}'>>"$MYTMP"/platform.c
@@ -23,14 +15,6 @@ diff --git a/lpsolve55/ccc b/lpsolve55/ccc
 index 999f5f6..ff69b17 100644
 --- a/lpsolve55/ccc
 +++ b/lpsolve55/ccc
-@@ -1,6 +1,6 @@
- :
- src='../lp_MDO.c ../shared/commonlib.c ../shared/mmio.c ../shared/myblas.c ../ini.c ../fortify.c ../colamd/colamd.c ../lp_rlp.c ../lp_crash.c ../bfp/bfp_LUSOL/lp_LUSOL.c ../bfp/bfp_LUSOL/LUSOL/lusol.c ../lp_Hash.c ../lp_lib.c ../lp_wlp.c ../lp_matrix.c ../lp_mipbb.c ../lp_MPS.c ../lp_params.c ../lp_presolve.c ../lp_price.c ../lp_pricePSE.c ../lp_report.c ../lp_scale.c ../lp_simplex.c ../lp_SOS.c ../lp_utils.c ../yacc_read.c'
--c=cc
-+c=$CC
- 
- MYTMP=`mktemp -d "${TMPDIR:-/tmp}"/lp_solve_XXXXXX`
- 
 @@ -10,7 +10,7 @@ echo '#include <stdlib.h>'>>"$MYTMP"/platform.c
  echo '#include <stdio.h>'>>"$MYTMP"/platform.c
  echo 'main(){printf("ux%d", (int) (sizeof(void *)*8));}'>>"$MYTMP"/platform.c
diff --git a/pkgs/by-name/lp/lp_solve/package.nix b/pkgs/by-name/lp/lp_solve/package.nix
index cadd82feb7f0..4274eb570642 100644
--- a/pkgs/by-name/lp/lp_solve/package.nix
+++ b/pkgs/by-name/lp/lp_solve/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   cctools,
   fixDarwinDylibNames,
   darwin,
@@ -12,11 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lp_solve";
-  version = "5.5.2.11";
+  version = "5.5.2.14";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/project/lpsolve/lpsolve/${finalAttrs.version}/lp_solve_${finalAttrs.version}_source.tar.gz";
-    hash = "sha256-bUq/9cxqqpM66ObBeiJt8PwLZxxDj2lxXUHQn+gfkC8=";
+  src = fetchFromGitHub {
+    owner = "lp-solve";
+    repo = "lp_solve";
+    tag = finalAttrs.version;
+    hash = "sha256-mCYstt0vEGZk7rjcXmxqZjYTviF8xfg1mvA4jqKCYgE=";
   };
 
   nativeBuildInputs =
@@ -76,9 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Mixed Integer Linear Programming (MILP) solver";
     mainProgram = "lp_solve";
-    homepage = "https://lpsolve.sourceforge.net";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    homepage = "https://github.com/lp-solve/lp_solve";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ tbutter ];
     platforms = lib.platforms.unix;
   };
 })
