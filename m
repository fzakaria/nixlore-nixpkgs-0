From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opentxl-unwrapped: rename from opentxl
Date: Thu, 09 Apr 2026 04:04:06 +0000
Message-ID: <508172.patch.1b769bd0d31d@nixpkgs.nixlore.dev>
In-Reply-To: <508172@nixpkgs.nixlore.dev>
References: <508172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508172/commits/1b769bd0d31d248a0406a1fe5f40b4efef948fbd
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opentxl-unwrapped/factorial-test.nix   |  17 ++
 .../op/opentxl-unwrapped/factorial.txl        |  34 ++++
 .../op/opentxl-unwrapped/fix-cross.patch      | 166 ++++++++++++++++++
 pkgs/by-name/op/opentxl-unwrapped/package.nix |  87 +++++++++
 pkgs/by-name/op/opentxl/factorial-test.nix    |  17 --
 pkgs/by-name/op/opentxl/factorial.txl         |  34 ----
 pkgs/by-name/op/opentxl/fix-cross.patch       | 166 ------------------
 pkgs/by-name/op/opentxl/package.nix           |  87 ---------
 8 files changed, 304 insertions(+), 304 deletions(-)
 create mode 100644 pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix
 create mode 100644 pkgs/by-name/op/opentxl-unwrapped/factorial.txl
 create mode 100644 pkgs/by-name/op/opentxl-unwrapped/fix-cross.patch
 create mode 100644 pkgs/by-name/op/opentxl-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/op/opentxl/factorial-test.nix
 delete mode 100644 pkgs/by-name/op/opentxl/factorial.txl
 delete mode 100644 pkgs/by-name/op/opentxl/fix-cross.patch
 delete mode 100644 pkgs/by-name/op/opentxl/package.nix

diff --git a/pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix b/pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix
new file mode 100644
index 000000000000..38978a720bf2
--- /dev/null
+++ b/pkgs/by-name/op/opentxl-unwrapped/factorial-test.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  runCommandNoCC,
+  opentxl,
+}:
+runCommandNoCC "opentxl-test"
+  {
+    nativeBuildInputs = [ opentxl ];
+    src = lib.sources.sourceByRegex ./. [
+      ".*.txl"
+    ];
+  }
+  ''
+    printf '10' > factorial.in
+    result=$(txl factorial.in $src/factorial.txl)
+    [[ "$result" -eq '3628800' ]] && touch $out
+  ''
diff --git a/pkgs/by-name/op/opentxl-unwrapped/factorial.txl b/pkgs/by-name/op/opentxl-unwrapped/factorial.txl
new file mode 100644
index 000000000000..f1eb406a6620
--- /dev/null
+++ b/pkgs/by-name/op/opentxl-unwrapped/factorial.txl
@@ -0,0 +1,34 @@
+% From: https://en.wikipedia.org/wiki/TXL_(programming_language)
+
+%Syntax specification
+define program
+   [number]
+end define
+
+%Transformation rules
+function main
+   replace [program]
+       p [number]
+   by
+       p [fact][fact0]
+end function
+
+function fact
+   replace [number]
+      n [number]
+   construct nMinusOne [number]
+      n [- 1]
+   where
+      n [> 1]
+   construct factMinusOne [number]
+      nMinusOne [fact]
+   by
+      n [* factMinusOne]
+end function
+
+function fact0
+ replace [number]
+      0
+ by
+      1
+end function
diff --git a/pkgs/by-name/op/opentxl-unwrapped/fix-cross.patch b/pkgs/by-name/op/opentxl-unwrapped/fix-cross.patch
new file mode 100644
index 000000000000..3cc318cf134d
--- /dev/null
+++ b/pkgs/by-name/op/opentxl-unwrapped/fix-cross.patch
@@ -0,0 +1,166 @@
+diff --git a/Makefile b/Makefile
+index 1374808..2de353f 100644
+--- a/Makefile
++++ b/Makefile
+@@ -13,9 +13,10 @@
+ # most optimizing C compilers to generate incorrect code for it, or at 
+ # the very least to slow it down severely, at higher levels of optimization.
+ 
+-CC = gcc -w -Wno-error=int-conversion 
+-CFLAGS = -c -O -fno-inline -I .
++CC = gcc
++CFLAGS = -w -Wno-error=int-conversion -c -O -fno-inline -I .
+ LD = gcc
++STRIP = strip
+ LDFLAGS =
+ LDLIBS = -lm
+ RLFLAGS = -r 
+@@ -52,12 +53,14 @@ else ifeq ($(OS), CYGWIN)
+ 
+ else ifeq ($(OS), MSYS)
+     MESSAGE = "Making TXL on Msys / MinGW using gcc and BSD signal handling"
++    CFLAGS := $(CFLAGS) -DWIN
+     LDFLAGS := $(LDFLAGS) -Wl,--stack,0x2000000
+     EXE = .exe
+     SIGTYPE = BSD
+ 
+ else ifeq ($(OS), MINGW64)
+     MESSAGE = "Making TXL on Msys / MinGW using gcc and BSD signal handling"
++    CFLAGS := $(CFLAGS) -DWIN
+     LDFLAGS := $(LDFLAGS) -Wl,--stack,0x2000000
+     EXE = .exe
+     SIGTYPE = BSD
+@@ -89,18 +92,18 @@ alltxls : thetxl thetxldb thetxlpf thetxlvm thetxlcvt thetxlapr
+ thetxl : bin objs objs/main.o objs/txl.o objs/xform.o objs/parse.o objs/loadstor.o ${OBJS} ${TLOBJS} 
+ 	${CC} ${LDFLAGS} -o bin/txl objs/main.o objs/txl.o objs/xform.o objs/parse.o objs/loadstor.o \
+ 	    ${OBJS} ${TLOBJS} ${LDLIBS}
+-	strip bin/txl${EXE}
++	$(STRIP) bin/txl${EXE}
+ 	cp scripts/unix/* bin/
+ 
+ thetxldb : bin objs objs/main.o objs/txl.o objs/xformdb.o objs/parse.o objs/loadstor.o ${OBJS} ${TLOBJS} 
+ 	${CC} ${LDFLAGS} -o bin/txldb objs/main.o objs/txl.o objs/xformdb.o objs/parse.o objs/loadstor.o \
+ 	    ${OBJS} ${TLOBJS} ${LDLIBS}
+-	strip bin/txldb${EXE}
++	$(STRIP) bin/txldb${EXE}
+ 
+ thetxlpf : lib objs objs/main.o objs/txl.o objs/xformpf.o objs/parsepf.o objs/loadstor.o ${OBJS} ${TLOBJS}
+ 	${CC} ${LDFLAGS} -o lib/txlpf.x objs/main.o objs/txl.o objs/xformpf.o objs/parsepf.o objs/loadstor.o \
+ 	    ${OBJS} ${TLOBJS} ${LDLIBS}
+-	strip lib/txlpf.x
++	$(STRIP) lib/txlpf.x
+ 
+ thetxlvm : lib objs objs/main.o objs/txlsa.o objs/xform.o objs/loadsa.o objs/parsa.o ${COMMONOBJS} ${TLOBJS} 
+ 	${LD} ${RLFLAGS} -o lib/txlvm.o objs/txlsa.o objs/xform.o objs/loadsa.o objs/parsa.o \
+@@ -109,11 +112,11 @@ thetxlvm : lib objs objs/main.o objs/txlsa.o objs/xform.o objs/loadsa.o objs/par
+ 
+ thetxlcvt : lib objs objs/main.o objs/txlcvt.o
+ 	${CC} ${LDFLAGS} -o lib/txlcvt.x objs/main.o objs/txlcvt.o ${TLOBJS} ${LDLIBS}
+-	strip lib/txlcvt.x
++	$(STRIP) lib/txlcvt.x
+ 
+ thetxlapr : lib objs objs/main.o objs/txlapr.o
+ 	${CC} ${LDFLAGS} -o lib/txlapr.x objs/main.o objs/txlapr.o ${TLOBJS} ${LDLIBS}
+-	strip lib/txlapr.x
++	$(STRIP) lib/txlapr.x
+ 
+ objs/main.o : tpluslib/TL.h UNIX main.c 
+ 	${CC} $(CFLAGS) -D${SIGTYPE} main.c; mv main.o objs/main.o
+@@ -216,4 +219,3 @@ clean :
+ 	rm -f bin/txl* objs/*.o 
+ 	rm -rf opentxl opentxl-* opentxl*.tar.gz 
+ 	cd test; make clean; cd ..
+-
+diff --git a/scripts/unix/txl2c b/scripts/unix/txl2c
+index 7429daf..ebf56c5 100755
+--- a/scripts/unix/txl2c
++++ b/scripts/unix/txl2c
+@@ -19,15 +19,7 @@ then
+     exit 99
+ fi
+ 
+-# Localization
+-CC="gcc"
+-
+-case `uname -s` in
+-    CYGWIN*|MSYS*|MINGW64*)
+-        CC="$CC -Wl,--stack,0x20000000";;
+-    *)
+-	;;
+-esac
++BUILD_TXLLIB="${BUILD_TXLLIB:-$TXLLIB}"
+ 
+ # Decode TXL program name and options
+ TXLPROG=""
+@@ -90,7 +82,7 @@ then
+ fi
+ 
+ # Convert TXLVM byte code to initialized C byte array
+-$TXLLIB/txlcvt.x $TXLNAME.ctxl
++$BUILD_TXLLIB/txlcvt.x $TXLNAME.ctxl
+ 
+ # Clean up
+ /bin/rm -f $TXLNAME.ctxl Txl/$TXLNAME.ctxl txl/$TXLNAME.ctxl 2> /dev/null
+diff --git a/scripts/unix/txlc b/scripts/unix/txlc
+index 4f49f49..201037e 100755
+--- a/scripts/unix/txlc
++++ b/scripts/unix/txlc
+@@ -20,9 +20,12 @@ then
+ fi
+ 
+ # Localization
+-CC="gcc"
++CC="${CC:-cc}"
++BUILD_TXLLIB="${BUILD_TXLLIB:-$TXLLIB}"
++TARGET_TXLLIB="${TARGET_TXLLIB:-$TXLLIB}"
++OS="${OS:-$(uname -s)}"
+ 
+-case `uname -s` in
++case "$OS" in
+     CYGWIN*|MSYS*|MINGW64*)
+         CC="$CC -Wl,--stack,0x20000000";;
+     *)
+@@ -90,10 +93,10 @@ then
+ fi
+ 
+ # Convert TXLVM byte code to initialized C byte array
+-$TXLLIB/txlcvt.x $TXLNAME.ctxl
++$BUILD_TXLLIB/txlcvt.x $TXLNAME.ctxl
+ 
+ # Compile and link with TXLVM
+-$CC -O -w -o $TXLNAME.x $TXLLIB/txlmain.o $TXLLIB/txlvm.o  ${TXLNAME}_TXL.c -lm
++$CC -O -w -o $TXLNAME.x $TARGET_TXLLIB/txlmain.o $TARGET_TXLLIB/txlvm.o  ${TXLNAME}_TXL.c -lm
+ 
+ # Clean up
+ /bin/rm -f $TXLNAME.ctxl Txl/$TXLNAME.ctxl txl/$TXLNAME.ctxl ${TXLNAME}_TXL.* 2> /dev/null
+diff --git a/scripts/unix/txlp b/scripts/unix/txlp
+index e39af87..cbb53ac 100755
+--- a/scripts/unix/txlp
++++ b/scripts/unix/txlp
+@@ -19,6 +19,8 @@ then
+     exit 99
+ fi
+ 
++BUILD_TXLLIB="${BUILD_TXLLIB:-$TXLLIB}"
++
+ # Decode TXL program name and options
+ TXLFILES=""
+ TXLOPTIONS=""
+@@ -43,7 +45,7 @@ done
+ # Run the TXL command, using txlpf
+ if [ "$1" != "" ]
+ then
+-if  ! $TXLLIB/txlpf.x $* > /dev/null 2> /tmp/txlp$$ 
++if  ! $BUILD_TXLLIB/txlpf.x $* > /dev/null 2> /tmp/txlp$$
+ then
+ 	echo "txlp:  TXL program failed" 2>&1
+ 	cat /tmp/txlp$$ 2>&1
+@@ -54,7 +56,7 @@ then
+ fi
+ 
+ # Analyze the results
+-$TXLLIB/txlapr.x $PROFOPTIONS
++$BUILD_TXLLIB/txlapr.x $PROFOPTIONS
+ 
+ # Clean up
+ /bin/rm -f /tmp/txlp$$
diff --git a/pkgs/by-name/op/opentxl-unwrapped/package.nix b/pkgs/by-name/op/opentxl-unwrapped/package.nix
new file mode 100644
index 000000000000..084179a97734
--- /dev/null
+++ b/pkgs/by-name/op/opentxl-unwrapped/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchurl,
+  nix-update-script,
+  runtimeShellPackage,
+}:
+let
+  osOption =
+    platform:
+    if platform.isDarwin then
+      "Darwin"
+    else if platform.isCygwin then
+      "CYGWIN"
+    else if platform.isWindows then
+      "MSYS"
+    else
+      "Linux";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opentxl";
+  version = "11.3.7";
+  strictDeps = true;
+
+  # The code generation part of the upstream build system relies on an x86-only binary,
+  # so the generated code is fetched from the GitHub release instead
+  src = fetchurl {
+    url = "https://github.com/CordyJ/OpenTxl/releases/download/v${finalAttrs.version}/OpenTxl-${finalAttrs.version}-csrc.tar.gz";
+    hash = "sha256-qIvxQqo1yCVJImjUvNNinzhoywVgaq9s0E+Ab+QStc0=";
+  };
+
+  # Required for patchShebangs to find the right shell for runtime scripts.
+  # Optional check is to make sure that it is not added on platforms
+  # that can't run a POSIX shell (e.g. MinGW)
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform runtimeShellPackage) runtimeShellPackage;
+
+  # Using -std=gnu89 to prevent errors that occur with default args
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89 -Wno-int-conversion";
+
+  patches = [
+    ./fix-cross.patch
+  ];
+
+  postPatch = ''
+    # Replace hardcoded FHS paths in various files
+    find . -type f -exec sed -i \
+      -e 's#/bin/mv#mv#g' \
+      -e 's#/bin/rm#rm#g' \
+      -e "s#/usr/local/bin#$out/bin#g" \
+      -e "s#/usr/local/lib/txl#$out/lib#g" \
+      {} +
+  '';
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "LD=${stdenv.cc.targetPrefix}cc"
+    "STRIP=${stdenv.cc.targetPrefix}strip"
+    "EXE=${stdenv.hostPlatform.extensions.executable}"
+    "OS=${osOption stdenv.hostPlatform}"
+  ];
+
+  checkFlags = [ "-C test" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+    cp bin/* $out/bin/
+    cp lib/* $out/lib/
+
+    runHook postInstall
+  '';
+
+  passthru.tests.factorial = callPackage ./factorial-test.nix { opentxl = finalAttrs.finalPackage; };
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source compiler for the Txl language";
+    mainProgram = "txl";
+    homepage = "https://github.com/CordyJ/OpenTxl";
+    downloadPage = "https://github.com/CordyJ/OpenTxl/releases";
+    changelog = "https://github.com/CordyJ/OpenTxl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MysteryBlokHed ];
+  };
+})
diff --git a/pkgs/by-name/op/opentxl/factorial-test.nix b/pkgs/by-name/op/opentxl/factorial-test.nix
deleted file mode 100644
index 38978a720bf2..000000000000
--- a/pkgs/by-name/op/opentxl/factorial-test.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{
-  lib,
-  runCommandNoCC,
-  opentxl,
-}:
-runCommandNoCC "opentxl-test"
-  {
-    nativeBuildInputs = [ opentxl ];
-    src = lib.sources.sourceByRegex ./. [
-      ".*.txl"
-    ];
-  }
-  ''
-    printf '10' > factorial.in
-    result=$(txl factorial.in $src/factorial.txl)
-    [[ "$result" -eq '3628800' ]] && touch $out
-  ''
diff --git a/pkgs/by-name/op/opentxl/factorial.txl b/pkgs/by-name/op/opentxl/factorial.txl
deleted file mode 100644
index f1eb406a6620..000000000000
--- a/pkgs/by-name/op/opentxl/factorial.txl
+++ /dev/null
@@ -1,34 +0,0 @@
-% From: https://en.wikipedia.org/wiki/TXL_(programming_language)
-
-%Syntax specification
-define program
-   [number]
-end define
-
-%Transformation rules
-function main
-   replace [program]
-       p [number]
-   by
-       p [fact][fact0]
-end function
-
-function fact
-   replace [number]
-      n [number]
-   construct nMinusOne [number]
-      n [- 1]
-   where
-      n [> 1]
-   construct factMinusOne [number]
-      nMinusOne [fact]
-   by
-      n [* factMinusOne]
-end function
-
-function fact0
- replace [number]
-      0
- by
-      1
-end function
diff --git a/pkgs/by-name/op/opentxl/fix-cross.patch b/pkgs/by-name/op/opentxl/fix-cross.patch
deleted file mode 100644
index 3cc318cf134d..000000000000
--- a/pkgs/by-name/op/opentxl/fix-cross.patch
+++ /dev/null
@@ -1,166 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 1374808..2de353f 100644
---- a/Makefile
-+++ b/Makefile
-@@ -13,9 +13,10 @@
- # most optimizing C compilers to generate incorrect code for it, or at 
- # the very least to slow it down severely, at higher levels of optimization.
- 
--CC = gcc -w -Wno-error=int-conversion 
--CFLAGS = -c -O -fno-inline -I .
-+CC = gcc
-+CFLAGS = -w -Wno-error=int-conversion -c -O -fno-inline -I .
- LD = gcc
-+STRIP = strip
- LDFLAGS =
- LDLIBS = -lm
- RLFLAGS = -r 
-@@ -52,12 +53,14 @@ else ifeq ($(OS), CYGWIN)
- 
- else ifeq ($(OS), MSYS)
-     MESSAGE = "Making TXL on Msys / MinGW using gcc and BSD signal handling"
-+    CFLAGS := $(CFLAGS) -DWIN
-     LDFLAGS := $(LDFLAGS) -Wl,--stack,0x2000000
-     EXE = .exe
-     SIGTYPE = BSD
- 
- else ifeq ($(OS), MINGW64)
-     MESSAGE = "Making TXL on Msys / MinGW using gcc and BSD signal handling"
-+    CFLAGS := $(CFLAGS) -DWIN
-     LDFLAGS := $(LDFLAGS) -Wl,--stack,0x2000000
-     EXE = .exe
-     SIGTYPE = BSD
-@@ -89,18 +92,18 @@ alltxls : thetxl thetxldb thetxlpf thetxlvm thetxlcvt thetxlapr
- thetxl : bin objs objs/main.o objs/txl.o objs/xform.o objs/parse.o objs/loadstor.o ${OBJS} ${TLOBJS} 
- 	${CC} ${LDFLAGS} -o bin/txl objs/main.o objs/txl.o objs/xform.o objs/parse.o objs/loadstor.o \
- 	    ${OBJS} ${TLOBJS} ${LDLIBS}
--	strip bin/txl${EXE}
-+	$(STRIP) bin/txl${EXE}
- 	cp scripts/unix/* bin/
- 
- thetxldb : bin objs objs/main.o objs/txl.o objs/xformdb.o objs/parse.o objs/loadstor.o ${OBJS} ${TLOBJS} 
- 	${CC} ${LDFLAGS} -o bin/txldb objs/main.o objs/txl.o objs/xformdb.o objs/parse.o objs/loadstor.o \
- 	    ${OBJS} ${TLOBJS} ${LDLIBS}
--	strip bin/txldb${EXE}
-+	$(STRIP) bin/txldb${EXE}
- 
- thetxlpf : lib objs objs/main.o objs/txl.o objs/xformpf.o objs/parsepf.o objs/loadstor.o ${OBJS} ${TLOBJS}
- 	${CC} ${LDFLAGS} -o lib/txlpf.x objs/main.o objs/txl.o objs/xformpf.o objs/parsepf.o objs/loadstor.o \
- 	    ${OBJS} ${TLOBJS} ${LDLIBS}
--	strip lib/txlpf.x
-+	$(STRIP) lib/txlpf.x
- 
- thetxlvm : lib objs objs/main.o objs/txlsa.o objs/xform.o objs/loadsa.o objs/parsa.o ${COMMONOBJS} ${TLOBJS} 
- 	${LD} ${RLFLAGS} -o lib/txlvm.o objs/txlsa.o objs/xform.o objs/loadsa.o objs/parsa.o \
-@@ -109,11 +112,11 @@ thetxlvm : lib objs objs/main.o objs/txlsa.o objs/xform.o objs/loadsa.o objs/par
- 
- thetxlcvt : lib objs objs/main.o objs/txlcvt.o
- 	${CC} ${LDFLAGS} -o lib/txlcvt.x objs/main.o objs/txlcvt.o ${TLOBJS} ${LDLIBS}
--	strip lib/txlcvt.x
-+	$(STRIP) lib/txlcvt.x
- 
- thetxlapr : lib objs objs/main.o objs/txlapr.o
- 	${CC} ${LDFLAGS} -o lib/txlapr.x objs/main.o objs/txlapr.o ${TLOBJS} ${LDLIBS}
--	strip lib/txlapr.x
-+	$(STRIP) lib/txlapr.x
- 
- objs/main.o : tpluslib/TL.h UNIX main.c 
- 	${CC} $(CFLAGS) -D${SIGTYPE} main.c; mv main.o objs/main.o
-@@ -216,4 +219,3 @@ clean :
- 	rm -f bin/txl* objs/*.o 
- 	rm -rf opentxl opentxl-* opentxl*.tar.gz 
- 	cd test; make clean; cd ..
--
-diff --git a/scripts/unix/txl2c b/scripts/unix/txl2c
-index 7429daf..ebf56c5 100755
---- a/scripts/unix/txl2c
-+++ b/scripts/unix/txl2c
-@@ -19,15 +19,7 @@ then
-     exit 99
- fi
- 
--# Localization
--CC="gcc"
--
--case `uname -s` in
--    CYGWIN*|MSYS*|MINGW64*)
--        CC="$CC -Wl,--stack,0x20000000";;
--    *)
--	;;
--esac
-+BUILD_TXLLIB="${BUILD_TXLLIB:-$TXLLIB}"
- 
- # Decode TXL program name and options
- TXLPROG=""
-@@ -90,7 +82,7 @@ then
- fi
- 
- # Convert TXLVM byte code to initialized C byte array
--$TXLLIB/txlcvt.x $TXLNAME.ctxl
-+$BUILD_TXLLIB/txlcvt.x $TXLNAME.ctxl
- 
- # Clean up
- /bin/rm -f $TXLNAME.ctxl Txl/$TXLNAME.ctxl txl/$TXLNAME.ctxl 2> /dev/null
-diff --git a/scripts/unix/txlc b/scripts/unix/txlc
-index 4f49f49..201037e 100755
---- a/scripts/unix/txlc
-+++ b/scripts/unix/txlc
-@@ -20,9 +20,12 @@ then
- fi
- 
- # Localization
--CC="gcc"
-+CC="${CC:-cc}"
-+BUILD_TXLLIB="${BUILD_TXLLIB:-$TXLLIB}"
-+TARGET_TXLLIB="${TARGET_TXLLIB:-$TXLLIB}"
-+OS="${OS:-$(uname -s)}"
- 
--case `uname -s` in
-+case "$OS" in
-     CYGWIN*|MSYS*|MINGW64*)
-         CC="$CC -Wl,--stack,0x20000000";;
-     *)
-@@ -90,10 +93,10 @@ then
- fi
- 
- # Convert TXLVM byte code to initialized C byte array
--$TXLLIB/txlcvt.x $TXLNAME.ctxl
-+$BUILD_TXLLIB/txlcvt.x $TXLNAME.ctxl
- 
- # Compile and link with TXLVM
--$CC -O -w -o $TXLNAME.x $TXLLIB/txlmain.o $TXLLIB/txlvm.o  ${TXLNAME}_TXL.c -lm
-+$CC -O -w -o $TXLNAME.x $TARGET_TXLLIB/txlmain.o $TARGET_TXLLIB/txlvm.o  ${TXLNAME}_TXL.c -lm
- 
- # Clean up
- /bin/rm -f $TXLNAME.ctxl Txl/$TXLNAME.ctxl txl/$TXLNAME.ctxl ${TXLNAME}_TXL.* 2> /dev/null
-diff --git a/scripts/unix/txlp b/scripts/unix/txlp
-index e39af87..cbb53ac 100755
---- a/scripts/unix/txlp
-+++ b/scripts/unix/txlp
-@@ -19,6 +19,8 @@ then
-     exit 99
- fi
- 
-+BUILD_TXLLIB="${BUILD_TXLLIB:-$TXLLIB}"
-+
- # Decode TXL program name and options
- TXLFILES=""
- TXLOPTIONS=""
-@@ -43,7 +45,7 @@ done
- # Run the TXL command, using txlpf
- if [ "$1" != "" ]
- then
--if  ! $TXLLIB/txlpf.x $* > /dev/null 2> /tmp/txlp$$ 
-+if  ! $BUILD_TXLLIB/txlpf.x $* > /dev/null 2> /tmp/txlp$$
- then
- 	echo "txlp:  TXL program failed" 2>&1
- 	cat /tmp/txlp$$ 2>&1
-@@ -54,7 +56,7 @@ then
- fi
- 
- # Analyze the results
--$TXLLIB/txlapr.x $PROFOPTIONS
-+$BUILD_TXLLIB/txlapr.x $PROFOPTIONS
- 
- # Clean up
- /bin/rm -f /tmp/txlp$$
diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
deleted file mode 100644
index 084179a97734..000000000000
--- a/pkgs/by-name/op/opentxl/package.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  fetchurl,
-  nix-update-script,
-  runtimeShellPackage,
-}:
-let
-  osOption =
-    platform:
-    if platform.isDarwin then
-      "Darwin"
-    else if platform.isCygwin then
-      "CYGWIN"
-    else if platform.isWindows then
-      "MSYS"
-    else
-      "Linux";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "opentxl";
-  version = "11.3.7";
-  strictDeps = true;
-
-  # The code generation part of the upstream build system relies on an x86-only binary,
-  # so the generated code is fetched from the GitHub release instead
-  src = fetchurl {
-    url = "https://github.com/CordyJ/OpenTxl/releases/download/v${finalAttrs.version}/OpenTxl-${finalAttrs.version}-csrc.tar.gz";
-    hash = "sha256-qIvxQqo1yCVJImjUvNNinzhoywVgaq9s0E+Ab+QStc0=";
-  };
-
-  # Required for patchShebangs to find the right shell for runtime scripts.
-  # Optional check is to make sure that it is not added on platforms
-  # that can't run a POSIX shell (e.g. MinGW)
-  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform runtimeShellPackage) runtimeShellPackage;
-
-  # Using -std=gnu89 to prevent errors that occur with default args
-  env.NIX_CFLAGS_COMPILE = "-std=gnu89 -Wno-int-conversion";
-
-  patches = [
-    ./fix-cross.patch
-  ];
-
-  postPatch = ''
-    # Replace hardcoded FHS paths in various files
-    find . -type f -exec sed -i \
-      -e 's#/bin/mv#mv#g' \
-      -e 's#/bin/rm#rm#g' \
-      -e "s#/usr/local/bin#$out/bin#g" \
-      -e "s#/usr/local/lib/txl#$out/lib#g" \
-      {} +
-  '';
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "LD=${stdenv.cc.targetPrefix}cc"
-    "STRIP=${stdenv.cc.targetPrefix}strip"
-    "EXE=${stdenv.hostPlatform.extensions.executable}"
-    "OS=${osOption stdenv.hostPlatform}"
-  ];
-
-  checkFlags = [ "-C test" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,lib}
-    cp bin/* $out/bin/
-    cp lib/* $out/lib/
-
-    runHook postInstall
-  '';
-
-  passthru.tests.factorial = callPackage ./factorial-test.nix { opentxl = finalAttrs.finalPackage; };
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Open-source compiler for the Txl language";
-    mainProgram = "txl";
-    homepage = "https://github.com/CordyJ/OpenTxl";
-    downloadPage = "https://github.com/CordyJ/OpenTxl/releases";
-    changelog = "https://github.com/CordyJ/OpenTxl/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ MysteryBlokHed ];
-  };
-})
