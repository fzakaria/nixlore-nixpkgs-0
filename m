From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedroid: 1.2.1 -> 1.9.1
Date: Fri, 16 Oct 2026 06:33:26 +0000
Message-ID: <574722.patch.ce5d7b1fb0d9@nixpkgs.nixlore.dev>
In-Reply-To: <574722@nixpkgs.nixlore.dev>
References: <574722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574722/commits/ce5d7b1fb0d94c6cff086f7baa335dac02d610a4
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freedroid has migrated from SDL to SDL2 as of version 1.9.0.
---
 pkgs/by-name/fr/freedroid/package.nix | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fr/freedroid/package.nix b/pkgs/by-name/fr/freedroid/package.nix
index e07476a0d96c..d7710ab2c6ab 100644
--- a/pkgs/by-name/fr/freedroid/package.nix
+++ b/pkgs/by-name/fr/freedroid/package.nix
@@ -6,10 +6,10 @@
   copyDesktopItems,
   imagemagick,
   autoreconfHook,
-  SDL,
-  SDL_mixer,
-  SDL_image,
-  SDL_gfx,
+  pkg-config,
+  SDL2,
+  SDL2_mixer,
+  SDL2_image,
   libvorbis,
   libjpeg,
   libpng,
@@ -18,35 +18,32 @@
 
 stdenv.mkDerivation rec {
   pname = "freedroid";
-  version = "1.2.1";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "ReinhardPrix";
     repo = "FreedroidClassic";
-    rev = "release-${version}";
-    sha256 = "027wns25nyyc8afyhyp5a8wn13x9nlzmnqzqyyma1055xjy5imis";
+    tag = "freedroid-${version}-sdl2-port";
+    hash = "sha256-4w4d0hJEEZItLZLaujrFDgPDYSZxKz9tkE1S95dnkh8=";
   };
 
   nativeBuildInputs = [
+    SDL2
+    pkg-config
     copyDesktopItems
     imagemagick
     autoreconfHook
   ];
   buildInputs = [
-    SDL
-    SDL_image
-    SDL_gfx
-    SDL_mixer
+    SDL2
+    SDL2_image
+    SDL2_mixer
     libjpeg
     libpng
     libvorbis
     zlib
   ];
 
-  postPatch = ''
-    touch NEWS
-  '';
-
   # DOes not build on -std=c23 due to `bool` collision.
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
