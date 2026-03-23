From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lp_solve: migrate to by-name
Date: Mon, 23 Mar 2026 15:33:09 +0000
Message-ID: <502682.patch.5492d23dcce9@nixpkgs.nixlore.dev>
In-Reply-To: <502682@nixpkgs.nixlore.dev>
References: <502682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502682/commits/5492d23dcce90112af6b9265122fff8d59865870
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lp_solve/0001-fix-cross-compilation.patch | 53 ------------
 .../science/math/lp_solve/default.nix         | 84 -------------------
 .../lp_solve/0001-fix-cross-compilation.patch | 53 ++++++++++++
 pkgs/by-name/lp/lp_solve/package.nix          | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 137 insertions(+), 141 deletions(-)
 delete mode 100644 pkgs/applications/science/math/lp_solve/0001-fix-cross-compilation.patch
 delete mode 100644 pkgs/applications/science/math/lp_solve/default.nix
 create mode 100644 pkgs/by-name/lp/lp_solve/0001-fix-cross-compilation.patch
 create mode 100644 pkgs/by-name/lp/lp_solve/package.nix

diff --git a/pkgs/applications/science/math/lp_solve/0001-fix-cross-compilation.patch b/pkgs/applications/science/math/lp_solve/0001-fix-cross-compilation.patch
deleted file mode 100644
index 5dd5ef2bc9c0..000000000000
--- a/pkgs/applications/science/math/lp_solve/0001-fix-cross-compilation.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-diff --git a/lp_solve/ccc b/lp_solve/ccc
-index bd5a938..7fe0427 100644
---- a/lp_solve/ccc
-+++ b/lp_solve/ccc
-@@ -1,6 +1,6 @@
- :
- src='../lp_MDO.c ../shared/commonlib.c ../colamd/colamd.c ../shared/mmio.c ../shared/myblas.c ../ini.c ../fortify.c ../lp_rlp.c ../lp_crash.c ../bfp/bfp_LUSOL/lp_LUSOL.c ../bfp/bfp_LUSOL/LUSOL/lusol.c ../lp_Hash.c ../lp_lib.c ../lp_wlp.c ../lp_matrix.c ../lp_mipbb.c ../lp_MPS.c ../lp_params.c ../lp_presolve.c ../lp_price.c ../lp_pricePSE.c ../lp_report.c ../lp_scale.c ../lp_simplex.c lp_solve.c ../lp_SOS.c ../lp_utils.c ../yacc_read.c'
--c=cc
-+c=$CC
- 
- MYTMP=`mktemp -d "${TMPDIR:-/tmp}"/lp_solve_XXXXXX`
- 
-@@ -10,7 +10,7 @@ echo '#include <stdlib.h>'>>"$MYTMP"/platform.c
- echo '#include <stdio.h>'>>"$MYTMP"/platform.c
- echo 'main(){printf("ux%d", (int) (sizeof(void *)*8));}'>>"$MYTMP"/platform.c
- $c "$MYTMP"/platform.c -o "$MYTMP"/platform
--PLATFORM=`"$MYTMP"/platform`
-+PLATFORM=`@emulator@ "$MYTMP"/platform`
- rm "$MYTMP"/platform "$MYTMP"/platform.c >/dev/null 2>&1
- 
- mkdir bin bin/$PLATFORM >/dev/null 2>&1
-diff --git a/lpsolve55/ccc b/lpsolve55/ccc
-index 999f5f6..ff69b17 100644
---- a/lpsolve55/ccc
-+++ b/lpsolve55/ccc
-@@ -1,6 +1,6 @@
- :
- src='../lp_MDO.c ../shared/commonlib.c ../shared/mmio.c ../shared/myblas.c ../ini.c ../fortify.c ../colamd/colamd.c ../lp_rlp.c ../lp_crash.c ../bfp/bfp_LUSOL/lp_LUSOL.c ../bfp/bfp_LUSOL/LUSOL/lusol.c ../lp_Hash.c ../lp_lib.c ../lp_wlp.c ../lp_matrix.c ../lp_mipbb.c ../lp_MPS.c ../lp_params.c ../lp_presolve.c ../lp_price.c ../lp_pricePSE.c ../lp_report.c ../lp_scale.c ../lp_simplex.c ../lp_SOS.c ../lp_utils.c ../yacc_read.c'
--c=cc
-+c=$CC
- 
- MYTMP=`mktemp -d "${TMPDIR:-/tmp}"/lp_solve_XXXXXX`
- 
-@@ -10,7 +10,7 @@ echo '#include <stdlib.h>'>>"$MYTMP"/platform.c
- echo '#include <stdio.h>'>>"$MYTMP"/platform.c
- echo 'main(){printf("ux%d", (int) (sizeof(void *)*8));}'>>"$MYTMP"/platform.c
- $c "$MYTMP"/platform.c -o "$MYTMP"/platform
--PLATFORM=`"$MYTMP"/platform`
-+PLATFORM=`@emulator@ "$MYTMP"/platform`
- rm "$MYTMP"/platform "$MYTMP"/platform.c >/dev/null 2>&1
- 
- mkdir bin bin/$PLATFORM >/dev/null 2>&1
-@@ -42,8 +42,8 @@ fi
- opts='-O3'
- 
- $c -s -c -I.. -I../shared -I../bfp -I../bfp/bfp_LUSOL -I../bfp/bfp_LUSOL/LUSOL -I../colamd $opts $def $NOISNAN -DYY_NEVER_INTERACTIVE -DPARSER_LP -DINVERSE_ACTIVE=INVERSE_LUSOL -DRoleIsExternalInvEngine $src
--ar rv bin/$PLATFORM/liblpsolve55.a `echo $src|sed s/[.]c/.o/g|sed 's/[^ ]*\///g'`
--ranlib bin/$PLATFORM/liblpsolve55.a
-+$AR rv bin/$PLATFORM/liblpsolve55.a `echo $src|sed s/[.]c/.o/g|sed 's/[^ ]*\///g'`
-+$RANLIB bin/$PLATFORM/liblpsolve55.a
- 
- if [ "$so" != "" ]
- then
diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
deleted file mode 100644
index 35bd657e7ad3..000000000000
--- a/pkgs/applications/science/math/lp_solve/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cctools,
-  fixDarwinDylibNames,
-  autoSignDarwinBinariesHook,
-  replaceVars,
-  buildPackages,
-  binutils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lp_solve";
-  version = "5.5.2.11";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_source.tar.gz";
-    sha256 = "sha256-bUq/9cxqqpM66ObBeiJt8PwLZxxDj2lxXUHQn+gfkC8=";
-  };
-
-  nativeBuildInputs =
-    lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      binutils
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      cctools
-      fixDarwinDylibNames
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      autoSignDarwinBinariesHook
-    ];
-
-  env = {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int";
-  }
-  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) {
-    NIX_LDFLAGS = "-headerpad_max_install_names";
-  };
-
-  dontConfigure = true;
-
-  patches = [
-    (replaceVars ./0001-fix-cross-compilation.patch {
-      emulator = "${stdenv.hostPlatform.emulator buildPackages}";
-    })
-  ];
-
-  buildPhase =
-    let
-      ccc = if stdenv.hostPlatform.isDarwin then "ccc.osx" else "ccc";
-    in
-    ''
-      runHook preBuild
-
-      (cd lpsolve55 && bash -x -e ${ccc})
-      (cd lp_solve  && bash -x -e ${ccc})
-
-      runHook postBuild
-    '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -d -m755 $out/bin $out/lib $out/include/lpsolve
-    install -m755 lp_solve/bin/*/lp_solve -t $out/bin
-    install -m644 lpsolve55/bin/*/liblpsolve* -t $out/lib
-    install -m644 lp_*.h -t $out/include/lpsolve
-
-    rm $out/lib/liblpsolve*.a
-    rm $out/include/lpsolve/lp_solveDLL.h  # A Windows header
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Mixed Integer Linear Programming (MILP) solver";
-    mainProgram = "lp_solve";
-    homepage = "https://lpsolve.sourceforge.net";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/lp/lp_solve/0001-fix-cross-compilation.patch b/pkgs/by-name/lp/lp_solve/0001-fix-cross-compilation.patch
new file mode 100644
index 000000000000..5dd5ef2bc9c0
--- /dev/null
+++ b/pkgs/by-name/lp/lp_solve/0001-fix-cross-compilation.patch
@@ -0,0 +1,53 @@
+diff --git a/lp_solve/ccc b/lp_solve/ccc
+index bd5a938..7fe0427 100644
+--- a/lp_solve/ccc
++++ b/lp_solve/ccc
+@@ -1,6 +1,6 @@
+ :
+ src='../lp_MDO.c ../shared/commonlib.c ../colamd/colamd.c ../shared/mmio.c ../shared/myblas.c ../ini.c ../fortify.c ../lp_rlp.c ../lp_crash.c ../bfp/bfp_LUSOL/lp_LUSOL.c ../bfp/bfp_LUSOL/LUSOL/lusol.c ../lp_Hash.c ../lp_lib.c ../lp_wlp.c ../lp_matrix.c ../lp_mipbb.c ../lp_MPS.c ../lp_params.c ../lp_presolve.c ../lp_price.c ../lp_pricePSE.c ../lp_report.c ../lp_scale.c ../lp_simplex.c lp_solve.c ../lp_SOS.c ../lp_utils.c ../yacc_read.c'
+-c=cc
++c=$CC
+ 
+ MYTMP=`mktemp -d "${TMPDIR:-/tmp}"/lp_solve_XXXXXX`
+ 
+@@ -10,7 +10,7 @@ echo '#include <stdlib.h>'>>"$MYTMP"/platform.c
+ echo '#include <stdio.h>'>>"$MYTMP"/platform.c
+ echo 'main(){printf("ux%d", (int) (sizeof(void *)*8));}'>>"$MYTMP"/platform.c
+ $c "$MYTMP"/platform.c -o "$MYTMP"/platform
+-PLATFORM=`"$MYTMP"/platform`
++PLATFORM=`@emulator@ "$MYTMP"/platform`
+ rm "$MYTMP"/platform "$MYTMP"/platform.c >/dev/null 2>&1
+ 
+ mkdir bin bin/$PLATFORM >/dev/null 2>&1
+diff --git a/lpsolve55/ccc b/lpsolve55/ccc
+index 999f5f6..ff69b17 100644
+--- a/lpsolve55/ccc
++++ b/lpsolve55/ccc
+@@ -1,6 +1,6 @@
+ :
+ src='../lp_MDO.c ../shared/commonlib.c ../shared/mmio.c ../shared/myblas.c ../ini.c ../fortify.c ../colamd/colamd.c ../lp_rlp.c ../lp_crash.c ../bfp/bfp_LUSOL/lp_LUSOL.c ../bfp/bfp_LUSOL/LUSOL/lusol.c ../lp_Hash.c ../lp_lib.c ../lp_wlp.c ../lp_matrix.c ../lp_mipbb.c ../lp_MPS.c ../lp_params.c ../lp_presolve.c ../lp_price.c ../lp_pricePSE.c ../lp_report.c ../lp_scale.c ../lp_simplex.c ../lp_SOS.c ../lp_utils.c ../yacc_read.c'
+-c=cc
++c=$CC
+ 
+ MYTMP=`mktemp -d "${TMPDIR:-/tmp}"/lp_solve_XXXXXX`
+ 
+@@ -10,7 +10,7 @@ echo '#include <stdlib.h>'>>"$MYTMP"/platform.c
+ echo '#include <stdio.h>'>>"$MYTMP"/platform.c
+ echo 'main(){printf("ux%d", (int) (sizeof(void *)*8));}'>>"$MYTMP"/platform.c
+ $c "$MYTMP"/platform.c -o "$MYTMP"/platform
+-PLATFORM=`"$MYTMP"/platform`
++PLATFORM=`@emulator@ "$MYTMP"/platform`
+ rm "$MYTMP"/platform "$MYTMP"/platform.c >/dev/null 2>&1
+ 
+ mkdir bin bin/$PLATFORM >/dev/null 2>&1
+@@ -42,8 +42,8 @@ fi
+ opts='-O3'
+ 
+ $c -s -c -I.. -I../shared -I../bfp -I../bfp/bfp_LUSOL -I../bfp/bfp_LUSOL/LUSOL -I../colamd $opts $def $NOISNAN -DYY_NEVER_INTERACTIVE -DPARSER_LP -DINVERSE_ACTIVE=INVERSE_LUSOL -DRoleIsExternalInvEngine $src
+-ar rv bin/$PLATFORM/liblpsolve55.a `echo $src|sed s/[.]c/.o/g|sed 's/[^ ]*\///g'`
+-ranlib bin/$PLATFORM/liblpsolve55.a
++$AR rv bin/$PLATFORM/liblpsolve55.a `echo $src|sed s/[.]c/.o/g|sed 's/[^ ]*\///g'`
++$RANLIB bin/$PLATFORM/liblpsolve55.a
+ 
+ if [ "$so" != "" ]
+ then
diff --git a/pkgs/by-name/lp/lp_solve/package.nix b/pkgs/by-name/lp/lp_solve/package.nix
new file mode 100644
index 000000000000..195c3ac3bcd8
--- /dev/null
+++ b/pkgs/by-name/lp/lp_solve/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cctools,
+  fixDarwinDylibNames,
+  darwin,
+  replaceVars,
+  buildPackages,
+  binutils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lp_solve";
+  version = "5.5.2.11";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_source.tar.gz";
+    sha256 = "sha256-bUq/9cxqqpM66ObBeiJt8PwLZxxDj2lxXUHQn+gfkC8=";
+  };
+
+  nativeBuildInputs =
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      binutils
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools
+      fixDarwinDylibNames
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      darwin.autoSignDarwinBinariesHook
+    ];
+
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int";
+  }
+  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) {
+    NIX_LDFLAGS = "-headerpad_max_install_names";
+  };
+
+  dontConfigure = true;
+
+  patches = [
+    (replaceVars ./0001-fix-cross-compilation.patch {
+      emulator = "${stdenv.hostPlatform.emulator buildPackages}";
+    })
+  ];
+
+  buildPhase =
+    let
+      ccc = if stdenv.hostPlatform.isDarwin then "ccc.osx" else "ccc";
+    in
+    ''
+      runHook preBuild
+
+      (cd lpsolve55 && bash -x -e ${ccc})
+      (cd lp_solve  && bash -x -e ${ccc})
+
+      runHook postBuild
+    '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d -m755 $out/bin $out/lib $out/include/lpsolve
+    install -m755 lp_solve/bin/*/lp_solve -t $out/bin
+    install -m644 lpsolve55/bin/*/liblpsolve* -t $out/lib
+    install -m644 lp_*.h -t $out/include/lpsolve
+
+    rm $out/lib/liblpsolve*.a
+    rm $out/include/lpsolve/lp_solveDLL.h  # A Windows header
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Mixed Integer Linear Programming (MILP) solver";
+    mainProgram = "lp_solve";
+    homepage = "https://lpsolve.sourceforge.net";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9732092816f4..052e57970a40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2343,10 +2343,6 @@ with pkgs;
 
   fluentd = callPackage ../tools/misc/fluentd { };
 
-  lp_solve = callPackage ../applications/science/math/lp_solve {
-    inherit (darwin) autoSignDarwinBinariesHook;
-  };
-
   fpm = callPackage ../tools/package-management/fpm { };
 
   ferdium = callPackage ../applications/networking/instant-messengers/ferdium {
