From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nethack, nethack-{x11,qt}: move to by-name, modernize
Date: Sat, 11 Oct 2025 20:54:46 +0000
Message-ID: <451120.patch.600ede9f5a99@nixpkgs.nixlore.dev>
In-Reply-To: <451120@nixpkgs.nixlore.dev>
References: <451120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451120/commits/600ede9f5a9996e0b5f2c4f060f6d6dc4973bc0c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nethack-qt/package.nix  |   7 +
 pkgs/by-name/ne/nethack-x11/package.nix |   7 +
 pkgs/by-name/ne/nethack/package.nix     | 242 ++++++++++++++++++++++++
 pkgs/games/nethack/default.nix          | 239 -----------------------
 pkgs/top-level/all-packages.nix         |   9 -
 5 files changed, 256 insertions(+), 248 deletions(-)
 create mode 100644 pkgs/by-name/ne/nethack-qt/package.nix
 create mode 100644 pkgs/by-name/ne/nethack-x11/package.nix
 create mode 100644 pkgs/by-name/ne/nethack/package.nix
 delete mode 100644 pkgs/games/nethack/default.nix

diff --git a/pkgs/by-name/ne/nethack-qt/package.nix b/pkgs/by-name/ne/nethack-qt/package.nix
new file mode 100644
index 000000000000..eb6f321717e4
--- /dev/null
+++ b/pkgs/by-name/ne/nethack-qt/package.nix
@@ -0,0 +1,7 @@
+{
+  nethack,
+}:
+
+nethack.override {
+  qtMode = true;
+}
diff --git a/pkgs/by-name/ne/nethack-x11/package.nix b/pkgs/by-name/ne/nethack-x11/package.nix
new file mode 100644
index 000000000000..3145ba15064e
--- /dev/null
+++ b/pkgs/by-name/ne/nethack-x11/package.nix
@@ -0,0 +1,7 @@
+{
+  nethack,
+}:
+
+nethack.override {
+  x11Mode = true;
+}
diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
new file mode 100644
index 000000000000..496a66125358
--- /dev/null
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -0,0 +1,242 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  coreutils,
+  ncurses,
+  gzip,
+  gccStdenv,
+  flex,
+  bison,
+  less,
+  buildPackages,
+  x11Mode ? false,
+  qtMode ? false,
+  libXaw,
+  libXext,
+  libXpm,
+  bdftopcf,
+  mkfontdir,
+  pkg-config,
+  qt5,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+let
+  stdenvUsed = if qtMode then gccStdenv else stdenv;
+
+  platform =
+    if stdenvUsed.hostPlatform.isUnix then
+      "unix"
+    else
+      throw "Unknown platform for NetHack: ${stdenvUsed.hostPlatform.system}";
+  unixHint =
+    if x11Mode then
+      "linux-x11"
+    else if qtMode then
+      "linux-qt4"
+    else if stdenvUsed.hostPlatform.isLinux then
+      "linux"
+    else if stdenvUsed.hostPlatform.isDarwin then
+      "macosx10.14"
+    # We probably want something different for Darwin
+    else
+      "unix";
+  userDir = "~/.config/nethack";
+  binPath = lib.makeBinPath [
+    coreutils
+    less
+  ];
+
+in
+stdenvUsed.mkDerivation (finalAttrs: {
+  version = "3.6.7";
+  pname =
+    if x11Mode then
+      "nethack-x11"
+    else if qtMode then
+      "nethack-qt"
+    else
+      "nethack";
+
+  src = fetchurl {
+    url = "https://nethack.org/download/${finalAttrs.version}/nethack-${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }-src.tgz";
+    hash = "sha256-mM9n323r+WaKYXRaqEwJvKs2Ll0z9blE7FFV1E0qrLI=";
+  };
+
+  buildInputs = [
+    ncurses
+  ]
+  ++ lib.optionals x11Mode [
+    libXaw
+    libXext
+    libXpm
+  ]
+  ++ lib.optionals qtMode [
+    gzip
+    qt5.qtbase.bin
+    qt5.qtmultimedia.bin
+  ];
+
+  nativeBuildInputs = [
+    flex
+    bison
+    copyDesktopItems
+  ]
+  ++ lib.optionals x11Mode [
+    mkfontdir
+    bdftopcf
+  ]
+  ++ lib.optionals qtMode [
+    pkg-config
+    mkfontdir
+    qt5.qtbase.dev
+    qt5.qtmultimedia.dev
+    qt5.wrapQtAppsHook
+    bdftopcf
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postPatch = ''
+    sed -e '/^ *cd /d' -i sys/unix/nethack.sh
+    sed \
+      -e 's/^YACC *=.*/YACC = bison -y/' \
+      -e 's/^LEX *=.*/LEX = flex/' \
+      -i sys/unix/Makefile.utl
+    sed \
+      -e 's,^WINQT4LIB =.*,WINQT4LIB = `pkg-config Qt5Gui --libs` \\\
+            `pkg-config Qt5Widgets --libs` \\\
+            `pkg-config Qt5Multimedia --libs`,' \
+      -i sys/unix/Makefile.src
+    sed \
+      -e 's,^CFLAGS=-g,CFLAGS=,' \
+      -e 's,/bin/gzip,${gzip}/bin/gzip,g' \
+      -e 's,^WINTTYLIB=.*,WINTTYLIB=-lncurses,' \
+      -i sys/unix/hints/linux
+    sed \
+      -e 's,^#WANT_WIN_CURSES=1$,WANT_WIN_CURSES=1,' \
+      -e 's,^CC=.*$,CC=${stdenvUsed.cc.targetPrefix}cc,' \
+      -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
+      -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
+      -e 's,^CFLAGS=-g,CFLAGS=,' \
+      -e 's,/usr/bin/true,${coreutils}/bin/true,g' \
+      -i sys/unix/hints/macosx10.14
+    sed -e '/define CHDIR/d' -i include/config.h
+    ${lib.optionalString qtMode ''
+      sed \
+        -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
+        -e 's,CFLAGS.*QtGui.*,CFLAGS += `pkg-config Qt5Gui --cflags`,' \
+        -e 's,CFLAGS+=-DCOMPRESS.*,CFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
+          -DCOMPRESS_EXTENSION=\\".gz\\",' \
+        -e 's,moc-qt4,moc,' \
+        -i sys/unix/hints/linux-qt4
+    ''}
+    ${lib.optionalString (stdenvUsed.buildPlatform != stdenvUsed.hostPlatform)
+      # If we're cross-compiling, replace the paths to the data generation tools
+      # with the ones from the build platform's nethack package, since we can't
+      # run the ones we've built here.
+      ''
+        ${buildPackages.perl}/bin/perl -p \
+          -e 's,[a-z./]+/(makedefs|dgn_comp|lev_comp|dlb)(?!\.),${buildPackages.nethack}/libexec/nethack/\1,g' \
+          -i sys/unix/Makefile.*
+      ''
+    }
+    sed -i -e '/rm -f $(MAKEDEFS)/d' sys/unix/Makefile.src
+    # Fix building on darwin where otherwise __has_attribute fails with an empty parameter
+    sed -e 's/define __warn_unused_result__ .*/define __warn_unused_result__ __unused__/' -i include/tradstdc.h
+    sed -e 's/define warn_unused_result .*/define warn_unused_result __unused__/' -i include/tradstdc.h
+  '';
+
+  configurePhase = ''
+    pushd sys/${platform}
+    ${lib.optionalString (platform == "unix") ''
+      sh setup.sh hints/${unixHint}
+    ''}
+    popd
+  '';
+
+  # https://github.com/NixOS/nixpkgs/issues/294751
+  enableParallelBuilding = false;
+
+  preFixup = lib.optionalString qtMode ''
+    wrapQtApp "$out/games/nethack"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/games/lib/nethackuserdir
+    for i in xlogfile logfile perm record save; do
+      mv $out/games/lib/nethackdir/$i $out/games/lib/nethackuserdir
+    done
+
+    mkdir -p $out/bin
+    cat <<EOF >$out/bin/nethack
+    #! ${stdenvUsed.shell} -e
+    PATH=${binPath}:\$PATH
+
+    if [ ! -d ${userDir} ]; then
+      mkdir -p ${userDir}
+      cp -r $out/games/lib/nethackuserdir/* ${userDir}
+      chmod -R +w ${userDir}
+    fi
+
+    RUNDIR=\$(mktemp -d)
+
+    cleanup() {
+      rm -rf \$RUNDIR
+    }
+    trap cleanup EXIT
+
+    cd \$RUNDIR
+    for i in ${userDir}/*; do
+      ln -s \$i \$(basename \$i)
+    done
+    for i in $out/games/lib/nethackdir/*; do
+      ln -s \$i \$(basename \$i)
+    done
+    set +e
+    $out/games/nethack "\$@"
+    if [[ \$? -gt 128 ]]; then
+      echo "nethack exited abnormally, attempting to recover save file..."
+      ./recover -d . ?lock.0
+    fi
+    EOF
+    chmod +x $out/bin/nethack
+    ${lib.optionalString x11Mode "mv $out/bin/nethack $out/bin/nethack-x11"}
+    ${lib.optionalString qtMode "mv $out/bin/nethack $out/bin/nethack-qt"}
+    install -Dm 555 util/{makedefs,dgn_comp,lev_comp} -t $out/libexec/nethack/
+    ${lib.optionalString (!(x11Mode || qtMode)) "install -Dm 555 util/dlb -t $out/libexec/nethack/"}
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "NetHack";
+      exec =
+        if x11Mode then
+          "nethack-x11"
+        else if qtMode then
+          "nethack-qt"
+        else
+          "nethack";
+      icon = "nethack";
+      desktopName = "NetHack";
+      comment = "NetHack is a single player dungeon exploration game";
+      categories = [
+        "Game"
+        "ActionGame"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Rogue-like game";
+    homepage = "http://nethack.org/";
+    license = lib.licenses.ngpl;
+    platforms = if x11Mode then lib.platforms.linux else lib.platforms.unix;
+    maintainers = [ ];
+    mainProgram = "nethack";
+  };
+})
diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
deleted file mode 100644
index 14ebff5c65bf..000000000000
--- a/pkgs/games/nethack/default.nix
+++ /dev/null
@@ -1,239 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  coreutils,
-  ncurses,
-  gzip,
-  flex,
-  bison,
-  less,
-  buildPackages,
-  x11Mode ? false,
-  qtMode ? false,
-  libXaw,
-  libXext,
-  libXpm,
-  bdftopcf,
-  mkfontdir,
-  pkg-config,
-  qt5,
-  copyDesktopItems,
-  makeDesktopItem,
-}:
-
-let
-  platform =
-    if stdenv.hostPlatform.isUnix then
-      "unix"
-    else
-      throw "Unknown platform for NetHack: ${stdenv.hostPlatform.system}";
-  unixHint =
-    if x11Mode then
-      "linux-x11"
-    else if qtMode then
-      "linux-qt4"
-    else if stdenv.hostPlatform.isLinux then
-      "linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "macosx10.14"
-    # We probably want something different for Darwin
-    else
-      "unix";
-  userDir = "~/.config/nethack";
-  binPath = lib.makeBinPath [
-    coreutils
-    less
-  ];
-
-in
-stdenv.mkDerivation rec {
-  version = "3.6.7";
-  pname =
-    if x11Mode then
-      "nethack-x11"
-    else if qtMode then
-      "nethack-qt"
-    else
-      "nethack";
-
-  src = fetchurl {
-    url = "https://nethack.org/download/${version}/nethack-${
-      lib.replaceStrings [ "." ] [ "" ] version
-    }-src.tgz";
-    sha256 = "sha256-mM9n323r+WaKYXRaqEwJvKs2Ll0z9blE7FFV1E0qrLI=";
-  };
-
-  buildInputs = [
-    ncurses
-  ]
-  ++ lib.optionals x11Mode [
-    libXaw
-    libXext
-    libXpm
-  ]
-  ++ lib.optionals qtMode [
-    gzip
-    qt5.qtbase.bin
-    qt5.qtmultimedia.bin
-  ];
-
-  nativeBuildInputs = [
-    flex
-    bison
-    copyDesktopItems
-  ]
-  ++ lib.optionals x11Mode [
-    mkfontdir
-    bdftopcf
-  ]
-  ++ lib.optionals qtMode [
-    pkg-config
-    mkfontdir
-    qt5.qtbase.dev
-    qt5.qtmultimedia.dev
-    qt5.wrapQtAppsHook
-    bdftopcf
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  postPatch = ''
-    sed -e '/^ *cd /d' -i sys/unix/nethack.sh
-    sed \
-      -e 's/^YACC *=.*/YACC = bison -y/' \
-      -e 's/^LEX *=.*/LEX = flex/' \
-      -i sys/unix/Makefile.utl
-    sed \
-      -e 's,^WINQT4LIB =.*,WINQT4LIB = `pkg-config Qt5Gui --libs` \\\
-            `pkg-config Qt5Widgets --libs` \\\
-            `pkg-config Qt5Multimedia --libs`,' \
-      -i sys/unix/Makefile.src
-    sed \
-      -e 's,^CFLAGS=-g,CFLAGS=,' \
-      -e 's,/bin/gzip,${gzip}/bin/gzip,g' \
-      -e 's,^WINTTYLIB=.*,WINTTYLIB=-lncurses,' \
-      -i sys/unix/hints/linux
-    sed \
-      -e 's,^#WANT_WIN_CURSES=1$,WANT_WIN_CURSES=1,' \
-      -e 's,^CC=.*$,CC=${stdenv.cc.targetPrefix}cc,' \
-      -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
-      -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
-      -e 's,^CFLAGS=-g,CFLAGS=,' \
-      -e 's,/usr/bin/true,${coreutils}/bin/true,g' \
-      -i sys/unix/hints/macosx10.14
-    sed -e '/define CHDIR/d' -i include/config.h
-    ${lib.optionalString qtMode ''
-      sed \
-        -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
-        -e 's,CFLAGS.*QtGui.*,CFLAGS += `pkg-config Qt5Gui --cflags`,' \
-        -e 's,CFLAGS+=-DCOMPRESS.*,CFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
-          -DCOMPRESS_EXTENSION=\\".gz\\",' \
-        -e 's,moc-qt4,moc,' \
-        -i sys/unix/hints/linux-qt4
-    ''}
-    ${lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform)
-      # If we're cross-compiling, replace the paths to the data generation tools
-      # with the ones from the build platform's nethack package, since we can't
-      # run the ones we've built here.
-      ''
-        ${buildPackages.perl}/bin/perl -p \
-          -e 's,[a-z./]+/(makedefs|dgn_comp|lev_comp|dlb)(?!\.),${buildPackages.nethack}/libexec/nethack/\1,g' \
-          -i sys/unix/Makefile.*
-      ''
-    }
-    sed -i -e '/rm -f $(MAKEDEFS)/d' sys/unix/Makefile.src
-    # Fix building on darwin where otherwise __has_attribute fails with an empty parameter
-    sed -e 's/define __warn_unused_result__ .*/define __warn_unused_result__ __unused__/' -i include/tradstdc.h
-    sed -e 's/define warn_unused_result .*/define warn_unused_result __unused__/' -i include/tradstdc.h
-  '';
-
-  configurePhase = ''
-    pushd sys/${platform}
-    ${lib.optionalString (platform == "unix") ''
-      sh setup.sh hints/${unixHint}
-    ''}
-    popd
-  '';
-
-  # https://github.com/NixOS/nixpkgs/issues/294751
-  enableParallelBuilding = false;
-
-  preFixup = lib.optionalString qtMode ''
-    wrapQtApp "$out/games/nethack"
-  '';
-
-  postInstall = ''
-    mkdir -p $out/games/lib/nethackuserdir
-    for i in xlogfile logfile perm record save; do
-      mv $out/games/lib/nethackdir/$i $out/games/lib/nethackuserdir
-    done
-
-    mkdir -p $out/bin
-    cat <<EOF >$out/bin/nethack
-    #! ${stdenv.shell} -e
-    PATH=${binPath}:\$PATH
-
-    if [ ! -d ${userDir} ]; then
-      mkdir -p ${userDir}
-      cp -r $out/games/lib/nethackuserdir/* ${userDir}
-      chmod -R +w ${userDir}
-    fi
-
-    RUNDIR=\$(mktemp -d)
-
-    cleanup() {
-      rm -rf \$RUNDIR
-    }
-    trap cleanup EXIT
-
-    cd \$RUNDIR
-    for i in ${userDir}/*; do
-      ln -s \$i \$(basename \$i)
-    done
-    for i in $out/games/lib/nethackdir/*; do
-      ln -s \$i \$(basename \$i)
-    done
-    set +e
-    $out/games/nethack "\$@"
-    if [[ \$? -gt 128 ]]; then
-      echo "nethack exited abnormally, attempting to recover save file..."
-      ./recover -d . ?lock.0
-    fi
-    EOF
-    chmod +x $out/bin/nethack
-    ${lib.optionalString x11Mode "mv $out/bin/nethack $out/bin/nethack-x11"}
-    ${lib.optionalString qtMode "mv $out/bin/nethack $out/bin/nethack-qt"}
-    install -Dm 555 util/{makedefs,dgn_comp,lev_comp} -t $out/libexec/nethack/
-    ${lib.optionalString (!(x11Mode || qtMode)) "install -Dm 555 util/dlb -t $out/libexec/nethack/"}
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "NetHack";
-      exec =
-        if x11Mode then
-          "nethack-x11"
-        else if qtMode then
-          "nethack-qt"
-        else
-          "nethack";
-      icon = "nethack";
-      desktopName = "NetHack";
-      comment = "NetHack is a single player dungeon exploration game";
-      categories = [
-        "Game"
-        "ActionGame"
-      ];
-    })
-  ];
-
-  meta = with lib; {
-    description = "Rogue-like game";
-    homepage = "http://nethack.org/";
-    license = lib.licenses.ngpl;
-    platforms = if x11Mode then platforms.linux else platforms.unix;
-    maintainers = [ ];
-    mainProgram = "nethack";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..08758982b796 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13516,15 +13516,6 @@ with pkgs;
 
   blightmud-tts = callPackage ../games/blightmud { withTTS = true; };
 
-  nethack = callPackage ../games/nethack { };
-
-  nethack-qt = callPackage ../games/nethack {
-    qtMode = true;
-    stdenv = gccStdenv;
-  };
-
-  nethack-x11 = callPackage ../games/nethack { x11Mode = true; };
-
   npush = callPackage ../games/npush { };
   run-npush = callPackage ../games/npush/run.nix { };
 
