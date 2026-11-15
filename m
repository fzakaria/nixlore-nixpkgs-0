From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xpdf: migrate to by-name
Date: Sun, 15 Nov 2026 15:31:35 +0000
Message-ID: <588634.patch.cd33cd744842@nixpkgs.nixlore.dev>
In-Reply-To: <588634@nixpkgs.nixlore.dev>
References: <588634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588634/commits/cd33cd7448423c9f1381b53450a6b59739119632
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xpdf/default.nix | 103 ------------------------
 pkgs/by-name/xp/xpdf/package.nix        | 101 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 101 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/applications/misc/xpdf/default.nix
 create mode 100644 pkgs/by-name/xp/xpdf/package.nix

diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
deleted file mode 100644
index b9d25028c529..000000000000
--- a/pkgs/applications/misc/xpdf/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  enableGUI ? true,
-  enablePDFtoPPM ? true,
-  enablePrinting ? true,
-  lib,
-  stdenv,
-  fetchzip,
-  cmake,
-  makeDesktopItem,
-  copyDesktopItems,
-  zlib,
-  libpng,
-  cups ? null,
-  freetype ? null,
-  qtbase ? null,
-  qtsvg ? null,
-  wrapQtAppsHook,
-}:
-
-assert enableGUI -> qtbase != null && qtsvg != null && freetype != null;
-assert enablePDFtoPPM -> freetype != null;
-assert enablePrinting -> cups != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xpdf";
-  version = "4.06";
-
-  src = fetchzip {
-    urls = [
-      "https://dl.xpdfreader.com/xpdf-${finalAttrs.version}.tar.gz"
-      "https://dl.xpdfreader.com/old/xpdf-${finalAttrs.version}.tar.gz"
-    ];
-    hash = "sha256-n8Qeb1OKELzkjK+wqWlKbjt2XVX/+6hfbbFvw3EzS1w=";
-  };
-
-  # Fix "No known features for CXX compiler", see
-  # https://cmake.org/pipermail/cmake/2016-December/064733.html and the note at
-  # https://cmake.org/cmake/help/v3.10/command/cmake_minimum_required.html
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace CMakeLists.txt --replace \
-        'cmake_minimum_required(VERSION 2.8.12)' 'cmake_minimum_required(VERSION 3.1.0)'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    copyDesktopItems
-  ]
-  ++ lib.optional enableGUI wrapQtAppsHook;
-
-  cmakeFlags = [
-    "-DSYSTEM_XPDFRC=/etc/xpdfrc"
-    "-DA4_PAPER=ON"
-    "-DOPI_SUPPORT=ON"
-  ]
-  ++ lib.optional (!enablePrinting) "-DXPDFWIDGET_PRINTING=OFF";
-
-  buildInputs = [
-    zlib
-    libpng
-  ]
-  ++ lib.optional enableGUI qtbase
-  ++ lib.optional enablePrinting cups
-  ++ lib.optional enablePDFtoPPM freetype;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "xpdf";
-      desktopName = "Xpdf";
-      comment = "Views Adobe PDF files";
-      icon = "xpdf";
-      exec = "xpdf %f";
-      categories = [ "Office" ];
-    })
-  ];
-
-  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    install -Dm644 $src/xpdf-qt/xpdf-icon.svg $out/share/pixmaps/xpdf.svg
-  '';
-
-  meta = {
-    homepage = "https://www.xpdfreader.com";
-    description = "Viewer for Portable Document Format (PDF) files";
-    longDescription = ''
-      XPDF includes multiple tools for viewing and processing PDF files.
-        xpdf:      PDF viewer (with Graphical Interface)
-        pdftotext: converts PDF to text
-        pdftops:   converts PDF to PostScript
-        pdftoppm:  converts PDF pages to netpbm (PPM/PGM/PBM) image files
-        pdftopng:  converts PDF pages to PNG image files
-        pdftohtml: converts PDF to HTML
-        pdfinfo:   extracts PDF metadata
-        pdfimages: extracts raw images from PDF files
-        pdffonts:  lists fonts used in PDF files
-        pdfdetach: extracts attached files from PDF files
-    '';
-    license = with lib.licenses; [
-      gpl2Only
-      gpl3Only
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ sikmir ];
-  };
-})
diff --git a/pkgs/by-name/xp/xpdf/package.nix b/pkgs/by-name/xp/xpdf/package.nix
new file mode 100644
index 000000000000..be4d17b0e238
--- /dev/null
+++ b/pkgs/by-name/xp/xpdf/package.nix
@@ -0,0 +1,101 @@
+{
+  enableGUI ? true,
+  enablePDFtoPPM ? true,
+  enablePrinting ? true,
+  lib,
+  stdenv,
+  fetchzip,
+  cmake,
+  makeDesktopItem,
+  copyDesktopItems,
+  zlib,
+  libpng,
+  cups ? null,
+  freetype ? null,
+  qt6Packages,
+}:
+
+assert enableGUI -> qt6Packages.qtbase != null && qt6Packages.qtsvg != null && freetype != null;
+assert enablePDFtoPPM -> freetype != null;
+assert enablePrinting -> cups != null;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xpdf";
+  version = "4.06";
+
+  src = fetchzip {
+    urls = [
+      "https://dl.xpdfreader.com/xpdf-${finalAttrs.version}.tar.gz"
+      "https://dl.xpdfreader.com/old/xpdf-${finalAttrs.version}.tar.gz"
+    ];
+    hash = "sha256-n8Qeb1OKELzkjK+wqWlKbjt2XVX/+6hfbbFvw3EzS1w=";
+  };
+
+  # Fix "No known features for CXX compiler", see
+  # https://cmake.org/pipermail/cmake/2016-December/064733.html and the note at
+  # https://cmake.org/cmake/help/v3.10/command/cmake_minimum_required.html
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt --replace \
+        'cmake_minimum_required(VERSION 2.8.12)' 'cmake_minimum_required(VERSION 3.1.0)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+  ]
+  ++ lib.optional enableGUI qt6Packages.wrapQtAppsHook;
+
+  cmakeFlags = [
+    "-DSYSTEM_XPDFRC=/etc/xpdfrc"
+    "-DA4_PAPER=ON"
+    "-DOPI_SUPPORT=ON"
+  ]
+  ++ lib.optional (!enablePrinting) "-DXPDFWIDGET_PRINTING=OFF";
+
+  buildInputs = [
+    zlib
+    libpng
+  ]
+  ++ lib.optional enableGUI qt6Packages.qtbase
+  ++ lib.optional enablePrinting cups
+  ++ lib.optional enablePDFtoPPM freetype;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "xpdf";
+      desktopName = "Xpdf";
+      comment = "Views Adobe PDF files";
+      icon = "xpdf";
+      exec = "xpdf %f";
+      categories = [ "Office" ];
+    })
+  ];
+
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    install -Dm644 $src/xpdf-qt/xpdf-icon.svg $out/share/pixmaps/xpdf.svg
+  '';
+
+  meta = {
+    homepage = "https://www.xpdfreader.com";
+    description = "Viewer for Portable Document Format (PDF) files";
+    longDescription = ''
+      XPDF includes multiple tools for viewing and processing PDF files.
+        xpdf:      PDF viewer (with Graphical Interface)
+        pdftotext: converts PDF to text
+        pdftops:   converts PDF to PostScript
+        pdftoppm:  converts PDF pages to netpbm (PPM/PGM/PBM) image files
+        pdftopng:  converts PDF pages to PNG image files
+        pdftohtml: converts PDF to HTML
+        pdfinfo:   extracts PDF metadata
+        pdfimages: extracts raw images from PDF files
+        pdffonts:  lists fonts used in PDF files
+        pdfdetach: extracts attached files from PDF files
+    '';
+    license = with lib.licenses; [
+      gpl2Only
+      gpl3Only
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sikmir ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f9932bb2043..f42a53bf9c1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8982,8 +8982,6 @@ with pkgs;
     gbmSupport = true;
   };
 
-  xpdf = qt6.callPackage ../applications/misc/xpdf { };
-
   xmobar = haskellPackages.xmobar.bin;
 
   xmonad-with-packages = callPackage ../applications/window-managers/xmonad/wrapper.nix {
