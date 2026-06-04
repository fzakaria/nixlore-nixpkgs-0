From: "Jeremy O'Brien" <neutral@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nethack: 3.6.7 -> 5.0.0
Date: Thu, 04 Jun 2026 00:06:26 +0000
Message-ID: <527791.patch.7c69df75f594@nixpkgs.nixlore.dev>
In-Reply-To: <527791@nixpkgs.nixlore.dev>
References: <527791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527791/commits/7c69df75f594be7700c145a96bc008b5aa29fbaf
X-GitHub-Login: neutralinsomniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/nethack/function-parameters.patch      |  86 --------
 pkgs/by-name/ne/nethack/package.nix           | 187 ++++++++++++------
 2 files changed, 122 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nethack/function-parameters.patch

diff --git a/pkgs/by-name/ne/nethack/function-parameters.patch b/pkgs/by-name/ne/nethack/function-parameters.patch
deleted file mode 100644
index 7060916d0392..000000000000
--- a/pkgs/by-name/ne/nethack/function-parameters.patch
+++ /dev/null
@@ -1,86 +0,0 @@
-diff --git a/include/system.h b/include/system.h
-index a2cb51f..9f40fdd 100644
---- a/include/system.h
-+++ b/include/system.h
-@@ -60,17 +60,17 @@ typedef long off_t;
- #endif
- #ifndef SIG_RET_TYPE
- #if defined(NHSTDC) || defined(POSIX_TYPES) || defined(OS2) || defined(__DECC)
--#define SIG_RET_TYPE void (*)()
-+#define SIG_RET_TYPE void (*)(int)
- #endif
- #endif
- #ifndef SIG_RET_TYPE
- #if defined(ULTRIX) || defined(SUNOS4) || defined(SVR3) || defined(SVR4)
- /* SVR3 is defined automatically by some systems */
--#define SIG_RET_TYPE void (*)()
-+#define SIG_RET_TYPE void (*)(int)
- #endif
- #endif
- #ifndef SIG_RET_TYPE /* BSD, SIII, SVR2 and earlier, Sun3.5 and earlier */
--#define SIG_RET_TYPE int (*)()
-+#define SIG_RET_TYPE int (*)(int)
- #endif
- 
- #if !defined(__cplusplus) && !defined(__GO32__)
-@@ -96,7 +96,7 @@ E long NDECL(lrand48);
- E void FDECL(srand48, (long));
- #else
- E long lrand48();
--E void srand48();
-+E void srand48(long);
- #endif /* MACOSX */
- #endif /* BSD || ULTRIX || RANDOM */
- 
-@@ -352,10 +352,10 @@ E char *FDECL(memset, (char *, int, int));
- #endif /* MICRO */
- 
- #if defined(BSD) && defined(ultrix) /* i.e., old versions of Ultrix */
--E void sleep();
-+E void sleep(unsigned);
- #endif
- #if defined(ULTRIX) || defined(SYSV)
--E unsigned sleep();
-+E unsigned sleep(unsigned);
- #endif
- #if defined(HPUX)
- E unsigned int FDECL(sleep, (unsigned int));
-@@ -519,7 +519,7 @@ E char *FDECL(tgoto, (const char *, int, int));
- #else
- #if !(defined(HPUX) && defined(_POSIX_SOURCE))
- E int FDECL(tgetent, (char *, const char *));
--E void FDECL(tputs, (const char *, int, int (*)()));
-+E void FDECL(tputs, (const char *, int, int (*)(int)));
- #endif
- E int FDECL(tgetnum, (const char *));
- E int FDECL(tgetflag, (const char *));
-diff --git a/include/winX.h b/include/winX.h
-index a1a5605..1d6b84b 100644
---- a/include/winX.h
-+++ b/include/winX.h
-@@ -279,7 +279,7 @@ typedef struct {
- } AppResources;
- 
- E AppResources appResources;
--E void (*input_func)();
-+E void (*input_func)(Widget, XEvent *, String *, Cardinal *);
- 
- extern struct window_procs X11_procs;
- 
-diff --git a/include/xwindow.h b/include/xwindow.h
-index 8b9cfa0..8307c25 100644
---- a/include/xwindow.h
-+++ b/include/xwindow.h
-@@ -76,8 +76,10 @@
- #define XtNexposeCallback "exposeCallback"
- #define XtNresizeCallback "resizeCallback"
- 
--extern XFontStruct *WindowFontStruct(/* Widget */);
--extern Font WindowFont(/* Widget */);
-+struct Widget;
-+
-+extern XFontStruct *WindowFontStruct(Widget);
-+extern Font WindowFont(Widget);
- 
- #define XtCWindowResource "WindowResource"
- #define XtCRows "Rows"
diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index 6a03396657a6..ad1a2f021be0 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -3,21 +3,26 @@
   lib,
   fetchurl,
   coreutils,
+  gnugrep,
   ncurses,
   gzip,
   gccStdenv,
-  flex,
-  bison,
   less,
+  pkg-config,
   buildPackages,
   x11Mode ? false,
   qtMode ? false,
   libxaw,
   libxext,
   libxpm,
+  libxmu,
+  libxt,
+  libx11,
   bdftopcf,
   mkfontdir,
-  pkg-config,
+  xset,
+  font-misc-misc,
+  font-adobe-75dpi,
   qt5,
   copyDesktopItems,
   makeDesktopItem,
@@ -26,21 +31,26 @@
 let
   stdenvUsed = if qtMode then gccStdenv else stdenv;
 
+  # NetHack 5.0 builds its own copy of Lua (normally a git submodule or fetched
+  # via 'make fetch-lua'); the version is pinned in sys/unix/Makefile.top.
+  luaVersion = "5.4.8";
+  luaSrc = fetchurl {
+    url = "https://www.lua.org/ftp/lua-${luaVersion}.tar.gz";
+    hash = "sha256-TxjdrhVOeT5G7qtyfFnvHAwMK3ROe5QhlxDXb1MGKa4=";
+  };
+
   platform =
     if stdenvUsed.hostPlatform.isUnix then
       "unix"
     else
       throw "Unknown platform for NetHack: ${stdenvUsed.hostPlatform.system}";
+  # As of 5.0 a single hints file covers all the Unix window ports; the window
+  # system is selected with WANT_WIN_* make variables instead.
   unixHint =
-    if x11Mode then
-      "linux-x11"
-    else if qtMode then
-      "linux-qt4"
-    else if stdenvUsed.hostPlatform.isLinux then
-      "linux"
+    if stdenvUsed.hostPlatform.isLinux then
+      "linux.500"
     else if stdenvUsed.hostPlatform.isDarwin then
-      "macosx10.14"
-    # We probably want something different for Darwin
+      "macOS.500"
     else
       "unix";
   userDir = "~/.config/nethack";
@@ -49,9 +59,16 @@ let
     less
   ];
 
+  x11FontPath = lib.concatStringsSep "," [
+    "${font-misc-misc}/share/fonts/X11/misc"
+    "${font-adobe-75dpi}/share/fonts/X11/75dpi"
+  ];
+
+  isCross = stdenvUsed.buildPlatform != stdenvUsed.hostPlatform;
+
 in
 stdenvUsed.mkDerivation (finalAttrs: {
-  version = "3.6.7";
+  version = "5.0.0";
   pname =
     if x11Mode then
       "nethack-x11"
@@ -64,14 +81,9 @@ stdenvUsed.mkDerivation (finalAttrs: {
     url = "https://nethack.org/download/${finalAttrs.version}/nethack-${
       lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
     }-src.tgz";
-    hash = "sha256-mM9n323r+WaKYXRaqEwJvKs2Ll0z9blE7FFV1E0qrLI=";
+    hash = "sha256-KVm3iGqsdhhbkK6gyfgNFDQ/YE3grpaz3Sp2D3qzvek=";
   };
 
-  patches = [
-    # Newer GCC rejects function declarations without explicit parameters.
-    ./function-parameters.patch
-  ];
-
   buildInputs = [
     ncurses
   ]
@@ -79,16 +91,18 @@ stdenvUsed.mkDerivation (finalAttrs: {
     libxaw
     libxext
     libxpm
+    libxmu
+    libxt
+    libx11
   ]
   ++ lib.optionals qtMode [
     gzip
-    qt5.qtbase.bin
-    qt5.qtmultimedia.bin
+    qt5.qtbase
+    qt5.qtmultimedia
   ];
 
   nativeBuildInputs = [
-    flex
-    bison
+    pkg-config
     copyDesktopItems
   ]
   ++ lib.optionals x11Mode [
@@ -96,72 +110,110 @@ stdenvUsed.mkDerivation (finalAttrs: {
     bdftopcf
   ]
   ++ lib.optionals qtMode [
-    pkg-config
     mkfontdir
-    qt5.qtbase.dev
-    qt5.qtmultimedia.dev
-    qt5.wrapQtAppsHook
     bdftopcf
+    qt5.wrapQtAppsHook
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [
+    "PREFIX=$(out)"
+    "CC=${stdenvUsed.cc.targetPrefix}cc"
+    # The build embeds the current git revision into the version string; there
+    # is no repository in the source tarball, so blank these out to avoid
+    # capturing git's error message.
+    "GITHASH="
+    "GITBRANCH="
+    "GITPREFIX="
+  ]
+  ++ (
+    if x11Mode then
+      [
+        "WANT_WIN_TTY=1"
+        "WANT_WIN_X11=1"
+        "WANT_DEFAULT=X11"
+      ]
+    else if qtMode then
+      [
+        "WANT_WIN_QT=1"
+        "WANT_WIN_QT5=1"
+        "WANT_DEFAULT=Qt"
+        "MOCPATH=${qt5.qtbase.dev}/bin/moc"
+      ]
+    else
+      [
+        "WANT_WIN_TTY=1"
+        "WANT_WIN_CURSES=1"
+        "WANT_DEFAULT=curses"
+      ]
+  );
 
   postPatch = ''
-    sed -e '/^ *cd /d' -i sys/unix/nethack.sh
-    sed \
-      -e 's/^YACC *=.*/YACC = bison -y/' \
-      -e 's/^LEX *=.*/LEX = flex/' \
-      -i sys/unix/Makefile.utl
-    sed \
-      -e 's,^WINQT4LIB =.*,WINQT4LIB = `pkg-config Qt5Gui --libs` \\\
-            `pkg-config Qt5Widgets --libs` \\\
-            `pkg-config Qt5Multimedia --libs`,' \
+    # Provide the Lua source tree the build expects.
+    mkdir -p lib
+    tar -xzf ${luaSrc} -C lib
+    chmod -R u+w lib/lua-${luaVersion}
+
+    # NetHack's Makefile.top forwards CC to the bundled Lua build (LUAMAKEFLAGS)
+    # but not AR/RANLIB, so Lua's src/Makefile uses a bare `ar`/`ranlib` that
+    # doesn't exist under cross. Point them at the (possibly prefixed) toolchain;
+    # targetPrefix is empty for native builds, so this is a no-op there.
+    sed -e 's,^AR= ar,AR= ${stdenvUsed.cc.targetPrefix}ar,' \
+      -e 's,^RANLIB= ranlib,RANLIB= ${stdenvUsed.cc.targetPrefix}ranlib,' \
+      -i lib/lua-${luaVersion}/src/Makefile
+
+    # Same thing for nethack itself.
+    sed -e 's,^AR = ar$,AR = ${stdenvUsed.cc.targetPrefix}ar,' \
       -i sys/unix/Makefile.src
-    sed \
-      -e 's,^CFLAGS=-g,CFLAGS=,' \
-      -e 's,/bin/gzip,${gzip}/bin/gzip,g' \
-      -e 's,^WINTTYLIB=.*,WINTTYLIB=-lncurses,' \
-      -i sys/unix/hints/linux
-    sed \
-      -e 's,^#WANT_WIN_CURSES=1$,WANT_WIN_CURSES=1,' \
-      -e 's,^CC=.*$,CC=${stdenvUsed.cc.targetPrefix}cc,' \
-      -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
-      -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
-      -e 's,^CFLAGS=-g,CFLAGS=,' \
-      -e 's,/usr/bin/true,${coreutils}/bin/true,g' \
-      -i sys/unix/hints/macosx10.14
+
+    sed -e '/^ *cd /d' -i sys/unix/nethack.sh
+
+    # Use gzip from nixpkgs for save/bones compression.
+    sed -e 's,/bin/gzip,${gzip}/bin/gzip,g' \
+      -i sys/unix/hints/linux.500 sys/unix/hints/macOS.500
+
+    # The launcher runs the game from a private rundir populated with symlinks,
+    # so we don't want nethack to chdir into HACKDIR.
     sed -e '/define CHDIR/d' -i include/config.h
+
+    # Point the runtime sysconf at a grep that exists in the store. GDBPATH is
+    # already disabled by the hint's POSTINSTALL step when /usr/bin/gdb is absent.
+    sed -e 's,^GREPPATH=.*,GREPPATH=${gnugrep}/bin/grep,' -i sys/unix/sysconf
     ${lib.optionalString qtMode ''
-      sed \
-        -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
-        -e 's,CFLAGS.*QtGui.*,CFLAGS += `pkg-config Qt5Gui --cflags`,' \
-        -e 's,CFLAGS+=-DCOMPRESS.*,CFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
-          -DCOMPRESS_EXTENSION=\\".gz\\",' \
-        -e 's,moc-qt4,moc,' \
-        -i sys/unix/hints/linux-qt4
+      # Let pkg-config use the environment search path set up by nix rather than
+      # the hard-coded QTDIR.
+      sed -e 's,PKG_CONFIG_PATH=$(QTDIR)/lib/pkgconfig ,,g' \
+        -i sys/unix/hints/linux.500
     ''}
-    ${lib.optionalString (stdenvUsed.buildPlatform != stdenvUsed.hostPlatform)
+    ${lib.optionalString isCross
       # If we're cross-compiling, replace the paths to the data generation tools
       # with the ones from the build platform's nethack package, since we can't
       # run the ones we've built here.
       ''
         ${buildPackages.perl}/bin/perl -p \
-          -e 's,[a-z./]+/(makedefs|dgn_comp|lev_comp|dlb)(?!\.),${buildPackages.nethack}/libexec/nethack/\1,g' \
+          -e 's,[a-z./]+/(makedefs|dlb)(?!\.),${buildPackages.nethack}/libexec/nethack/\1,g' \
           -i sys/unix/Makefile.*
+
+        # 5.0.0's Makefile.src force-rebuilds makedefs: it `rm -f $(MAKEDEFS)`s
+        # after monst.o/objects.o and has a `$(MAKEDEFS):` rule that recompiles
+        # it. With MAKEDEFS pointing at the read-only, build-platform binary
+        # above, the rm fails ("Permission denied") and a recompile would target
+        # the wrong arch. Under cross we use the prebuilt one as-is, so drop the
+        # rm and stub the rebuild recipe.
+        sed -e '/rm -f $(MAKEDEFS)/d' \
+          -e 's,$(MAKE) makedefs ),true ),' \
+          -i sys/unix/Makefile.src
       ''
     }
-    sed -i -e '/rm -f $(MAKEDEFS)/d' sys/unix/Makefile.src
-    # Fix building on darwin where otherwise __has_attribute fails with an empty parameter
-    sed -e 's/define __warn_unused_result__ .*/define __warn_unused_result__ __unused__/' -i include/tradstdc.h
-    sed -e 's/define warn_unused_result .*/define warn_unused_result __unused__/' -i include/tradstdc.h
   '';
 
   configurePhase = ''
+    runHook preConfigure
     pushd sys/${platform}
     ${lib.optionalString (platform == "unix") ''
       sh setup.sh hints/${unixHint}
     ''}
     popd
+    runHook postConfigure
   '';
 
   # https://github.com/NixOS/nixpkgs/issues/294751
@@ -191,10 +243,15 @@ stdenvUsed.mkDerivation (finalAttrs: {
     RUNDIR=\$(mktemp -d)
 
     cleanup() {
-      rm -rf \$RUNDIR
+      rm -rf \$RUNDIR${lib.optionalString x11Mode ''
+
+        ${xset}/bin/xset -fp ${x11FontPath} >/dev/null 2>&1 || true''}
     }
     trap cleanup EXIT
-
+    ${lib.optionalString x11Mode ''
+      ${xset}/bin/xset +fp ${x11FontPath} >/dev/null 2>&1 || true
+      ${xset}/bin/xset fp rehash >/dev/null 2>&1 || true
+    ''}
     cd \$RUNDIR
     for i in ${userDir}/*; do
       ln -s \$i \$(basename \$i)
@@ -212,7 +269,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
     chmod +x $out/bin/nethack
     ${lib.optionalString x11Mode "mv $out/bin/nethack $out/bin/nethack-x11"}
     ${lib.optionalString qtMode "mv $out/bin/nethack $out/bin/nethack-qt"}
-    install -Dm 555 util/{makedefs,dgn_comp,lev_comp} -t $out/libexec/nethack/
+    install -Dm 555 util/makedefs -t $out/libexec/nethack/
     ${lib.optionalString (!(x11Mode || qtMode)) "install -Dm 555 util/dlb -t $out/libexec/nethack/"}
   '';
 
