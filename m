From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_Pango: drop
Date: Sun, 06 Sep 2026 17:06:38 +0000
Message-ID: <560605.patch.b805081ee7ab@nixpkgs.nixlore.dev>
In-Reply-To: <560605@nixpkgs.nixlore.dev>
References: <560605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560605/commits/b805081ee7abd9e41f3ba944a66b2ac87f398c94
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL_Pango is not an official SDL package, yet the SDL team was listed as
maintainers. Let's clean this up. It went unused when we removed its only
reverse dependency (`frozen-bubble`) in #521240. We shouldn't keep unused
unmaintained libraries around.
---
 pkgs/by-name/sd/SDL_Pango/0001-fixes.patch | 148 ---------------------
 pkgs/by-name/sd/SDL_Pango/package.nix      |  57 --------
 pkgs/top-level/aliases.nix                 |   1 +
 3 files changed, 1 insertion(+), 205 deletions(-)
 delete mode 100644 pkgs/by-name/sd/SDL_Pango/0001-fixes.patch
 delete mode 100644 pkgs/by-name/sd/SDL_Pango/package.nix

diff --git a/pkgs/by-name/sd/SDL_Pango/0001-fixes.patch b/pkgs/by-name/sd/SDL_Pango/0001-fixes.patch
deleted file mode 100644
index 9703c0d4918f..000000000000
--- a/pkgs/by-name/sd/SDL_Pango/0001-fixes.patch
+++ /dev/null
@@ -1,148 +0,0 @@
-diff --git a/SDL_Pango.pc.in b/SDL_Pango.pc.in
-index 750d091..3af38ff 100644
---- a/SDL_Pango.pc.in
-+++ b/SDL_Pango.pc.in
-@@ -6,6 +6,6 @@ includedir=@includedir@
- Name: SDL_Pango
- Description: SDL library for internationalized text rendering
- Version: @VERSION@
--Requires: pango
-+Requires: pango pangoft2
- Libs: -L${libdir} -lSDL_Pango
- Cflags: -I${includedir}
-\ No newline at end of file
-diff --git a/src/SDL_Pango.c b/src/SDL_Pango.c
-index b969bc1..cc2c3f5 100644
---- a/src/SDL_Pango.c
-+++ b/src/SDL_Pango.c
-@@ -231,6 +231,41 @@
- 
- #include "SDL_Pango.h"
- 
-+const SDLPango_Matrix _MATRIX_WHITE_BACK
-+    = {255, 0, 0, 0,
-+       255, 0, 0, 0,
-+       255, 0, 0, 0,
-+       255, 255, 0, 0,};
-+const SDLPango_Matrix *MATRIX_WHITE_BACK = &_MATRIX_WHITE_BACK;
-+
-+const SDLPango_Matrix _MATRIX_BLACK_BACK
-+    = {0, 255, 0, 0,
-+       0, 255, 0, 0,
-+       0, 255, 0, 0,
-+       255, 255, 0, 0,};
-+const SDLPango_Matrix *MATRIX_BLACK_BACK = &_MATRIX_BLACK_BACK;
-+
-+const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_BLACK_LETTER
-+    = {0, 0, 0, 0,
-+       0, 0, 0, 0,
-+       0, 0, 0, 0,
-+       0, 255, 0, 0,};
-+const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER = &_MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
-+
-+const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_WHITE_LETTER
-+    = {255, 255, 0, 0,
-+       255, 255, 0, 0,
-+       255, 255, 0, 0,
-+       0, 255, 0, 0,};
-+const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER = &_MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
-+
-+const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER
-+    = {255, 255, 0, 0,
-+       255, 255, 0, 0,
-+       255, 255, 0, 0,
-+       0, 0, 0, 0,};
-+const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER = &_MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
-+
- //! non-zero if initialized
- static int IS_INITIALIZED = 0;
- 
-diff --git a/src/SDL_Pango.h b/src/SDL_Pango.h
-index 6ebdf78..b7e5e58 100644
---- a/src/SDL_Pango.h
-+++ b/src/SDL_Pango.h
-@@ -47,57 +47,32 @@ typedef struct _SDLPango_Matrix {
-     Uint8 m[4][4];  /*! Matrix variables */
- } SDLPango_Matrix;
- 
--const SDLPango_Matrix _MATRIX_WHITE_BACK
--    = {255, 0, 0, 0,
--       255, 0, 0, 0,
--       255, 0, 0, 0,
--       255, 255, 0, 0,};
- 
- /*!
-     Specifies white back and black letter.
- */
--const SDLPango_Matrix *MATRIX_WHITE_BACK = &_MATRIX_WHITE_BACK;
-+extern const SDLPango_Matrix *MATRIX_WHITE_BACK;
- 
--const SDLPango_Matrix _MATRIX_BLACK_BACK
--    = {0, 255, 0, 0,
--       0, 255, 0, 0,
--       0, 255, 0, 0,
--       255, 255, 0, 0,};
- /*!
-     Specifies black back and white letter.
- */
--const SDLPango_Matrix *MATRIX_BLACK_BACK = &_MATRIX_BLACK_BACK;
-+extern const SDLPango_Matrix *MATRIX_BLACK_BACK;
- 
--const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_BLACK_LETTER
--    = {0, 0, 0, 0,
--       0, 0, 0, 0,
--       0, 0, 0, 0,
--       0, 255, 0, 0,};
- /*!
-     Specifies transparent back and black letter.
- */
--const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER = &_MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
-+extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
- 
--const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_WHITE_LETTER
--    = {255, 255, 0, 0,
--       255, 255, 0, 0,
--       255, 255, 0, 0,
--       0, 255, 0, 0,};
- /*!
-     Specifies transparent back and white letter.
- */
--const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER = &_MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
-+extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
- 
--const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER
--    = {255, 255, 0, 0,
--       255, 255, 0, 0,
--       255, 255, 0, 0,
--       0, 0, 0, 0,};
- /*!
-     Specifies transparent back and transparent letter.
-     This is useful for KARAOKE like rendering.
- */
--const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER = &_MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
-+extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
- 
- /*!
-     Specifies direction of text. See Pango reference for detail
-@@ -186,7 +161,8 @@ extern DECLSPEC void SDLCALL SDLPango_SetBaseDirection(
-     SDLPango_Direction direction);
- 
- 
--#ifdef __FT2_BUILD_UNIX_H__
-+
-+#ifdef __PANGO_H__
- 
- extern DECLSPEC void SDLCALL SDLPango_CopyFTBitmapToSurface(
-     const FT_Bitmap *bitmap,
-@@ -194,11 +170,8 @@ extern DECLSPEC void SDLCALL SDLPango_CopyFTBitmapToSurface(
-     const SDLPango_Matrix *matrix,
-     SDL_Rect *rect);
- 
--#endif	/* __FT2_BUILD_UNIX_H__ */
- 
- 
--#ifdef __PANGO_H__
--
- extern DECLSPEC PangoFontMap* SDLCALL SDLPango_GetPangoFontMap(
-     SDLPango_Context *context);
- 
diff --git a/pkgs/by-name/sd/SDL_Pango/package.nix b/pkgs/by-name/sd/SDL_Pango/package.nix
deleted file mode 100644
index be84111ff5c6..000000000000
--- a/pkgs/by-name/sd/SDL_Pango/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  SDL,
-  autoreconfHook,
-  fetchpatch,
-  fetchurl,
-  pango,
-  pkg-config,
-  stdenv,
-  # Boolean flags
-  enableSdltest ? (!stdenv.hostPlatform.isDarwin),
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "SDL_Pango";
-  version = "0.1.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/sdlpango/SDL_Pango-${finalAttrs.version}.tar.gz";
-    hash = "sha256-f3XTuXrPcHxpbqEmQkkGIE6/oHZgFi3pJRc83QJX66Q=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "0000-api_additions.patch";
-      url = "https://sources.debian.org/data/main/s/sdlpango/0.1.2-6/debian/patches/api_additions.patch";
-      hash = "sha256-jfr+R4tIVZfYoaY4i+aNSGLwJGEipnuKqD2O9orP5QI=";
-    })
-    ./0001-fixes.patch
-  ];
-
-  nativeBuildInputs = [
-    SDL
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL
-    pango
-  ];
-
-  configureFlags = [
-    (lib.enableFeature enableSdltest "sdltest")
-  ];
-
-  strictDeps = true;
-
-  meta = {
-    homepage = "https://sdlpango.sourceforge.net/";
-    description = "Connects the Pango rendering engine to SDL";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ puckipedia ];
-    teams = [ lib.teams.sdl ];
-    inherit (SDL.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 90369d595043..a4a6c448211c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2263,6 +2263,7 @@ mapAliases {
   SDL2_classic_mixer = throw "'SDL2_classic_mixer' has been removed as part of the deprecation of 'SDL2_classic'. Consider upgrading to 'SDL2_mixer' built with 'sdl2-compat'."; # Added 2025-05-20
   SDL2_classic_ttf = throw "'SDL2_classic_ttf' has been removed as part of the deprecation of 'SDL2_classic'. Consider upgrading to 'SDL2_ttf' built with 'sdl2-compat'."; # Added 2025-05-20
   SDL_compat = sdl12-compat; # Added 2026-05-19
+  SDL_Pango = throw "'SDL_Pango' has been removed as it is unused and unmaintained both upstream and in Nixpkgs."; # Added 2026-09-06
   sdnotify-wrapper = skawarePackages.sdnotify-wrapper;
   seafile-server = throw "'seafile-server' has been removed as it is unmaintained"; # Added 2025-08-21
   seahub = throw "'seahub' has been removed as it is unmaintained"; # Added 2025-08-21
