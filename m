From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] atari800: build with SDL2
Date: Thu, 29 Oct 2026 20:27:08 +0000
Message-ID: <580664.patch.c8b9fb6f54c4@nixpkgs.nixlore.dev>
In-Reply-To: <580664@nixpkgs.nixlore.dev>
References: <580664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580664/commits/c8b9fb6f54c47813b42fe9908734239494bc42a2
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atari800/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/at/atari800/package.nix b/pkgs/by-name/at/atari800/package.nix
index 6fbb1eab3d88..c74a5a7bc102 100644
--- a/pkgs/by-name/at/atari800/package.nix
+++ b/pkgs/by-name/at/atari800/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  SDL,
+  SDL2,
   autoreconfHook,
   fetchFromGitHub,
   libGL,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL
+    SDL2
     libGL
     libGLU
     libx11
@@ -41,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature true "opengl")
     (lib.withFeature true "readline")
     (lib.withFeature true "x")
-    (lib.withFeatureAs true "sound" "sdl")
-    (lib.withFeatureAs true "video" "sdl")
+    (lib.withFeatureAs true "sound" "sdl2")
+    (lib.withFeatureAs true "video" "sdl2")
   ];
 
   meta = {
