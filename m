From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxpdf: migrate to by-name
Date: Sun, 15 Nov 2026 15:31:34 +0000
Message-ID: <588634.patch.fb5a1496398d@nixpkgs.nixlore.dev>
In-Reply-To: <588634@nixpkgs.nixlore.dev>
References: <588634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588634/commits/fb5a1496398df4d935dd26d442fa39cea03d122c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xpdf/libxpdf.nix       | 61 ---------------
 pkgs/applications/misc/xpdf/libxpdf.patch     | 45 -----------
 .../misc/xpdf/xpdf-3.02-protection.patch      | 74 -------------------
 pkgs/by-name/li/libxpdf/libxpdf.patch         | 45 +++++++++++
 pkgs/by-name/li/libxpdf/package.nix           | 61 +++++++++++++++
 .../li/libxpdf/xpdf-3.02-protection.patch     | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 180 insertions(+), 182 deletions(-)
 delete mode 100644 pkgs/applications/misc/xpdf/libxpdf.nix
 delete mode 100644 pkgs/applications/misc/xpdf/libxpdf.patch
 delete mode 100644 pkgs/applications/misc/xpdf/xpdf-3.02-protection.patch
 create mode 100644 pkgs/by-name/li/libxpdf/libxpdf.patch
 create mode 100644 pkgs/by-name/li/libxpdf/package.nix
 create mode 100644 pkgs/by-name/li/libxpdf/xpdf-3.02-protection.patch

diff --git a/pkgs/applications/misc/xpdf/libxpdf.nix b/pkgs/applications/misc/xpdf/libxpdf.nix
deleted file mode 100644
index 42e93c79eb47..000000000000
--- a/pkgs/applications/misc/xpdf/libxpdf.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation {
-  pname = "libxpdf";
-  version = "3.02pl5";
-
-  src = fetchurl {
-    url = "https://dl.xpdfreader.com/old/xpdf-3.02.tar.gz";
-    sha256 = "000zq4ddbwyxiki4vdwpmxbnw5n9hsg9hvwra2p33hslyib7sfmk";
-  };
-
-  patches = [
-    (fetchurl {
-      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl1.patch";
-      sha256 = "1wxv9l0d2kkwi961ihpdwi75whdvk7cgqxkbfym8cjj11fq17xjq";
-    })
-    (fetchurl {
-      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl2.patch";
-      sha256 = "1nfrgsh9xj0vryd8h65myzd94bjz117y89gq0hzji9dqn23xihfi";
-    })
-    (fetchurl {
-      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl3.patch";
-      sha256 = "0jskkv8x6dqr9zj4azaglas8cziwqqrkbbnzrpm2kzrvsbxyhk2r";
-    })
-    (fetchurl {
-      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl4.patch";
-      sha256 = "1c48h7aizx0ngmzlzw0mpja1w8vqyy3pg62hyxp7c60k86al715h";
-    })
-    (fetchurl {
-      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl5.patch";
-      sha256 = "1fki66pw56yr6aw38f6amrx7wxwcxbx4704pjqq7pqqr784b7z4j";
-    })
-    ./xpdf-3.02-protection.patch
-    ./libxpdf.patch
-  ];
-
-  installPhase = ''
-    mkdir -p $out/lib/goo
-    mkdir -p $out/lib/fofi
-    mkdir -p $out/lib/xpdf
-    mkdir -p $out/include
-
-    cp -v goo/libGoo.a $out/lib/goo
-    cp -v fofi/libfofi.a $out/lib/fofi
-    cp -v xpdf/libxpdf.a $out/lib/xpdf
-
-    cp -v *.h $out/include
-    cp -v goo/*.h $out/include
-    cp -v fofi/*.h $out/include
-    cp -v xpdf/*.h $out/include
-  '';
-
-  meta = {
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2Only;
-  };
-}
diff --git a/pkgs/applications/misc/xpdf/libxpdf.patch b/pkgs/applications/misc/xpdf/libxpdf.patch
deleted file mode 100644
index 606da76c7293..000000000000
--- a/pkgs/applications/misc/xpdf/libxpdf.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff -rc xpdf-3.02/xpdf/Makefile.in xpdf-3.02-new/xpdf/Makefile.in
-*** xpdf-3.02/xpdf/Makefile.in	2007-02-27 23:05:52.000000000 +0100
---- xpdf-3.02-new/xpdf/Makefile.in	2010-08-25 14:54:14.000000000 +0200
-***************
-*** 110,116 ****
-  	pdffonts$(EXE) pdftoppm$(EXE) pdfimages$(EXE)
-  
-  all-no-x: pdftops$(EXE) pdftotext$(EXE) pdfinfo$(EXE) pdffonts$(EXE) \
-! 	pdfimages$(EXE)
-  
-  #------------------------------------------------------------------------
-  
---- 110,116 ----
-  	pdffonts$(EXE) pdftoppm$(EXE) pdfimages$(EXE)
-  
-  all-no-x: pdftops$(EXE) pdftotext$(EXE) pdfinfo$(EXE) pdffonts$(EXE) \
-! 	pdfimages$(EXE) libxpdf.a
-  
-  #------------------------------------------------------------------------
-  
-***************
-*** 248,253 ****
---- 248,269 ----
-  
-  #------------------------------------------------------------------------
-  
-+ PDFTOEPDF_OBJS = \
-+         Array.o BuiltinFont.o BuiltinFontTables.o CMap.o \
-+         Catalog.o CharCodeToUnicode.o Decrypt.o Dict.o Error.o \
-+         FontEncodingTables.o Gfx.o GfxFont.o GfxState.o \
-+         GlobalParams.o JArithmeticDecoder.o JBIG2Stream.o JPXStream.o Lexer.o Link.o \
-+         NameToCharCode.o Object.o OutputDev.o Outline.o PDFDoc.o Page.o \
-+         Parser.o PDFDocEncoding.o Stream.o UnicodeMap.o XRef.o Function.o \
-+         PSTokenizer.o UnicodeTypeTable.o
-+ 
-+ libxpdf.a: $(PDFTOEPDF_OBJS)
-+ 	rm -f $@
-+ 	$(AR) $(ARFLAGS) $@ *.o
-+ 	ranlib $@
-+ 
-+ #------------------------------------------------------------------------
-+ 
-  depend:
-  	$(CXX) $(CXXFLAGS) -MM $(CXX_SRC) >Makefile.dep
-  
diff --git a/pkgs/applications/misc/xpdf/xpdf-3.02-protection.patch b/pkgs/applications/misc/xpdf/xpdf-3.02-protection.patch
deleted file mode 100644
index 598fc6dbd073..000000000000
--- a/pkgs/applications/misc/xpdf/xpdf-3.02-protection.patch
+++ /dev/null
@@ -1,74 +0,0 @@
-diff -C 3 -r orig/xpdf/pdfimages.cc xpdf-3.02/xpdf/pdfimages.cc
-*** orig/xpdf/pdfimages.cc	2007-02-27 23:05:52.000000000 +0100
---- xpdf-3.02/xpdf/pdfimages.cc	2007-10-31 20:17:22.601449943 +0100
-***************
-*** 118,130 ****
-      goto err1;
-    }
-  
--   // check for copy permission
--   if (!doc->okToCopy()) {
--     error(-1, "Copying of images from this document is not allowed.");
--     exitCode = 3;
--     goto err1;
--   }
-- 
-    // get page range
-    if (firstPage < 1)
-      firstPage = 1;
---- 118,123 ----
-diff -C 3 -r orig/xpdf/pdftotext.cc xpdf-3.02/xpdf/pdftotext.cc
-*** orig/xpdf/pdftotext.cc	2007-02-27 23:05:52.000000000 +0100
---- xpdf-3.02/xpdf/pdftotext.cc	2007-10-31 20:17:34.392224196 +0100
-***************
-*** 160,172 ****
-      goto err2;
-    }
-  
--   // check for copy permission
--   if (!doc->okToCopy()) {
--     error(-1, "Copying of text from this document is not allowed.");
--     exitCode = 3;
--     goto err2;
--   }
-- 
-    // construct text file name
-    if (argc == 3) {
-      textFileName = new GString(argv[2]);
---- 160,165 ----
-diff -C 3 -r orig/xpdf/XPDFCore.cc xpdf-3.02/xpdf/XPDFCore.cc
-*** orig/xpdf/XPDFCore.cc	2007-02-27 23:05:52.000000000 +0100
---- xpdf-3.02/xpdf/XPDFCore.cc	2007-10-31 20:18:05.370494431 +0100
-***************
-*** 384,394 ****
-  #ifndef NO_TEXT_SELECT
-        if (selectULX != selectLRX &&
-  	  selectULY != selectLRY) {
-! 	if (doc->okToCopy()) {
-! 	  copySelection();
-! 	} else {
-! 	  error(-1, "Copying of text from this document is not allowed.");
-! 	}
-        }
-  #endif
-      }
---- 384,390 ----
-  #ifndef NO_TEXT_SELECT
-        if (selectULX != selectLRX &&
-  	  selectULY != selectLRY) {
-! 	copySelection();
-        }
-  #endif
-      }
-***************
-*** 407,415 ****
-    int pg;
-    double ulx, uly, lrx, lry;
-  
--   if (!doc->okToCopy()) {
--     return;
--   }
-    if (getSelection(&pg, &ulx, &uly, &lrx, &lry)) {
-      //~ for multithreading: need a mutex here
-      if (currentSelection) {
---- 403,408 ----
diff --git a/pkgs/by-name/li/libxpdf/libxpdf.patch b/pkgs/by-name/li/libxpdf/libxpdf.patch
new file mode 100644
index 000000000000..606da76c7293
--- /dev/null
+++ b/pkgs/by-name/li/libxpdf/libxpdf.patch
@@ -0,0 +1,45 @@
+diff -rc xpdf-3.02/xpdf/Makefile.in xpdf-3.02-new/xpdf/Makefile.in
+*** xpdf-3.02/xpdf/Makefile.in	2007-02-27 23:05:52.000000000 +0100
+--- xpdf-3.02-new/xpdf/Makefile.in	2010-08-25 14:54:14.000000000 +0200
+***************
+*** 110,116 ****
+  	pdffonts$(EXE) pdftoppm$(EXE) pdfimages$(EXE)
+  
+  all-no-x: pdftops$(EXE) pdftotext$(EXE) pdfinfo$(EXE) pdffonts$(EXE) \
+! 	pdfimages$(EXE)
+  
+  #------------------------------------------------------------------------
+  
+--- 110,116 ----
+  	pdffonts$(EXE) pdftoppm$(EXE) pdfimages$(EXE)
+  
+  all-no-x: pdftops$(EXE) pdftotext$(EXE) pdfinfo$(EXE) pdffonts$(EXE) \
+! 	pdfimages$(EXE) libxpdf.a
+  
+  #------------------------------------------------------------------------
+  
+***************
+*** 248,253 ****
+--- 248,269 ----
+  
+  #------------------------------------------------------------------------
+  
++ PDFTOEPDF_OBJS = \
++         Array.o BuiltinFont.o BuiltinFontTables.o CMap.o \
++         Catalog.o CharCodeToUnicode.o Decrypt.o Dict.o Error.o \
++         FontEncodingTables.o Gfx.o GfxFont.o GfxState.o \
++         GlobalParams.o JArithmeticDecoder.o JBIG2Stream.o JPXStream.o Lexer.o Link.o \
++         NameToCharCode.o Object.o OutputDev.o Outline.o PDFDoc.o Page.o \
++         Parser.o PDFDocEncoding.o Stream.o UnicodeMap.o XRef.o Function.o \
++         PSTokenizer.o UnicodeTypeTable.o
++ 
++ libxpdf.a: $(PDFTOEPDF_OBJS)
++ 	rm -f $@
++ 	$(AR) $(ARFLAGS) $@ *.o
++ 	ranlib $@
++ 
++ #------------------------------------------------------------------------
++ 
+  depend:
+  	$(CXX) $(CXXFLAGS) -MM $(CXX_SRC) >Makefile.dep
+  
diff --git a/pkgs/by-name/li/libxpdf/package.nix b/pkgs/by-name/li/libxpdf/package.nix
new file mode 100644
index 000000000000..42e93c79eb47
--- /dev/null
+++ b/pkgs/by-name/li/libxpdf/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "libxpdf";
+  version = "3.02pl5";
+
+  src = fetchurl {
+    url = "https://dl.xpdfreader.com/old/xpdf-3.02.tar.gz";
+    sha256 = "000zq4ddbwyxiki4vdwpmxbnw5n9hsg9hvwra2p33hslyib7sfmk";
+  };
+
+  patches = [
+    (fetchurl {
+      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl1.patch";
+      sha256 = "1wxv9l0d2kkwi961ihpdwi75whdvk7cgqxkbfym8cjj11fq17xjq";
+    })
+    (fetchurl {
+      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl2.patch";
+      sha256 = "1nfrgsh9xj0vryd8h65myzd94bjz117y89gq0hzji9dqn23xihfi";
+    })
+    (fetchurl {
+      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl3.patch";
+      sha256 = "0jskkv8x6dqr9zj4azaglas8cziwqqrkbbnzrpm2kzrvsbxyhk2r";
+    })
+    (fetchurl {
+      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl4.patch";
+      sha256 = "1c48h7aizx0ngmzlzw0mpja1w8vqyy3pg62hyxp7c60k86al715h";
+    })
+    (fetchurl {
+      url = "https://dl.xpdfreader.com/old/xpdf-3.02pl5.patch";
+      sha256 = "1fki66pw56yr6aw38f6amrx7wxwcxbx4704pjqq7pqqr784b7z4j";
+    })
+    ./xpdf-3.02-protection.patch
+    ./libxpdf.patch
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib/goo
+    mkdir -p $out/lib/fofi
+    mkdir -p $out/lib/xpdf
+    mkdir -p $out/include
+
+    cp -v goo/libGoo.a $out/lib/goo
+    cp -v fofi/libfofi.a $out/lib/fofi
+    cp -v xpdf/libxpdf.a $out/lib/xpdf
+
+    cp -v *.h $out/include
+    cp -v goo/*.h $out/include
+    cp -v fofi/*.h $out/include
+    cp -v xpdf/*.h $out/include
+  '';
+
+  meta = {
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/by-name/li/libxpdf/xpdf-3.02-protection.patch b/pkgs/by-name/li/libxpdf/xpdf-3.02-protection.patch
new file mode 100644
index 000000000000..598fc6dbd073
--- /dev/null
+++ b/pkgs/by-name/li/libxpdf/xpdf-3.02-protection.patch
@@ -0,0 +1,74 @@
+diff -C 3 -r orig/xpdf/pdfimages.cc xpdf-3.02/xpdf/pdfimages.cc
+*** orig/xpdf/pdfimages.cc	2007-02-27 23:05:52.000000000 +0100
+--- xpdf-3.02/xpdf/pdfimages.cc	2007-10-31 20:17:22.601449943 +0100
+***************
+*** 118,130 ****
+      goto err1;
+    }
+  
+-   // check for copy permission
+-   if (!doc->okToCopy()) {
+-     error(-1, "Copying of images from this document is not allowed.");
+-     exitCode = 3;
+-     goto err1;
+-   }
+- 
+    // get page range
+    if (firstPage < 1)
+      firstPage = 1;
+--- 118,123 ----
+diff -C 3 -r orig/xpdf/pdftotext.cc xpdf-3.02/xpdf/pdftotext.cc
+*** orig/xpdf/pdftotext.cc	2007-02-27 23:05:52.000000000 +0100
+--- xpdf-3.02/xpdf/pdftotext.cc	2007-10-31 20:17:34.392224196 +0100
+***************
+*** 160,172 ****
+      goto err2;
+    }
+  
+-   // check for copy permission
+-   if (!doc->okToCopy()) {
+-     error(-1, "Copying of text from this document is not allowed.");
+-     exitCode = 3;
+-     goto err2;
+-   }
+- 
+    // construct text file name
+    if (argc == 3) {
+      textFileName = new GString(argv[2]);
+--- 160,165 ----
+diff -C 3 -r orig/xpdf/XPDFCore.cc xpdf-3.02/xpdf/XPDFCore.cc
+*** orig/xpdf/XPDFCore.cc	2007-02-27 23:05:52.000000000 +0100
+--- xpdf-3.02/xpdf/XPDFCore.cc	2007-10-31 20:18:05.370494431 +0100
+***************
+*** 384,394 ****
+  #ifndef NO_TEXT_SELECT
+        if (selectULX != selectLRX &&
+  	  selectULY != selectLRY) {
+! 	if (doc->okToCopy()) {
+! 	  copySelection();
+! 	} else {
+! 	  error(-1, "Copying of text from this document is not allowed.");
+! 	}
+        }
+  #endif
+      }
+--- 384,390 ----
+  #ifndef NO_TEXT_SELECT
+        if (selectULX != selectLRX &&
+  	  selectULY != selectLRY) {
+! 	copySelection();
+        }
+  #endif
+      }
+***************
+*** 407,415 ****
+    int pg;
+    double ulx, uly, lrx, lry;
+  
+-   if (!doc->okToCopy()) {
+-     return;
+-   }
+    if (getSelection(&pg, &ulx, &uly, &lrx, &lry)) {
+      //~ for multithreading: need a mutex here
+      if (currentSelection) {
+--- 403,408 ----
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a47584d91010..9f9932bb2043 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9003,8 +9003,6 @@ with pkgs;
     desktopSupport = "xfce4";
   };
 
-  libxpdf = callPackage ../applications/misc/xpdf/libxpdf.nix { };
-
   inherit (callPackage ../applications/misc/xppen { })
     xppen_3
     xppen_4
