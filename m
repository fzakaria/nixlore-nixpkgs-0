From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bombsquad: 1.7.63 -> 1.8.6
Date: Wed, 18 Nov 2026 10:30:05 +0000
Message-ID: <589876.patch.34e6ac95eebd@nixpkgs.nixlore.dev>
In-Reply-To: <589876@nixpkgs.nixlore.dev>
References: <589876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589876/commits/34e6ac95eebd3d1fa69f1863cfe65f3f2fa0f9a8
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bombsquad/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
index 0de333726602..096f56b6f1b8 100644
--- a/pkgs/by-name/bo/bombsquad/package.nix
+++ b/pkgs/by-name/bo/bombsquad/package.nix
@@ -2,8 +2,10 @@
   lib,
   stdenv,
   fetchurl,
-  python313,
-  SDL2,
+  python314,
+  sdl3,
+  libglvnd,
+  zstd,
   cairo,
   pango,
   libvorbis,
@@ -25,11 +27,11 @@ let
     {
       x86_64-linux = {
         name = "BombSquad_Linux_x86_64";
-        hash = "sha256-zKZpRsyBCTYDJbTwjaP/HFXfYvD9zBhetUGzriB9754=";
+        hash = "sha256-7Y29LfPD5xbnmtCscfo7i03QgAnSPGI9WSR1pwBb8kg=";
       };
       aarch64-linux = {
         name = "BombSquad_Linux_Arm64";
-        hash = "sha256-Q87KbQqwEOaMiJ4uSgZ3eD8AYKQCoJWPzq7rt9Nu9Co=";
+        hash = "sha256-wToTflonUCtZrP5/zYB/6axTBzTkx1W2ZsW9dRtIJ94=";
       };
     }
     .${stdenv.targetPlatform.system} or (throw "${stdenv.targetPlatform.system} is unsupported.");
@@ -45,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Note: This version trails behind the latest version by one since the latest
   # version sometimes gets replaced for minor updates. The builds in /old/ are
   # stable.
-  version = "1.7.63";
+  version = "1.8.6";
 
   src = fetchurl {
     url = "https://files.ballistica.net/bombsquad/builds/old/${archive.name}_${finalAttrs.version}.tar.gz";
@@ -55,13 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${archive.name}_${finalAttrs.version}";
 
   buildInputs = [
-    SDL2
+    sdl3
     cairo
     libgcc
+    libglvnd
     libvorbis
     openal
     pango
-    python313
+    python314
+    zstd
   ];
 
   nativeBuildInputs = [
