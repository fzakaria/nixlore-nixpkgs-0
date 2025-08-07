From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipe: migrate to by-name
Date: Thu, 07 Aug 2025 14:35:31 +0000
Message-ID: <431767.patch.4f9d0bd2847a@nixpkgs.nixlore.dev>
In-Reply-To: <431767@nixpkgs.nixlore.dev>
References: <431767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431767/commits/4f9d0bd2847a8de448cfbdbf0c02f67072f6966e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipe: refactor package definitions

ghostscript: migrate to by-name
---
 pkgs/applications/graphics/ipe/default.nix    | 118 ------------------
 pkgs/by-name/gh/ghostscriptX/package.nix      |   8 ++
 .../gh/ghostscript_headless/package.nix       |   8 ++
 pkgs/by-name/ip/ipe/package.nix               | 118 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  15 ---
 5 files changed, 134 insertions(+), 133 deletions(-)
 delete mode 100644 pkgs/applications/graphics/ipe/default.nix
 create mode 100644 pkgs/by-name/gh/ghostscriptX/package.nix
 create mode 100644 pkgs/by-name/gh/ghostscript_headless/package.nix
 create mode 100644 pkgs/by-name/ip/ipe/package.nix

diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
deleted file mode 100644
index f34826525fce..000000000000
--- a/pkgs/applications/graphics/ipe/default.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeDesktopItem,
-  fetchFromGitHub,
-  pkg-config,
-  copyDesktopItems,
-  cairo,
-  freetype,
-  ghostscript,
-  gsl,
-  libjpeg,
-  libpng,
-  libspiro,
-  lua5,
-  qtbase,
-  qtsvg,
-  texliveSmall,
-  qhull,
-  wrapQtAppsHook,
-  zlib,
-  withTeXLive ? true,
-  withQVoronoi ? false,
-  buildPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ipe";
-  version = "7.2.30";
-
-  src = fetchFromGitHub {
-    owner = "otfried";
-    repo = "ipe";
-    tag = "v${version}";
-    hash = "sha256-bvwEgEP/cinigixJr8e964sm6secSK+7Ul7WFfwM0gE=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    copyDesktopItems
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    cairo
-    freetype
-    ghostscript
-    gsl
-    libjpeg
-    libpng
-    libspiro
-    lua5
-    qtbase
-    qtsvg
-    zlib
-  ]
-  ++ (lib.optionals withTeXLive [
-    texliveSmall
-  ])
-  ++ (lib.optionals withQVoronoi [
-    qhull
-  ]);
-
-  makeFlags = [
-    "-C src"
-    "IPEPREFIX=${placeholder "out"}"
-    "LUA_PACKAGE=lua"
-    "MOC=${buildPackages.qt6Packages.qtbase}/libexec/moc"
-    "IPE_NO_SPELLCHECK=1" # qtSpell is not yet packaged
-  ]
-  ++ (lib.optionals withQVoronoi [
-    "IPEQVORONOI=1"
-    "QHULL_CFLAGS=-I${qhull}/include/libqhull_r"
-  ]);
-
-  qtWrapperArgs = lib.optionals withTeXLive [ "--prefix PATH : ${lib.makeBinPath [ texliveSmall ]}" ];
-
-  enableParallelBuilding = true;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = pname;
-      desktopName = "Ipe";
-      genericName = "Drawing editor";
-      comment = "A drawing editor for creating figures in PDF format";
-      exec = "ipe";
-      icon = "ipe";
-      mimeTypes = [
-        "text/xml"
-        "application/pdf"
-      ];
-      categories = [
-        "Graphics"
-        "Qt"
-      ];
-      startupNotify = true;
-      startupWMClass = "ipe";
-    })
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/icons/hicolor/128x128/apps
-    ln -s $out/share/ipe/${version}/icons/icon_128x128.png $out/share/icons/hicolor/128x128/apps/ipe.png
-  '';
-
-  meta = with lib; {
-    description = "Editor for drawing figures";
-    homepage = "http://ipe.otfried.org"; # https not available
-    license = licenses.gpl3Plus;
-    longDescription = ''
-      Ipe is an extensible drawing editor for creating figures in PDF and Postscript format.
-      It supports making small figures for inclusion into LaTeX-documents
-      as well as presentations in PDF.
-    '';
-    maintainers = with maintainers; [ ttuegel ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gh/ghostscriptX/package.nix b/pkgs/by-name/gh/ghostscriptX/package.nix
new file mode 100644
index 000000000000..e49be1ba159f
--- /dev/null
+++ b/pkgs/by-name/gh/ghostscriptX/package.nix
@@ -0,0 +1,8 @@
+{
+  ghostscript,
+}:
+
+ghostscript.override {
+  cupsSupport = true;
+  x11Support = true;
+}
diff --git a/pkgs/by-name/gh/ghostscript_headless/package.nix b/pkgs/by-name/gh/ghostscript_headless/package.nix
new file mode 100644
index 000000000000..1cd90e6802ae
--- /dev/null
+++ b/pkgs/by-name/gh/ghostscript_headless/package.nix
@@ -0,0 +1,8 @@
+{
+  ghostscript,
+}:
+
+ghostscript.override {
+  cupsSupport = false;
+  x11Support = false;
+}
diff --git a/pkgs/by-name/ip/ipe/package.nix b/pkgs/by-name/ip/ipe/package.nix
new file mode 100644
index 000000000000..e72d1455778e
--- /dev/null
+++ b/pkgs/by-name/ip/ipe/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  makeDesktopItem,
+  fetchFromGitHub,
+  pkg-config,
+  copyDesktopItems,
+  cairo,
+  freetype,
+  ghostscriptX,
+  gsl,
+  libjpeg,
+  libpng,
+  libspiro,
+  lua5,
+  qt6Packages,
+  texliveSmall,
+  qhull,
+  zlib,
+  withTeXLive ? true,
+  withQVoronoi ? false,
+  buildPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ipe";
+  version = "7.2.30";
+
+  src = fetchFromGitHub {
+    owner = "otfried";
+    repo = "ipe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bvwEgEP/cinigixJr8e964sm6secSK+7Ul7WFfwM0gE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    cairo
+    freetype
+    ghostscriptX
+    gsl
+    libjpeg
+    libpng
+    libspiro
+    lua5
+  ]
+  ++ (with qt6Packages; [
+    qtbase
+    qtsvg
+    zlib
+  ])
+  ++ (lib.optionals withTeXLive [
+    texliveSmall
+  ])
+  ++ (lib.optionals withQVoronoi [
+    qhull
+  ]);
+
+  makeFlags = [
+    "-C src"
+    "IPEPREFIX=${placeholder "out"}"
+    "LUA_PACKAGE=lua"
+    "MOC=${buildPackages.qt6Packages.qtbase}/libexec/moc"
+    "IPE_NO_SPELLCHECK=1" # qtSpell is not yet packaged
+  ]
+  ++ (lib.optionals withQVoronoi [
+    "IPEQVORONOI=1"
+    "QHULL_CFLAGS=-I${qhull}/include/libqhull_r"
+  ]);
+
+  qtWrapperArgs = lib.optionals withTeXLive [ "--prefix PATH : ${lib.makeBinPath [ texliveSmall ]}" ];
+
+  enableParallelBuilding = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ipe";
+      desktopName = "Ipe";
+      genericName = "Drawing editor";
+      comment = "A drawing editor for creating figures in PDF format";
+      exec = "ipe";
+      icon = "ipe";
+      mimeTypes = [
+        "text/xml"
+        "application/pdf"
+      ];
+      categories = [
+        "Graphics"
+        "Qt"
+      ];
+      startupNotify = true;
+      startupWMClass = "ipe";
+    })
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/icons/hicolor/128x128/apps
+    ln -s $out/share/ipe/${finalAttrs.version}/icons/icon_128x128.png $out/share/icons/hicolor/128x128/apps/ipe.png
+  '';
+
+  meta = {
+    description = "Editor for drawing figures";
+    homepage = "http://ipe.otfried.org"; # https not available
+    license = lib.licenses.gpl3Plus;
+    longDescription = ''
+      Ipe is an extensible drawing editor for creating figures in PDF and Postscript format.
+      It supports making small figures for inclusion into LaTeX-documents
+      as well as presentations in PDF.
+    '';
+    maintainers = with lib.maintainers; [ ttuegel ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2187a7fa3929..8459278e5b7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12513,11 +12513,6 @@ with pkgs;
     lua = lua5_1;
   };
 
-  ipe = qt6Packages.callPackage ../applications/graphics/ipe {
-    ghostscript = ghostscriptX;
-    lua5 = lua5_3;
-  };
-
   ir.lv2 = callPackage ../applications/audio/ir.lv2 { };
 
   jabcode = callPackage ../development/libraries/jabcode { };
@@ -15564,16 +15559,6 @@ with pkgs;
     gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
   };
 
-  ghostscriptX = ghostscript.override {
-    cupsSupport = true;
-    x11Support = true;
-  };
-
-  ghostscript_headless = ghostscript.override {
-    cupsSupport = false;
-    x11Support = false;
-  };
-
   gnuk = callPackage ../misc/gnuk {
     gcc-arm-embedded = pkgsCross.arm-embedded.buildPackages.gcc;
     binutils-arm-embedded = pkgsCross.arm-embedded.buildPackages.binutils;
