From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freedink: 1.08.20121209 -> 109.6
Date: Sun, 05 Oct 2025 18:43:48 +0000
Message-ID: <448928.patch.9e4e205dadf9@nixpkgs.nixlore.dev>
In-Reply-To: <448928@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928/commits/9e4e205dadf923d9f4273135e822108969097bf8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedink/package.nix | 108 ++++++++++++++++++---------
 1 file changed, 73 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
index 9513a1dee521..3917d5cc78ac 100644
--- a/pkgs/by-name/fr/freedink/package.nix
+++ b/pkgs/by-name/fr/freedink/package.nix
@@ -1,65 +1,106 @@
 {
-  lib,
-  stdenv,
+  cxxtest,
   fetchurl,
-  SDL,
-  SDL_mixer,
-  SDL_image,
-  SDL_ttf,
-  SDL_gfx,
-  pkg-config,
-  intltool,
   fontconfig,
+  glm,
+  help2man,
+  intltool,
+  lib,
   libzip,
+  pkg-config,
+  SDL2,
+  SDL2_gfx,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_ttf,
+  stdenv,
   zip,
   zlib,
 }:
 
 let
-  version = "1.08.20121209";
 
-  freedink_data = stdenv.mkDerivation rec {
+  freedink_data = stdenv.mkDerivation (finalAttrs: {
     pname = "freedink-data";
-    inherit version;
+    version = "1.08.20190120";
 
     src = fetchurl {
-      url = "mirror://gnu/freedink/${pname}-${version}.tar.gz";
-      sha256 = "1mhns09l1s898x18ahbcy9gabrmgsr8dv7pm0a2ivid8mhxahn1j";
+      url = "mirror://gnu/freedink/freedink-data-${finalAttrs.version}.tar.gz";
+      hash = "sha256-cV9EdzsFtzqeybYrDhUvPygb4aFRL7qqOGF22pTP+50=";
     };
 
-    prePatch = "substituteInPlace Makefile --replace /usr/local $out";
-  };
+    prePatch = "substituteInPlace Makefile --replace-fail /usr/local $out";
+  });
 
 in
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "freedink";
-  inherit version;
+  version = "109.6";
 
   src = fetchurl {
-    url = "mirror://gnu/freedink/${pname}-${version}.tar.gz";
-    sha256 = "19xximbcm6506kvpf3s0q96697kmzca3yrjdr6dgphklp33zqsqr";
+    url = "mirror://gnu/freedink/freedink-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Xgs1rI9G17uH5lbv1fnHwqwabFGakI/FtYHlJleYEAI=";
   };
 
   nativeBuildInputs = [
-    pkg-config
+    cxxtest
+    help2man
     intltool
+    pkg-config
   ];
 
   buildInputs = [
-    SDL
-    SDL_mixer
-    SDL_image
-    SDL_ttf
-    SDL_gfx
     fontconfig
+    glm
     libzip
+    SDL2
+    SDL2_mixer
+    SDL2_image
+    SDL2_ttf
+    SDL2_gfx
     zip
     zlib
   ];
 
-  preConfigure = ''
-    # Build fails on Linux with windres.
-    export ac_cv_prog_ac_ct_WINDRES=
+  preBuild = ''
+        # Fix SDL2_ttf constness error in gfx_fonts.cpp
+        substituteInPlace src/gfx_fonts.cpp \
+          --replace-fail "char *familyname = TTF_FontFaceFamilyName(font);" \
+                    "const char *familyname = TTF_FontFaceFamilyName(font);"
+        substituteInPlace src/gfx_fonts.cpp \
+          --replace-fail "char *stylename = TTF_FontFaceStyleName(font);" \
+                    "const char *stylename = TTF_FontFaceStyleName(font);"
+
+        # Fix missing SDL hint macro error in input.cpp
+        substituteInPlace src/input.cpp \
+          --replace-fail "SDL_SetHint(SDL_HINT_ANDROID_SEPARATE_MOUSE_AND_TOUCH, \"0\");" \
+                    "/* SDL_SetHint(SDL_HINT_ANDROID_SEPARATE_MOUSE_AND_TOUCH, \"0\"); */"
+
+        # Fix config.h errors in some platforms
+        substituteInPlace src/ImageLoader.cpp \
+          --replace-fail '#include "ImageLoader.h"' '#include "../config.h"
+    #include "ImageLoader.h"'
+
+        substituteInPlace src/IOGfxGLFuncs.cpp \
+          --replace-fail '#include "IOGfxGLFuncs.h"' '#include "../config.h"
+    #include "IOGfxGLFuncs.h"'
+
+        substituteInPlace src/IOGfxSurface.cpp \
+          --replace-fail '#include "IOGfxSurface.h"' '#include "../config.h"
+    #include "IOGfxSurface.h"'
+
+        substituteInPlace src/IOGfxSurfaceSW.cpp \
+          --replace-fail '#include "IOGfxSurfaceSW.h"' '#include "../config.h"
+    #include "IOGfxSurfaceSW.h"'
+
+        substituteInPlace src/IOGfxPrimitivesSW.cpp \
+          --replace-fail '#include "SDL.h"' '#include "../config.h"
+    #include "SDL.h"'
+
+        substituteInPlace src/dinkc_console_renderer.cpp \
+          --replace-fail '#include "dinkc_console_renderer.h"' '#include "../config.h"
+    #include "dinkc_console_renderer.h"'
   '';
 
   postInstall = ''
@@ -71,18 +112,15 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Free, portable and enhanced version of the Dink Smallwood game engine";
-
     longDescription = ''
       GNU FreeDink is a new and portable version of the Dink Smallwood
       game engine, which runs the original game as well as its D-Mods,
       with close compatibility, under multiple platforms.
     '';
-
-    homepage = "https://www.gnu.org/software/freedink/"; # Formerly http://www.freedink.org
+    homepage = "https://gnu.org/software/freedink/"; # Formerly http://www.freedink.org
     license = lib.licenses.gpl3Plus;
-
     maintainers = [ ];
     platforms = lib.platforms.all;
-    hydraPlatforms = lib.platforms.linux; # sdl-config times out on darwin
+    mainProgram = "freedink";
   };
-}
+})
