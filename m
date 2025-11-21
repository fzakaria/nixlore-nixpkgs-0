From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] frotz: add override for frontend
Date: Fri, 21 Nov 2025 19:42:34 +0000
Message-ID: <463841.patch.7476a3c76fea@nixpkgs.nixlore.dev>
In-Reply-To: <463841@nixpkgs.nixlore.dev>
References: <463841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463841/commits/7476a3c76fea3b6244b9405b69ad900817545fdb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../0001-Fix-SDL_SOUND_CFLAGS-usage.patch     | 38 ++++++++++++++++
 pkgs/by-name/fr/frotz/package.nix             | 44 ++++++++++++++++---
 2 files changed, 76 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/fr/frotz/0001-Fix-SDL_SOUND_CFLAGS-usage.patch

diff --git a/pkgs/by-name/fr/frotz/0001-Fix-SDL_SOUND_CFLAGS-usage.patch b/pkgs/by-name/fr/frotz/0001-Fix-SDL_SOUND_CFLAGS-usage.patch
new file mode 100644
index 000000000000..6e17ee19ab13
--- /dev/null
+++ b/pkgs/by-name/fr/frotz/0001-Fix-SDL_SOUND_CFLAGS-usage.patch
@@ -0,0 +1,38 @@
+From 8b1db0c6724640ff995c24145a9777bd49da1ce4 Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Fri, 21 Nov 2025 19:11:48 +0100
+Subject: [PATCH] Fix SDL_SOUND_CFLAGS usage
+
+The flags were quried but unused during compilation. Also, there was a
+typo in the else branch.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ src/sdl/Makefile | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/sdl/Makefile b/src/sdl/Makefile
+index e21477e..84a2136 100644
+--- a/src/sdl/Makefile
++++ b/src/sdl/Makefile
+@@ -22,7 +22,7 @@ SDL_CFLAGS += $(shell $(PKGCONF) $(SDL_PKGS) --cflags)
+ SDL_SOUND_CFLAGS += $(shell $(PKGCONF) $(SDL_SOUND_PKGS) --cflags)
+ else
+ SDL_CFLAGS += $(SDL_CFLAGS_DEF)
+-SD_SOUND_CFLAGS += $(SDL_SOUND_CFLAGS_DEF)
++SDL_SOUND_CFLAGS += $(SDL_SOUND_CFLAGS_DEF)
+ endif
+ 
+ 
+@@ -32,7 +32,7 @@ $(TARGET): $(DEFINES) $(OBJECTS) | $(DEFINES)
+ 	@echo "** Done with SDL interface."
+ 
+ %.o: %.c
+-	$(CC) $(CFLAGS) $(SDL_CFLAGS) -fPIC -fpic -o $@ -c $<
++	$(CC) $(CFLAGS) $(SDL_CFLAGS) $(SDL_SOUND_CFLAGS) -fPIC -fpic -o $@ -c $<
+ 
+ $(DEFINES):
+ 	@echo "** Generating $@"
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/fr/frotz/package.nix b/pkgs/by-name/fr/frotz/package.nix
index 1a51639015aa..2d16d7daa42b 100644
--- a/pkgs/by-name/fr/frotz/package.nix
+++ b/pkgs/by-name/fr/frotz/package.nix
@@ -11,10 +11,25 @@
   ncurses,
   which,
   pkg-config,
+  SDL2,
+  SDL2_mixer,
+  zlib,
+  libjpeg,
+  libpng,
+  freetype,
+  frontend ? "ncurses",
 }:
 
+assert lib.assertOneOf "frontend" frontend [
+  "ncurses"
+  "sdl"
+  # NOTE: more options are present in the Makefile, e.g., x11, dumb, nosound, ...
+];
+let
+  progName = if frontend == "ncurses" then "frotz" else "sfrotz";
+in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "frotz";
+  pname = progName;
   version = "2.55";
 
   src = fetchFromGitLab {
@@ -31,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
       extraPrefix = "";
       hash = "sha256-ydIA1Td1ufp4y4Qfm5ijg9AY8z7cQ8BiX9hQz8gkKZY=";
     })
+
+    # https://gitlab.com/DavidGriffith/frotz/-/merge_requests/226
+    ./0001-Fix-SDL_SOUND_CFLAGS-usage.patch
   ];
 
   strictDeps = true;
@@ -45,16 +63,30 @@ stdenv.mkDerivation (finalAttrs: {
     libsamplerate
     libsndfile
     libvorbis
-    ncurses
-  ];
+  ]
+  ++ (
+    if frontend == "ncurses" then
+      [ ncurses ]
+    else
+      [
+        freetype
+        libjpeg
+        libpng
+        SDL2
+        SDL2_mixer
+        zlib
+      ]
+  );
 
-  installFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  buildFlags = [ frontend ];
+  installTargets = if frontend == "ncurses" then "install-frotz" else "install-${frontend}";
 
   meta = {
     homepage = "https://davidgriffith.gitlab.io/frotz/";
     changelog = "https://gitlab.com/DavidGriffith/frotz/-/raw/${finalAttrs.version}/NEWS";
-    description = "Z-machine interpreter for Infocom games and other interactive fiction";
-    mainProgram = "frotz";
+    description = "Z-machine interpreter for Infocom games and other interactive fiction (${frontend})";
+    mainProgram = progName;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       nicknovitski
