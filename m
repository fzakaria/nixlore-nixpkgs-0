From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectoroids: 1.1.0 -> 1.1.2
Date: Sat, 30 Aug 2025 15:07:03 +0000
Message-ID: <438641.patch.61a9c23127a3@nixpkgs.nixlore.dev>
In-Reply-To: <438641@nixpkgs.nixlore.dev>
References: <438641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438641/commits/61a9c23127a371c767881e86e68a06abddfdb1dc
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectoroids/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ve/vectoroids/package.nix b/pkgs/by-name/ve/vectoroids/package.nix
index df54dcff0c71..685f656260c1 100644
--- a/pkgs/by-name/ve/vectoroids/package.nix
+++ b/pkgs/by-name/ve/vectoroids/package.nix
@@ -2,24 +2,24 @@
   lib,
   stdenv,
   fetchurl,
-  SDL,
-  SDL_image,
-  SDL_mixer,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vectoroids";
-  version = "1.1.0";
+  version = "1.1.2";
 
   src = fetchurl {
-    url = "ftp://ftp.tuxpaint.org/unix/x/vectoroids/src/vectoroids-${version}.tar.gz";
-    sha256 = "0bkvd4a1v496w0vlvqyi1a6p25ssgpkchxxxi8899sb72wlds54d";
+    url = "https://tuxpaint.org/ftp/unix/x/vectoroids/src/vectoroids-${finalAttrs.version}.tar.gz";
+    hash = "sha256-aLV4rrNuLKODYGD+0UBAQeQKKCNlFOX2g5CcjjkCWyQ=";
   };
 
   buildInputs = [
-    SDL
-    SDL_image
-    SDL_mixer
+    SDL2
+    SDL2_image
+    SDL2_mixer
   ];
 
   preConfigure = ''
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     description = "Clone of the classic arcade game Asteroids by Atari";
     mainProgram = "vectoroids";
     license = lib.licenses.gpl2Plus;
-    inherit (SDL.meta) platforms;
+    inherit (SDL2.meta) platforms;
   };
-}
+})
