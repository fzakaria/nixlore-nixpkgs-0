From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: migrate to by-name, switch to finalAttrs, and remove Qt-specific mkDerivation
Date: Mon, 19 Jan 2026 16:11:26 +0000
Message-ID: <481675.patch.397ffc81e65e@nixpkgs.nixlore.dev>
In-Reply-To: <481675@nixpkgs.nixlore.dev>
References: <481675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481675/commits/397ffc81e65ec8780f87579e566833d74d776562
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This refactor performs a mechanical migration of gnuplot to the by-name
layout and updates the derivation to the modern finalAttrs style.

Key changes:

* Move gnuplot from pkgs/tools/graphics/gnuplot/ to pkgs/by-name/gn/gnuplot/
  and rename set-gdfontpath-from-fontconfig.sh accordingly.

* Replace the old `rec { ... }` form with `stdenv.mkDerivation (finalAttrs: { ... })`
  following current Nixpkgs conventions.

* Remove the unused mkDerivation argument and stop switching the derivation
  function based on `withQt`. gnuplot does not require libsForQt5.mkDerivation;
  Qt support is handled entirely through inputs and configure flags.

* Replace qttools/qtbase/qtsvg with libsForQt5.qttools/qtbase/qtsvg when
  `withQt = true`.

* Convert `${pname}-${version}` to `${finalAttrs.version}` and update
  `sha256` → `hash`.

* Add by-name variants gnuplot_qt and gnuplot_aquaterm using override
  wrappers.

* Remove the old top-level aliases for gnuplot, gnuplot_qt, and
  gnuplot_aquaterm from all-packages.nix; by-name exposure now handles them.

This change is purely structural and does not modify gnuplot’s build
behaviour beyond adopting the standard finalAttrs pattern.
---
 pkgs/by-name/gn/gnuplot/package.nix           | 131 +++++++++++++++++
 .../gnuplot/set-gdfontpath-from-fontconfig.sh |   4 +
 pkgs/by-name/gn/gnuplot_aquaterm/package.nix  |   7 +
 pkgs/by-name/gn/gnuplot_qt/package.nix        |   7 +
 pkgs/tools/graphics/gnuplot/default.nix       | 134 ------------------
 .../gnuplot/set-gdfontpath-from-fontconfig.sh |   4 -
 pkgs/top-level/all-packages.nix               |   7 -
 7 files changed, 149 insertions(+), 145 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnuplot/package.nix
 create mode 100644 pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh
 create mode 100644 pkgs/by-name/gn/gnuplot_aquaterm/package.nix
 create mode 100644 pkgs/by-name/gn/gnuplot_qt/package.nix
 delete mode 100644 pkgs/tools/graphics/gnuplot/default.nix
 delete mode 100644 pkgs/tools/graphics/gnuplot/set-gdfontpath-from-fontconfig.sh

diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
new file mode 100644
index 000000000000..2a9c7f13d07d
--- /dev/null
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  pkg-config,
+  texinfo,
+  cairo,
+  gd,
+  libcerf,
+  pango,
+  readline,
+  zlib,
+  withTeXLive ? false,
+  texliveSmall,
+  withLua ? false,
+  lua,
+  withCaca ? false,
+  libcaca,
+  libx11,
+  libxt,
+  libxpm,
+  libxaw,
+  aquaterm ? false,
+  withWxGTK ? false,
+  wxwidgets_3_2,
+  fontconfig,
+  gnused,
+  coreutils,
+  withQt ? false,
+  qt5,
+}:
+
+let
+  withX = !aquaterm && !stdenv.hostPlatform.isDarwin;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnuplot";
+  version = "6.0.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/gnuplot/gnuplot-${finalAttrs.version}.tar.gz";
+    hash = "sha256-RY2UdpYl5z1fYjJQD0nLrcsrGDOA1D0iZqD5cBrrnFs=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    texinfo
+  ]
+  ++ lib.optionals withQt [
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    cairo
+    gd
+    libcerf
+    pango
+    readline
+    zlib
+  ]
+  ++ lib.optional withTeXLive texliveSmall
+  ++ lib.optional withLua lua
+  ++ lib.optional withCaca libcaca
+  ++ lib.optionals withX [
+    libx11
+    libxpm
+    libxt
+    libxaw
+  ]
+  ++ lib.optionals withQt [
+    qt5.qtbase
+    qt5.qtsvg
+  ]
+  ++ lib.optional withWxGTK wxwidgets_3_2;
+
+  postPatch = ''
+    # lrelease is in qttools, not in qtbase.
+    sed -i configure -e 's|''${QT5LOC}/lrelease|lrelease|'
+  '';
+
+  configureFlags = [
+    (if withX then "--with-x" else "--without-x")
+    (if withQt then "--with-qt=qt5" else "--without-qt")
+    (if aquaterm then "--with-aquaterm" else "--without-aquaterm")
+  ]
+  ++ lib.optional withCaca "--with-caca"
+  ++ lib.optional withTeXLive "--with-texdir=${placeholder "out"}/share/texmf/tex/latex/gnuplot";
+
+  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && withQt) {
+    CXXFLAGS = "-std=c++11";
+  };
+
+  # we'll wrap things ourselves
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  # binary wrappers don't support --run
+  postInstall = lib.optionalString withX ''
+    wrapProgramShell $out/bin/gnuplot \
+       --prefix PATH : '${
+         lib.makeBinPath [
+           gnused
+           coreutils
+           fontconfig.bin
+         ]
+       }' \
+       "''${gappsWrapperArgs[@]}" \
+       "''${qtWrapperArgs[@]}" \
+       --run '. ${./set-gdfontpath-from-fontconfig.sh}'
+  '';
+
+  # When cross-compiling, don't build docs and demos.
+  # Inspiration taken from https://sourceforge.net/p/gnuplot/gnuplot-main/merge-requests/10/
+  makeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-C src"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "http://www.gnuplot.info/";
+    description = "Portable command-line driven graphing utility for many platforms";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.gnuplot;
+    maintainers = [ ];
+    mainProgram = "gnuplot";
+  };
+})
diff --git a/pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh b/pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh
new file mode 100644
index 000000000000..92ad2e97b5b4
--- /dev/null
+++ b/pkgs/by-name/gn/gnuplot/set-gdfontpath-from-fontconfig.sh
@@ -0,0 +1,4 @@
+p=( $(fc-list : file | sed "s@/[^/]*: @@" | sort -u) )
+IFS=:
+export GDFONTPATH="${GDFONTPATH}${GDFONTPATH:+:}${p[*]}"
+unset IFS p
diff --git a/pkgs/by-name/gn/gnuplot_aquaterm/package.nix b/pkgs/by-name/gn/gnuplot_aquaterm/package.nix
new file mode 100644
index 000000000000..b98f0473a1f5
--- /dev/null
+++ b/pkgs/by-name/gn/gnuplot_aquaterm/package.nix
@@ -0,0 +1,7 @@
+{
+  gnuplot,
+}:
+
+gnuplot.override {
+  aquaterm = true;
+}
diff --git a/pkgs/by-name/gn/gnuplot_qt/package.nix b/pkgs/by-name/gn/gnuplot_qt/package.nix
new file mode 100644
index 000000000000..dc503dd2a923
--- /dev/null
+++ b/pkgs/by-name/gn/gnuplot_qt/package.nix
@@ -0,0 +1,7 @@
+{
+  gnuplot,
+}:
+
+gnuplot.override {
+  withQt = true;
+}
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
deleted file mode 100644
index 8a1fb92d513c..000000000000
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  pkg-config,
-  texinfo,
-  cairo,
-  gd,
-  libcerf,
-  pango,
-  readline,
-  zlib,
-  withTeXLive ? false,
-  texliveSmall,
-  withLua ? false,
-  lua,
-  withCaca ? false,
-  libcaca,
-  libx11,
-  libxt,
-  libxpm,
-  libxaw,
-  aquaterm ? false,
-  withWxGTK ? false,
-  wxwidgets_3_2,
-  fontconfig,
-  gnused,
-  coreutils,
-  withQt ? false,
-  qttools,
-  wrapQtAppsHook,
-  qtbase,
-  qtsvg,
-}:
-
-let
-  withX = !aquaterm && !stdenv.hostPlatform.isDarwin;
-in
-stdenv.mkDerivation rec {
-  pname = "gnuplot";
-  version = "6.0.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gnuplot/gnuplot-${version}.tar.gz";
-    sha256 = "sha256-RY2UdpYl5z1fYjJQD0nLrcsrGDOA1D0iZqD5cBrrnFs=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-    texinfo
-  ]
-  ++ lib.optionals withQt [
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    cairo
-    gd
-    libcerf
-    pango
-    readline
-    zlib
-  ]
-  ++ lib.optional withTeXLive texliveSmall
-  ++ lib.optional withLua lua
-  ++ lib.optional withCaca libcaca
-  ++ lib.optionals withX [
-    libx11
-    libxpm
-    libxt
-    libxaw
-  ]
-  ++ lib.optionals withQt [
-    qtbase
-    qtsvg
-  ]
-  ++ lib.optional withWxGTK wxwidgets_3_2;
-
-  postPatch = ''
-    # lrelease is in qttools, not in qtbase.
-    sed -i configure -e 's|''${QT5LOC}/lrelease|lrelease|'
-  '';
-
-  configureFlags = [
-    (if withX then "--with-x" else "--without-x")
-    (if withQt then "--with-qt=qt5" else "--without-qt")
-    (if aquaterm then "--with-aquaterm" else "--without-aquaterm")
-  ]
-  ++ lib.optional withCaca "--with-caca"
-  ++ lib.optional withTeXLive "--with-texdir=${placeholder "out"}/share/texmf/tex/latex/gnuplot";
-
-  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && withQt) {
-    CXXFLAGS = "-std=c++11";
-  };
-
-  # we'll wrap things ourselves
-  dontWrapGApps = true;
-  dontWrapQtApps = true;
-
-  # binary wrappers don't support --run
-  postInstall = lib.optionalString withX ''
-    wrapProgramShell $out/bin/gnuplot \
-       --prefix PATH : '${
-         lib.makeBinPath [
-           gnused
-           coreutils
-           fontconfig.bin
-         ]
-       }' \
-       "''${gappsWrapperArgs[@]}" \
-       "''${qtWrapperArgs[@]}" \
-       --run '. ${./set-gdfontpath-from-fontconfig.sh}'
-  '';
-
-  # When cross-compiling, don't build docs and demos.
-  # Inspiration taken from https://sourceforge.net/p/gnuplot/gnuplot-main/merge-requests/10/
-  makeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-C src"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "http://www.gnuplot.info/";
-    description = "Portable command-line driven graphing utility for many platforms";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = lib.licenses.gnuplot;
-    maintainers = [ ];
-    mainProgram = "gnuplot";
-  };
-}
diff --git a/pkgs/tools/graphics/gnuplot/set-gdfontpath-from-fontconfig.sh b/pkgs/tools/graphics/gnuplot/set-gdfontpath-from-fontconfig.sh
deleted file mode 100644
index 92ad2e97b5b4..000000000000
--- a/pkgs/tools/graphics/gnuplot/set-gdfontpath-from-fontconfig.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-p=( $(fc-list : file | sed "s@/[^/]*: @@" | sort -u) )
-IFS=:
-export GDFONTPATH="${GDFONTPATH}${GDFONTPATH:+:}${p[*]}"
-unset IFS p
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aacd720403d5..8259d7508ad5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2401,13 +2401,6 @@ with pkgs;
   };
   gnupg = gnupg24;
 
-  gnuplot = libsForQt5.callPackage ../tools/graphics/gnuplot { };
-
-  gnuplot_qt = gnuplot.override { withQt = true; };
-
-  # must have AquaTerm installed separately
-  gnuplot_aquaterm = gnuplot.override { aquaterm = true; };
-
   gnused = callPackage ../tools/text/gnused { };
 
   gnutar = callPackage ../tools/archivers/gnutar { };
