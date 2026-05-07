From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ploticus: drop
Date: Thu, 07 May 2026 10:22:15 +0000
Message-ID: <517624.patch.e0bb9f144c75@nixpkgs.nixlore.dev>
In-Reply-To: <517624@nixpkgs.nixlore.dev>
References: <517624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517624/commits/e0bb9f144c75966cf084f722b0246b6f56c9cc30
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/ploticus/fix-zlib-file-type.patch      |  28 -----
 pkgs/by-name/pl/ploticus/package.nix          | 109 ------------------
 .../pl/ploticus/ploticus-install.patch        |  12 --
 .../by-name/pl/ploticus/set-prefabs-dir.patch |  11 --
 pkgs/by-name/pl/ploticus/use-gd-package.patch |  34 ------
 pkgs/top-level/aliases.nix                    |   1 +
 6 files changed, 1 insertion(+), 194 deletions(-)
 delete mode 100644 pkgs/by-name/pl/ploticus/fix-zlib-file-type.patch
 delete mode 100644 pkgs/by-name/pl/ploticus/package.nix
 delete mode 100644 pkgs/by-name/pl/ploticus/ploticus-install.patch
 delete mode 100644 pkgs/by-name/pl/ploticus/set-prefabs-dir.patch
 delete mode 100644 pkgs/by-name/pl/ploticus/use-gd-package.patch

diff --git a/pkgs/by-name/pl/ploticus/fix-zlib-file-type.patch b/pkgs/by-name/pl/ploticus/fix-zlib-file-type.patch
deleted file mode 100644
index 15a4d3e83c29..000000000000
--- a/pkgs/by-name/pl/ploticus/fix-zlib-file-type.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-Index: src/svg.c
-===================================================================
---- a/src/svg.c
-+++ b/src/svg.c
-@@ -676,9 +676,9 @@
- double x1, y1, x2, y2;
- {
- char *buf;
- #ifdef WZ
--  FILE *outfp;
-+  gzFile outfp;
- #endif
- 
- if (svg_style_in_prog) fprintf( svg_fp, "</g>");
- fprintf( svg_fp, "</g>\n" );   /* close default style */
-@@ -731,10 +731,10 @@
- 	svg_fp = fopen( svg_tmpfilename, "r" );
- 	if( svg_fp == NULL ) return( Eerr( 2487, "cannot reopen temp file", svg_tmpfilename ) );
- #ifdef WZ
- 	if( svg_compress ) {
--		if( svg_stdout ) outfp = (FILE *) gzdopen( 1, svg_compressmode );  /* stdout = 1 */
--		else outfp = (FILE *) gzopen( svg_filename, svg_compressmode );
-+		if( svg_stdout ) outfp = gzdopen( 1, svg_compressmode );  /* stdout = 1 */
-+		else outfp = gzopen( svg_filename, svg_compressmode );
- 		if( outfp == NULL ) return( Eerr( 2488, "cannot open output file", svg_filename ) );
- 		} 
- #endif
- 	buf = svg_style; /* reuse */
diff --git a/pkgs/by-name/pl/ploticus/package.nix b/pkgs/by-name/pl/ploticus/package.nix
deleted file mode 100644
index c197e67729dd..000000000000
--- a/pkgs/by-name/pl/ploticus/package.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zlib,
-  libx11,
-  libpng,
-  libjpeg,
-  gd,
-  freetype,
-  runCommand,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ploticus";
-  version = "2.42";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/ploticus/ploticus/${finalAttrs.version}/ploticus${
-      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
-    }_src.tar.gz";
-    hash = "sha256-PynkufQFIDqT7+yQDlgW2eG0OBghiB4kHAjKt91m4LA=";
-  };
-
-  patches = [
-    # Replace hardcoded FHS path with $out.
-    ./ploticus-install.patch
-
-    # Set the location of the PREFABS directory.
-    ./set-prefabs-dir.patch
-
-    # Use gd from Nixpkgs instead of the vendored one.
-    # This is required for non-ASCII fonts to work:
-    # https://ploticus.sourceforge.net/doc/fonts.html
-    ./use-gd-package.patch
-
-    # svg.c:752:26: error: passing argument 1 of 'gzclose' from incompatible pointer type []
-    #  752 |                 gzclose( outfp );
-    # note: expected 'gzFile' {aka 'struct gzFile_s *'} but argument is of type 'FILE *'
-    ./fix-zlib-file-type.patch
-  ];
-
-  buildInputs = [
-    zlib
-    libx11
-    libpng
-    gd
-    freetype
-    libjpeg
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  postPatch = ''
-    substituteInPlace src/pl.h --subst-var out
-  '';
-
-  preBuild = ''
-    cd src
-  '';
-
-  makeFlags = [ "CC:=$(CC)" ];
-
-  enableParallelBuilding = true;
-
-  preInstall = ''
-    mkdir -p "$out/bin"
-  '';
-
-  postInstall = ''
-    cd ..
-
-    # Install the “prefabs”.
-    mkdir -p "$out/share/ploticus/prefabs"
-    cp -rv prefabs/* "$out/share/ploticus/prefabs"
-
-    # Add aliases for backwards compatibility.
-    ln -s "pl" "$out/bin/ploticus"
-  '';
-
-  passthru.tests = {
-    prefab =
-      runCommand "ploticus-prefab-test"
-        {
-          nativeBuildInputs = [ finalAttrs.finalPackage ];
-        }
-        ''
-          # trivial test to see if the prefab path munging works
-          mkdir $out/
-          pl -prefab scat inlinedata="A 1 2" x=2 y=3 -png -o $out/out.png
-        '';
-  };
-
-  meta = {
-    description = "Non-interactive software package for producing plots and charts";
-    longDescription = ''
-      Ploticus is a free, GPL'd, non-interactive
-      software package for producing plots, charts, and graphics from
-      data.  Ploticus is good for automated or just-in-time graph
-      generation, handles date and time data nicely, and has basic
-      statistical capabilities.  It allows significant user control
-      over colors, styles, options and details.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ pSub ];
-    homepage = "https://ploticus.sourceforge.net/";
-    platforms = with lib.platforms; linux ++ darwin;
-  };
-})
diff --git a/pkgs/by-name/pl/ploticus/ploticus-install.patch b/pkgs/by-name/pl/ploticus/ploticus-install.patch
deleted file mode 100644
index 04edbc709d0a..000000000000
--- a/pkgs/by-name/pl/ploticus/ploticus-install.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- pl240src/src/Makefile	2008-01-15 21:05:14.000000000 +0100
-+++ pl240src/src/Makefile	2008-03-26 23:51:53.000000000 +0100
-@@ -131,7 +131,7 @@ ZFLAG = -DWZ
- 
- 
- #### If you do a "make install", where do you want the executable(s) to be moved to?
--INSTALLBIN = /usr/local/bin
-+INSTALLBIN = $(out)/bin
- 
- 
- #### For LOCALE support (non-roman alphabets & collation), uncomment the following..
-
diff --git a/pkgs/by-name/pl/ploticus/set-prefabs-dir.patch b/pkgs/by-name/pl/ploticus/set-prefabs-dir.patch
deleted file mode 100644
index 82871654fdea..000000000000
--- a/pkgs/by-name/pl/ploticus/set-prefabs-dir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/pl.h
-+++ b/src/pl.h
-@@ -8,7 +8,7 @@
- #include <stdlib.h>
- #include "plg.h"
- 
--#define PREFABS_DIR ""  	 /* INSTALLERS can set this to a valid pathname, so that users don't need to set PLOTICUS_PREFABS env var */
-+#define PREFABS_DIR "@out@/share/ploticus/prefabs"  	 /* INSTALLERS can set this to a valid pathname, so that users don't need to set PLOTICUS_PREFABS env var */
- 
- #define PLVERSION "2.42-May2013" /* see also the Copyright page, and page headers and footers */
- 
diff --git a/pkgs/by-name/pl/ploticus/use-gd-package.patch b/pkgs/by-name/pl/ploticus/use-gd-package.patch
deleted file mode 100644
index 9a72489ddaad..000000000000
--- a/pkgs/by-name/pl/ploticus/use-gd-package.patch
+++ /dev/null
@@ -1,34 +0,0 @@
---- a/src/Makefile
-+++ b/src/Makefile
-@@ -91,10 +91,10 @@
- 
- 
- ########### Option 1: use bundled GD16 (PNG only).  Requires libpng and zlib.
--exetarget: plpng 
--GD16LIBS = -lpng -lz
--GD16H =  -I/usr/local/include
--ZFLAG = -DWZ
-+# exetarget: plpng 
-+# GD16LIBS = -lpng -lz
-+# GD16H =  -I/usr/local/include
-+# ZFLAG = -DWZ
- ### These should remain commented unless your libs are not in usual places, then alter to suit...
- ### GD16LIBS = /home/scg/lib/libpng.a /home/scg/lib/libz.a
- ### GD16H = -I/home/scg/lib
-@@ -111,11 +111,11 @@
- 
- ########### Option 4: use your own GD resource with FreeType2 (ttf) fonts enabled.  
- ###########           Requires GD 1.84+, libpng, zlib, libjpeg and libfreetype
--# exetarget: plgd18 
--# GD18LIBS = -lgd -lpng -lz -ljpeg -lfreetype
--# GD18H = 
--# GDFREETYPE = -DGDFREETYPE
--# ZFLAG = -DWZ
-+exetarget: plgd18 
-+GD18LIBS = -lgd -lpng -lz -ljpeg -lfreetype
-+GD18H = 
-+GDFREETYPE = -DGDFREETYPE
-+ZFLAG = -DWZ
- 
- ########### Option 5: don't use GD at all.
- # exetarget: plnogd 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index de766a5981cd..9d9c58c3a779 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1677,6 +1677,7 @@ mapAliases {
   platformioPackages.platformio-core = platformio-core; # Added 2025-09-04
   plex-media-player = throw "'plex-media-player' has been discontinued, the new official client is available as 'plex-desktop'"; # Added 2025-05-28
   PlistCpp = throw "'PlistCpp' has been renamed to/replaced by 'plistcpp'"; # Converted to throw 2025-10-27
+  ploticus = throw "'ploticus' has been removed, as development / support is halted upstream"; # Added 2026-05-07
   pltScheme = throw "'pltScheme' has been renamed to/replaced by 'racket'"; # Converted to throw 2025-10-27
   plv8 = throw "'plv8' has been removed. Use 'postgresqlPackages.plv8' instead."; # Added 2025-07-19
   pn = throw "'pn' has been removed as upstream was archived in 2020"; # Added 2025-10-17
