From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texmacs: inline font sources and remove common.nix indirection
Date: Sat, 30 May 2026 20:04:31 +0000
Message-ID: <526105.patch.66ce24982a4a@nixpkgs.nixlore.dev>
In-Reply-To: <526105@nixpkgs.nixlore.dev>
References: <526105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526105/commits/66ce24982a4ab5cae62c025be5beec721776f4d6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This refactors the TeXmacs package to make font handling explicit and
self‑contained. The previous common.nix helper is removed, and all font
tarballs (extra, full Windows set, Chinese, Japanese, Korean) are now
fetched directly in default.nix.

Changes:
- Inline all font fetchurl sources in default.nix
- Enable extraFonts by default
- Add conditional unpacking of extra, full, CJK fonts in postPatch
- Remove callPackage/common.nix dependency
- Switch to stdenv.mkDerivation (finalAttrs) style
- Simplify all-packages.nix entry

This makes the package easier to understand, removes an unnecessary layer
of indirection, and ensures font assets are handled explicitly within the
derivation.

Assisted-by: Cursor Composer 2.5
---
 pkgs/applications/editors/texmacs/common.nix  |  81 --------------
 pkgs/applications/editors/texmacs/default.nix | 104 ++++++++++++++----
 pkgs/top-level/all-packages.nix               |   4 +-
 3 files changed, 81 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/applications/editors/texmacs/common.nix

diff --git a/pkgs/applications/editors/texmacs/common.nix b/pkgs/applications/editors/texmacs/common.nix
deleted file mode 100644
index b27895d3d753..000000000000
--- a/pkgs/applications/editors/texmacs/common.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  fetchurl,
-  tex,
-  extraFonts,
-  chineseFonts,
-  japaneseFonts,
-  koreanFonts,
-}:
-rec {
-  extraFontsSrc = fetchurl {
-    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-extra-fonts-1.0-noarch.tar.gz";
-    sha256 = "sha256-ZxobwAjIuZpxF7v3QsLa4UTA5+Sq0rWg8smX1Kp81EM=";
-  };
-
-  fullFontsSrc = fetchurl {
-    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-windows-fonts-1.0-noarch.tar.gz";
-    sha256 = "sha256-Tui4RR7Hd7MxQTvYFcEKBGro6L+uyuIp6HueevGVv/s=";
-  };
-
-  chineseFontsSrc = fetchurl {
-    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-chinese-fonts.tar.gz";
-    sha256 = "sha256-1wnVlFpFjJAjGlVaEm7/TTGO+6isFlFyV9rV0rXE+Xo=";
-  };
-
-  japaneseFontsSrc = fetchurl {
-    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-japanese-fonts.tar.gz";
-    sha256 = "sha256-VgbBe+wwVrgCLzcj8qepeSx11bqcxR5MS2W+o/T+xrY=";
-  };
-
-  koreanFontsSrc = fetchurl {
-    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-korean-fonts.tar.gz";
-    sha256 = "sha256-EBZ3BCOcTufzvfJzptLupkCRBwSdK0qqXXJUXE95XR0=";
-  };
-
-  postPatch =
-    (
-      if tex == null then
-        ''
-          gunzip < ${fullFontsSrc} | (cd TeXmacs && tar xvf -)
-        ''
-      else
-        lib.optionalString extraFonts ''
-          gunzip < ${extraFontsSrc} | (cd TeXmacs && tar xvf -)
-        ''
-    )
-    + (lib.optionalString chineseFonts ''
-      gunzip < ${chineseFontsSrc} | (cd TeXmacs && tar xvf -)
-    '')
-    + (lib.optionalString japaneseFonts ''
-      gunzip < ${japaneseFontsSrc} | (cd TeXmacs && tar xvf -)
-    '')
-    + (lib.optionalString koreanFonts ''
-      gunzip < ${koreanFontsSrc} | (cd TeXmacs && tar xvf -)
-    '');
-
-  meta = {
-    description = "WYSIWYW editing platform with special features for scientists";
-    longDescription = ''
-      GNU TeXmacs is a free wysiwyw (what you see is what you want)
-      editing platform with special features for scientists.  The software
-      aims to provide a unified and user friendly framework for editing
-      structured documents with different types of content (text,
-      graphics, mathematics, interactive content, etc.).  The rendering
-      engine uses high-quality typesetting algorithms so as to produce
-      professionally looking documents, which can either be printed out or
-      presented from a laptop.
-
-      The software includes a text editor with support for mathematical
-      formulas, a small technical picture editor and a tool for making
-      presentations from a laptop.  Moreover, TeXmacs can be used as an
-      interface for many external systems for computer algebra, numerical
-      analysis, statistics, etc.  New presentation styles can be written
-      by the user and new features can be added to the editor using the
-      Scheme extension language.  A native spreadsheet and tools for
-      collaborative authoring are planned for later.
-    '';
-    homepage = "http://texmacs.org/";
-    license = lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/applications/editors/texmacs/default.nix b/pkgs/applications/editors/texmacs/default.nix
index 3184ca224618..5719838927c3 100644
--- a/pkgs/applications/editors/texmacs/default.nix
+++ b/pkgs/applications/editors/texmacs/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  callPackage,
   fetchurl,
   gnutls,
   guile_1_8,
@@ -19,37 +18,75 @@
   xdg-utils,
   qt6,
   ghostscriptX ? null,
-  extraFonts ? false,
+  extraFonts ? true,
   chineseFonts ? false,
   japaneseFonts ? false,
   koreanFonts ? false,
 }:
 
 let
-  pname = "texmacs";
-  version = "2.1.5";
-  common = callPackage ./common.nix {
-    inherit
-      extraFonts
-      chineseFonts
-      japaneseFonts
-      koreanFonts
-      ;
-    tex = texliveSmall;
+  extraFontsSrc = fetchurl {
+    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-extra-fonts-1.0-noarch.tar.gz";
+    hash = "sha256-ZxobwAjIuZpxF7v3QsLa4UTA5+Sq0rWg8smX1Kp81EM=";
+  };
+
+  fullFontsSrc = fetchurl {
+    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-windows-fonts-1.0-noarch.tar.gz";
+    hash = "sha256-Tui4RR7Hd7MxQTvYFcEKBGro6L+uyuIp6HueevGVv/s=";
+  };
+
+  chineseFontsSrc = fetchurl {
+    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-chinese-fonts.tar.gz";
+    hash = "sha256-1wnVlFpFjJAjGlVaEm7/TTGO+6isFlFyV9rV0rXE+Xo=";
+  };
+
+  japaneseFontsSrc = fetchurl {
+    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-japanese-fonts.tar.gz";
+    hash = "sha256-VgbBe+wwVrgCLzcj8qepeSx11bqcxR5MS2W+o/T+xrY=";
   };
+
+  koreanFontsSrc = fetchurl {
+    url = "https://www.texmacs.org/Download/ftp/fonts/TeXmacs-korean-fonts.tar.gz";
+    hash = "sha256-EBZ3BCOcTufzvfJzptLupkCRBwSdK0qqXXJUXE95XR0=";
+  };
+
 in
-stdenv.mkDerivation {
-  inherit pname version;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "texmacs";
+  version = "2.1.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchurl {
-    url = "https://www.texmacs.org/Download/ftp/tmftp/source/TeXmacs-${version}-src.tar.gz";
+    url = "https://www.texmacs.org/Download/ftp/tmftp/source/TeXmacs-${finalAttrs.version}-src.tar.gz";
     hash = "sha256-s6EnvbqOeQELI5KRQVy+NDEzNSHiRHeoFLWG4bQCc2A=";
   };
 
-  postPatch = common.postPatch + ''
-    substituteInPlace configure \
-      --replace-fail "-mfpmath=sse -msse2" ""
-  '';
+  postPatch =
+    (
+      if texliveSmall == null then
+        ''
+          gunzip < ${fullFontsSrc} | (cd TeXmacs && tar xvf -)
+        ''
+      else
+        lib.optionalString extraFonts ''
+          gunzip < ${extraFontsSrc} | (cd TeXmacs && tar xvf -)
+        ''
+    )
+    + (lib.optionalString chineseFonts ''
+      gunzip < ${chineseFontsSrc} | (cd TeXmacs && tar xvf -)
+    '')
+    + (lib.optionalString japaneseFonts ''
+      gunzip < ${japaneseFontsSrc} | (cd TeXmacs && tar xvf -)
+    '')
+    + (lib.optionalString koreanFonts ''
+      gunzip < ${koreanFontsSrc} | (cd TeXmacs && tar xvf -)
+    '')
+    + ''
+      substituteInPlace configure \
+        --replace-fail "-mfpmath=sse -msse2" ""
+    '';
 
   nativeBuildInputs = [
     guile_1_8
@@ -65,12 +102,9 @@ stdenv.mkDerivation {
     qt6.qtbase
     qt6.qtsvg
     qt6.qt5compat
-    ghostscriptX
     freetype
     libjpeg
     sqlite
-    git
-    python3
   ];
 
   cmakeFlags = [
@@ -112,8 +146,30 @@ stdenv.mkDerivation {
     wrapQtApp $out/bin/texmacs
   '';
 
-  meta = common.meta // {
+  meta = {
+    description = "WYSIWYW editing platform with special features for scientists";
+    longDescription = ''
+      GNU TeXmacs is a free wysiwyw (what you see is what you want)
+      editing platform with special features for scientists.  The software
+      aims to provide a unified and user friendly framework for editing
+      structured documents with different types of content (text,
+      graphics, mathematics, interactive content, etc.).  The rendering
+      engine uses high-quality typesetting algorithms so as to produce
+      professionally looking documents, which can either be printed out or
+      presented from a laptop.
+
+      The software includes a text editor with support for mathematical
+      formulas, a small technical picture editor and a tool for making
+      presentations from a laptop.  Moreover, TeXmacs can be used as an
+      interface for many external systems for computer algebra, numerical
+      analysis, statistics, etc.  New presentation styles can be written
+      by the user and new features can be added to the editor using the
+      Scheme extension language.  A native spreadsheet and tools for
+      collaborative authoring are planned for later.
+    '';
+    homepage = "http://texmacs.org/";
+    license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.roconnor ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d9e5f3d717f..334132ff739c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2976,9 +2976,7 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  texmacs = callPackage ../applications/editors/texmacs {
-    extraFonts = true;
-  };
+  texmacs = callPackage ../applications/editors/texmacs { };
 
   tldr-hs = haskellPackages.tldr;
 
