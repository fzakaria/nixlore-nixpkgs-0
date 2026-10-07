From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] corsix-th: 0.69.2 -> 0.70.1
Date: Wed, 07 Oct 2026 15:18:51 +0000
Message-ID: <571365.patch.7945a5f163d7@nixpkgs.nixlore.dev>
In-Reply-To: <571365@nixpkgs.nixlore.dev>
References: <571365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571365/commits/7945a5f163d7ddb6f58962ffc5b87fc64aab9278
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CorsixTH/CorsixTH/releases/tag/v0.70.0
https://github.com/CorsixTH/CorsixTH/releases/tag/v0.70.1

0.70.0 adds optional MIDI device output through RtMidi and enables it by
default. Keep it disabled for now: RtMidi's CMake package requires ALSA,
which the rtmidi package does not propagate, so enabling it needs extra
inputs beyond this update. Audio through SDL_mixer is unchanged.

0.70.0 also links zlib and libpng directly. They were only found through
freetype's propagated inputs, so list them explicitly.

Built on x86_64-linux with the existing Lua 5.2 input. The darwin patch
still applies.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/corsix-th/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/corsix-th/package.nix b/pkgs/by-name/co/corsix-th/package.nix
index 3e8a1ee8607e..c5320ceada34 100644
--- a/pkgs/by-name/co/corsix-th/package.nix
+++ b/pkgs/by-name/co/corsix-th/package.nix
@@ -7,11 +7,13 @@
   doxygen,
   ffmpeg,
   freetype,
+  libpng,
   lua5_2_compat,
   makeWrapper,
   SDL2,
   SDL2_mixer,
   timidity,
+  zlib,
   # Update
   nix-update-script,
 }:
@@ -21,13 +23,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "corsix-th";
-  version = "0.69.2";
+  version = "0.70.1";
 
   src = fetchFromGitHub {
     owner = "CorsixTH";
     repo = "CorsixTH";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Dohql0AJspcnGhoDKvszw84/YKGy7IlIfk4pWvjG+8o=";
+    hash = "sha256-yS1SsmCyKOhYyCQxGcMImmYCe8Dv62FFMwAU/jQd2hI=";
   };
 
   patches = [
@@ -55,14 +57,19 @@ stdenv.mkDerivation (finalAttrs: {
       curl
       ffmpeg
       freetype
+      libpng
       lua
       luaEnv
       SDL2
       SDL2_mixer
       timidity
+      zlib
     ];
 
-  cmakeFlags = [ "-Wno-dev" ];
+  cmakeFlags = [
+    "-Wno-dev"
+    (lib.cmakeBool "WITH_MIDI_DEVICE" false)
+  ];
 
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
