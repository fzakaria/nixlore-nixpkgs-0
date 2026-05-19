From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freedink: add macOS app bundles
Date: Tue, 19 May 2026 20:37:08 +0000
Message-ID: <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
In-Reply-To: <522055@nixpkgs.nixlore.dev>
References: <522055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522055/commits/c3472d6674facf9209fd6cb244f234e577123565
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the GNU release archives so the packaged game data retains its shipped message catalogs and excludes source-control files. Add Darwin bundle generation and the build fixes needed for current SDL headers.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/fr/freedink/freedink.patch | 70 +++++++++++++++++++++
 pkgs/by-name/fr/freedink/package.nix    | 83 ++++++++-----------------
 2 files changed, 96 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/fr/freedink/freedink.patch

diff --git a/pkgs/by-name/fr/freedink/freedink.patch b/pkgs/by-name/fr/freedink/freedink.patch
new file mode 100644
index 000000000000..568f4f430ac1
--- /dev/null
+++ b/pkgs/by-name/fr/freedink/freedink.patch
@@ -0,0 +1,70 @@
+diff --git a/configure.ac b/configure.ac
+index 1c1c4e7..f3fa1fd 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -1,1 +1,1 @@
+-AC_PREREQ(2.61)
++AC_PREREQ(2.64)
+diff --git a/src/ImageLoader.cpp b/src/ImageLoader.cpp
+index 1c9d1db..e01bfde 100644
+--- a/src/ImageLoader.cpp
++++ b/src/ImageLoader.cpp
+@@ -1,1 +1,2 @@
++#include "../config.h"
+ #include "ImageLoader.h"
+diff --git a/src/IOGfxGLFuncs.cpp b/src/IOGfxGLFuncs.cpp
+index a1b6e1b..1ed2999 100644
+--- a/src/IOGfxGLFuncs.cpp
++++ b/src/IOGfxGLFuncs.cpp
+@@ -1,1 +1,2 @@
++#include "../config.h"
+ #include "IOGfxGLFuncs.h"
+diff --git a/src/IOGfxPrimitivesSW.cpp b/src/IOGfxPrimitivesSW.cpp
+index 6bd12e8..936362f 100644
+--- a/src/IOGfxPrimitivesSW.cpp
++++ b/src/IOGfxPrimitivesSW.cpp
+@@ -1,1 +1,2 @@
++#include "../config.h"
+ #include "SDL.h"
+diff --git a/src/IOGfxSurface.cpp b/src/IOGfxSurface.cpp
+index 87ce98a..76f48f1 100644
+--- a/src/IOGfxSurface.cpp
++++ b/src/IOGfxSurface.cpp
+@@ -1,1 +1,2 @@
++#include "../config.h"
+ #include "IOGfxSurface.h"
+diff --git a/src/IOGfxSurfaceSW.cpp b/src/IOGfxSurfaceSW.cpp
+index d4dd5ae..33f89b2 100644
+--- a/src/IOGfxSurfaceSW.cpp
++++ b/src/IOGfxSurfaceSW.cpp
+@@ -1,1 +1,2 @@
++#include "../config.h"
+ #include "IOGfxSurfaceSW.h"
+diff --git a/src/dinkc_console_renderer.cpp b/src/dinkc_console_renderer.cpp
+index 4d450df..0b7cbd5 100644
+--- a/src/dinkc_console_renderer.cpp
++++ b/src/dinkc_console_renderer.cpp
+@@ -1,1 +1,2 @@
++#include "../config.h"
+ #include "dinkc_console_renderer.h"
+diff --git a/src/gfx_fonts.cpp b/src/gfx_fonts.cpp
+index 46a1221..b7e29cd 100644
+--- a/src/gfx_fonts.cpp
++++ b/src/gfx_fonts.cpp
+@@ -294,7 +294,7 @@ void setup_font(TTF_Font *font)
+ {
+-  char *familyname = TTF_FontFaceFamilyName(font);
++  const char *familyname = TTF_FontFaceFamilyName(font);
+   if(familyname)
+     log_info("The family name of the face in the font is: %s", familyname);
+-  char *stylename = TTF_FontFaceStyleName(font);
++  const char *stylename = TTF_FontFaceStyleName(font);
+   if(stylename)
+     log_info("The name of the face in the font is: %s", stylename);
+diff --git a/src/input.cpp b/src/input.cpp
+index 91ce43b..34cb93b 100644
+--- a/src/input.cpp
++++ b/src/input.cpp
+@@ -220,1 +220,1 @@ void input_init ()
+-  SDL_SetHint(SDL_HINT_ANDROID_SEPARATE_MOUSE_AND_TOUCH, "0");
++  /* SDL_SetHint(SDL_HINT_ANDROID_SEPARATE_MOUSE_AND_TOUCH, "0"); */
diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
index 6aa6c5bd6bd7..d323139bfb34 100644
--- a/pkgs/by-name/fr/freedink/package.nix
+++ b/pkgs/by-name/fr/freedink/package.nix
@@ -1,12 +1,15 @@
 {
+  autoreconfHook,
   cxxtest,
+  desktopToDarwinBundle,
   fetchurl,
   fontconfig,
+  gettext,
   glm,
   help2man,
   intltool,
   lib,
-  libzip,
+  nix-update-script,
   pkg-config,
   SDL2,
   SDL2_gfx,
@@ -14,26 +17,21 @@
   SDL2_mixer,
   SDL2_ttf,
   stdenv,
-  zip,
-  zlib,
 }:
 
 let
-
-  freedink_data = stdenv.mkDerivation (finalAttrs: {
+  data = stdenv.mkDerivation (final: {
     pname = "freedink-data";
     version = "1.08.20190120";
 
     src = fetchurl {
-      url = "mirror://gnu/freedink/freedink-data-${finalAttrs.version}.tar.gz";
+      url = "mirror://gnu/freedink/freedink-data-${final.version}.tar.gz";
       hash = "sha256-cV9EdzsFtzqeybYrDhUvPygb4aFRL7qqOGF22pTP+50=";
     };
 
     prePatch = "substituteInPlace Makefile --replace-fail /usr/local $out";
   });
-
 in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "freedink";
   version = "109.6";
@@ -43,73 +41,41 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Xgs1rI9G17uH5lbv1fnHwqwabFGakI/FtYHlJleYEAI=";
   };
 
+  patches = [ ./freedink.patch ];
+
   nativeBuildInputs = [
+    autoreconfHook
     cxxtest
+    gettext
     help2man
     intltool
     pkg-config
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
   buildInputs = [
     fontconfig
     glm
-    libzip
     SDL2
-    SDL2_mixer
+    SDL2_gfx
     SDL2_image
+    SDL2_mixer
     SDL2_ttf
-    SDL2_gfx
-    zip
-    zlib
   ];
 
-  preBuild = ''
-        # Fix SDL2_ttf constness error in gfx_fonts.cpp
-        substituteInPlace src/gfx_fonts.cpp \
-          --replace-fail "char *familyname = TTF_FontFaceFamilyName(font);" \
-                    "const char *familyname = TTF_FontFaceFamilyName(font);"
-        substituteInPlace src/gfx_fonts.cpp \
-          --replace-fail "char *stylename = TTF_FontFaceStyleName(font);" \
-                    "const char *stylename = TTF_FontFaceStyleName(font);"
-
-        # Fix missing SDL hint macro error in input.cpp
-        substituteInPlace src/input.cpp \
-          --replace-fail "SDL_SetHint(SDL_HINT_ANDROID_SEPARATE_MOUSE_AND_TOUCH, \"0\");" \
-                    "/* SDL_SetHint(SDL_HINT_ANDROID_SEPARATE_MOUSE_AND_TOUCH, \"0\"); */"
-
-        # Fix config.h errors in some platforms
-        substituteInPlace src/ImageLoader.cpp \
-          --replace-fail '#include "ImageLoader.h"' '#include "../config.h"
-    #include "ImageLoader.h"'
-
-        substituteInPlace src/IOGfxGLFuncs.cpp \
-          --replace-fail '#include "IOGfxGLFuncs.h"' '#include "../config.h"
-    #include "IOGfxGLFuncs.h"'
-
-        substituteInPlace src/IOGfxSurface.cpp \
-          --replace-fail '#include "IOGfxSurface.h"' '#include "../config.h"
-    #include "IOGfxSurface.h"'
-
-        substituteInPlace src/IOGfxSurfaceSW.cpp \
-          --replace-fail '#include "IOGfxSurfaceSW.h"' '#include "../config.h"
-    #include "IOGfxSurfaceSW.h"'
-
-        substituteInPlace src/IOGfxPrimitivesSW.cpp \
-          --replace-fail '#include "SDL.h"' '#include "../config.h"
-    #include "SDL.h"'
-
-        substituteInPlace src/dinkc_console_renderer.cpp \
-          --replace-fail '#include "dinkc_console_renderer.h"' '#include "../config.h"
-    #include "dinkc_console_renderer.h"'
-  '';
-
   postInstall = ''
     mkdir -p "$out/share/"
-    ln -s ${freedink_data}/share/dink "$out/share/"
+    ln -s ${data}/share/dink "$out/share/"
   '';
 
   enableParallelBuilding = true;
 
+  passthru = {
+    # Data rarely changes, so not covered by update-script
+    updateScript = nix-update-script { };
+    inherit data;
+  };
+
   meta = {
     description = "Free, portable and enhanced version of the Dink Smallwood game engine";
     longDescription = ''
@@ -117,9 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
       game engine, which runs the original game as well as its D-Mods,
       with close compatibility, under multiple platforms.
     '';
-    homepage = "https://gnu.org/software/freedink/"; # Formerly http://www.freedink.org
+    homepage = "https://gnu.org/software/freedink/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ iedame philocalyst ];
+    maintainers = with lib.maintainers; [
+      iedame
+      philocalyst
+    ];
     platforms = lib.platforms.all;
     mainProgram = "freedink";
     teams = [ lib.teams.gaming ];
