From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mupdf: 1.27.2 -> 1.28.5
Date: Mon, 12 Oct 2026 19:31:18 +0000
Message-ID: <573327.patch.3b07790569dc@nixpkgs.nixlore.dev>
In-Reply-To: <573327@nixpkgs.nixlore.dev>
References: <573327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573327/commits/3b07790569dc0fadf31fe72810be8956a79e2978
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mu/mupdf/fix-darwin-system-deps.patch      | 18 +++++++++++-------
 pkgs/by-name/mu/mupdf/package.nix              |  5 +++--
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mu/mupdf/fix-darwin-system-deps.patch b/pkgs/by-name/mu/mupdf/fix-darwin-system-deps.patch
index 93c872e56be1..6a2716558392 100644
--- a/pkgs/by-name/mu/mupdf/fix-darwin-system-deps.patch
+++ b/pkgs/by-name/mu/mupdf/fix-darwin-system-deps.patch
@@ -1,8 +1,6 @@
-diff --git a/Makefile b/Makefile
-index a16a69968..aa741b037 100644
 --- a/Makefile
 +++ b/Makefile
-@@ -454,8 +454,10 @@ install-libs: libs install-headers
+@@ -491,8 +491,10 @@ install-libs: libs install-headers
  ifeq ($(shared),yes)
  	install -m $(SO_INSTALL_MODE) $(OUT)/libmupdf.$(SO)$(SO_VERSION) $(DESTDIR)$(libdir)/libmupdf.$(SO)$(SO_VERSION)
    ifneq ($(OS),OpenBSD)
@@ -15,11 +13,9 @@ index a16a69968..aa741b037 100644
    endif
  else
  	install -m 644 $(MUPDF_LIB) $(DESTDIR)$(libdir)
-diff --git a/Makerules b/Makerules
-index ba4df2189..8eb62622a 100644
 --- a/Makerules
 +++ b/Makerules
-@@ -212,101 +212,82 @@ ifneq "$(CLUSTER)" ""
+@@ -220,105 +220,86 @@ ifneq "$(CLUSTER)" ""
    CFLAGS += -DCLUSTER
  endif
  
@@ -93,6 +89,10 @@ index ba4df2189..8eb62622a 100644
 -    SYS_BROTLI_CFLAGS := $(shell pkg-config --cflags libbrotlidec libbrotlienc)
 -    SYS_BROTLI_LIBS := $(shell pkg-config --libs libbrotlidec libbrotlienc)
 -  endif
+-  ifeq ($(shell pkg-config --exists libcmark-gfm && echo yes),yes)
+-    SYS_CMARK_GFM_CFLAGS := $(shell pkg-config --cflags libcmark-gfm)
+-    SYS_CMARK_GFM_LIBS := $(shell pkg-config --libs libcmark-gfm)
+-  endif
 +ifeq ($(shell pkg-config --exists 'freetype2 >= 18.3.12' && echo yes),yes)
 +  SYS_FREETYPE_CFLAGS := $(shell pkg-config --cflags freetype2)
 +  SYS_FREETYPE_LIBS := $(shell pkg-config --libs freetype2)
@@ -125,6 +125,10 @@ index ba4df2189..8eb62622a 100644
 +  SYS_BROTLI_CFLAGS := $(shell pkg-config --cflags libbrotlidec libbrotlienc)
 +  SYS_BROTLI_LIBS := $(shell pkg-config --libs libbrotlidec libbrotlienc)
 +endif
++ifeq ($(shell pkg-config --exists libcmark-gfm && echo yes),yes)
++  SYS_CMARK_GFM_CFLAGS := $(shell pkg-config --cflags libcmark-gfm)
++  SYS_CMARK_GFM_LIBS := $(shell pkg-config --libs libcmark-gfm)
++endif
  
 -  HAVE_SYS_LEPTONICA := $(shell pkg-config --exists 'lept >= 1.7.4' && echo yes)
 -  ifeq ($(HAVE_SYS_LEPTONICA),yes)
@@ -189,7 +193,7 @@ index ba4df2189..8eb62622a 100644
    ifeq ($(HAVE_GLUT),)
      HAVE_GLUT := $(shell pkg-config --exists gl x11 xrandr && echo yes)
    endif
-@@ -321,29 +302,28 @@ else
+@@ -333,29 +314,28 @@ else
        SYS_GLUT_LIBS := -lglut
      endif
    endif
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index b2a097ef2b8f..636532be722f 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -62,12 +62,12 @@ let
   });
 in
 stdenv.mkDerivation rec {
-  version = "1.27.2";
+  version = "1.28.5";
   pname = "mupdf";
 
   src = fetchurl {
     url = "https://mupdf.com/downloads/archive/${pname}-${version}-source.tar.gz";
-    hash = "sha256-VThnsTUwPcTCWrZ8XyNNjpAKDjbmboSE2ZrcBf4ehzc=";
+    hash = "sha256-mKXBDNogw5ks33b/ayoRScMr15zHltP3AyMLEYW36TQ=";
   };
 
   patches = [
@@ -116,6 +116,7 @@ stdenv.mkDerivation rec {
     (python3.pythonOnBuildForHost.withPackages (ps: [
       ps.setuptools
       ps.clang
+      ps.pipcl
     ]))
   ]
   ++ lib.optionals enablePython [
