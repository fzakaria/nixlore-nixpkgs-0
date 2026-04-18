From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zgv: fix build with gcc15; migrate to by-name
Date: Sat, 18 Apr 2026 18:35:33 +0000
Message-ID: <511204.patch.12e3dde80d2f@nixpkgs.nixlore.dev>
In-Reply-To: <511204@nixpkgs.nixlore.dev>
References: <511204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511204/commits/12e3dde80d2f86ffdcd8a3ae26f9b59b14747e78
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/zgv/add-include.patch            | 11 ---
 pkgs/applications/graphics/zgv/default.nix    | 61 ----------------
 pkgs/applications/graphics/zgv/switch.patch   | 14 ----
 pkgs/by-name/zg/zgv/add-include.patch         | 11 +++
 pkgs/by-name/zg/zgv/package.nix               | 71 +++++++++++++++++++
 pkgs/by-name/zg/zgv/switch.patch              | 14 ++++
 pkgs/top-level/all-packages.nix               |  8 ---
 7 files changed, 96 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/graphics/zgv/add-include.patch
 delete mode 100644 pkgs/applications/graphics/zgv/default.nix
 delete mode 100644 pkgs/applications/graphics/zgv/switch.patch
 create mode 100644 pkgs/by-name/zg/zgv/add-include.patch
 create mode 100644 pkgs/by-name/zg/zgv/package.nix
 create mode 100644 pkgs/by-name/zg/zgv/switch.patch

diff --git a/pkgs/applications/graphics/zgv/add-include.patch b/pkgs/applications/graphics/zgv/add-include.patch
deleted file mode 100644
index 2d6d1b90c960..000000000000
--- a/pkgs/applications/graphics/zgv/add-include.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/src/modesel.c b/src/modesel.c
---- src/modesel.c
-+++ src/modesel.c
-@@ -6,6 +6,7 @@
-  */
- 
- #include <stdio.h>
-+#include <stdlib.h>
- #include "zgv_io.h"
- #include "readnbkey.h"
- #include "modesel.h"
diff --git a/pkgs/applications/graphics/zgv/default.nix b/pkgs/applications/graphics/zgv/default.nix
deleted file mode 100644
index f0d662e0d4a7..000000000000
--- a/pkgs/applications/graphics/zgv/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  SDL,
-  SDL_image,
-  libjpeg,
-  libpng,
-  libtiff,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zgv";
-  version = "5.9";
-  src = fetchurl {
-    url = "https://www.svgalib.org/rus/zgv/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    sha256 = "1fk4i9x0cpnpn3llam0zy2pkmhlr2hy3iaxhxg07v9sizd4dircj";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    SDL
-    SDL_image
-    libjpeg
-    libpng
-    libtiff
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  makeFlags = [
-    "BACKEND=SDL"
-  ];
-
-  patches = [
-    ./add-include.patch
-    (fetchpatch {
-      url = "https://foss.aueb.gr/mirrors/linux/gentoo/media-gfx/zgv/files/zgv-5.9-libpng15.patch";
-      sha256 = "1blw9n04c28bnwcmcn64si4f5zpg42s8yn345js88fyzi9zm19xw";
-    })
-    ./switch.patch
-  ];
-
-  patchFlags = [ "-p0" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp src/zgv $out/bin
-  '';
-
-  meta = {
-    homepage = "http://www.svgalib.org/rus/zgv/";
-    description = "Picture viewer with a thumbnail-based selector";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "zgv";
-  };
-})
diff --git a/pkgs/applications/graphics/zgv/switch.patch b/pkgs/applications/graphics/zgv/switch.patch
deleted file mode 100644
index 0b5ad092d72d..000000000000
--- a/pkgs/applications/graphics/zgv/switch.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-GCC complains
-
-diff -ur src/zgv_io.c src/zgv_io.c
---- src/zgv_io.c	2005-01-20 15:07:46.000000000 -0800
-+++ src/zgv_io.c	2016-06-29 10:19:40.169897611 -0700
-@@ -645,7 +645,7 @@
-         case SDLK_INSERT:	return(RK_INSERT);
-         case SDLK_DELETE:	return(RK_DELETE);
-         case SDLK_RETURN:	return(RK_ENTER);
--        default:
-+        default: ;
-           /* stop complaints */
-         }
- 
diff --git a/pkgs/by-name/zg/zgv/add-include.patch b/pkgs/by-name/zg/zgv/add-include.patch
new file mode 100644
index 000000000000..2d6d1b90c960
--- /dev/null
+++ b/pkgs/by-name/zg/zgv/add-include.patch
@@ -0,0 +1,11 @@
+diff --git a/src/modesel.c b/src/modesel.c
+--- src/modesel.c
++++ src/modesel.c
+@@ -6,6 +6,7 @@
+  */
+ 
+ #include <stdio.h>
++#include <stdlib.h>
+ #include "zgv_io.h"
+ #include "readnbkey.h"
+ #include "modesel.h"
diff --git a/pkgs/by-name/zg/zgv/package.nix b/pkgs/by-name/zg/zgv/package.nix
new file mode 100644
index 000000000000..bc55d389deb1
--- /dev/null
+++ b/pkgs/by-name/zg/zgv/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  SDL_sixel,
+  SDL_image,
+  libjpeg,
+  libpng,
+  libtiff,
+}:
+
+let
+  # Enable terminal display. Note that it requires sixel graphics compatible
+  # terminals like mlterm or xterm -ti 340
+  SDL_image_sixel = SDL_image.override {
+    SDL = SDL_sixel;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zgv";
+  version = "5.9";
+  src = fetchurl {
+    url = "https://www.svgalib.org/rus/zgv/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    sha256 = "1fk4i9x0cpnpn3llam0zy2pkmhlr2hy3iaxhxg07v9sizd4dircj";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    SDL_sixel
+    SDL_image_sixel
+    libjpeg
+    libpng
+    libtiff
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  # gcc15
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
+  makeFlags = [
+    "BACKEND=SDL"
+  ];
+
+  patches = [
+    ./add-include.patch
+    (fetchpatch {
+      url = "https://foss.aueb.gr/mirrors/linux/gentoo/media-gfx/zgv/files/zgv-5.9-libpng15.patch";
+      sha256 = "1blw9n04c28bnwcmcn64si4f5zpg42s8yn345js88fyzi9zm19xw";
+    })
+    ./switch.patch
+  ];
+
+  patchFlags = [ "-p0" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp src/zgv $out/bin
+  '';
+
+  meta = {
+    homepage = "http://www.svgalib.org/rus/zgv/";
+    description = "Picture viewer with a thumbnail-based selector";
+    license = lib.licenses.gpl2;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "zgv";
+  };
+})
diff --git a/pkgs/by-name/zg/zgv/switch.patch b/pkgs/by-name/zg/zgv/switch.patch
new file mode 100644
index 000000000000..0b5ad092d72d
--- /dev/null
+++ b/pkgs/by-name/zg/zgv/switch.patch
@@ -0,0 +1,14 @@
+GCC complains
+
+diff -ur src/zgv_io.c src/zgv_io.c
+--- src/zgv_io.c	2005-01-20 15:07:46.000000000 -0800
++++ src/zgv_io.c	2016-06-29 10:19:40.169897611 -0700
+@@ -645,7 +645,7 @@
+         case SDLK_INSERT:	return(RK_INSERT);
+         case SDLK_DELETE:	return(RK_DELETE);
+         case SDLK_RETURN:	return(RK_ENTER);
+-        default:
++        default: ;
+           /* stop complaints */
+         }
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c6306892b86..4d1c9996c9a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11026,14 +11026,6 @@ with pkgs;
 
   zed-editor-fhs = zed-editor.fhs;
 
-  zgv = callPackage ../applications/graphics/zgv {
-    # Enable the below line for terminal display. Note
-    # that it requires sixel graphics compatible terminals like mlterm
-    # or xterm -ti 340
-    SDL = SDL_sixel;
-    SDL_image = SDL_image.override { SDL = SDL_sixel; };
-  };
-
   zynaddsubfx-fltk = zynaddsubfx.override {
     guiModule = "fltk";
   };
