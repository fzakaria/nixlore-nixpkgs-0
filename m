From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] perfect_dark: refactor
Date: Sat, 06 Sep 2025 17:28:22 +0000
Message-ID: <440718.patch.e0c39cc421c7@nixpkgs.nixlore.dev>
In-Reply-To: <440718@nixpkgs.nixlore.dev>
References: <440718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440718/commits/e0c39cc421c7d0b7f4f6dd8ace085e266f5d6396
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use sdl2-compat attribute instead of SDL2
- Remove `hardeningEnable` attribute
- Limit `patchShebangs` to `tools/assetmgr`
---
 pkgs/by-name/pe/perfect_dark/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index e393d6083504..dd8e61090bf6 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  SDL2,
+  sdl2-compat,
   cmake,
   libGL,
   pkg-config,
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Fails to build if not set:
   hardeningDisable = [ "format" ];
-  hardeningEnable = [ "pie" ];
 
   cmakeFlags = [
     (lib.cmakeFeature "ROMID" romID)
@@ -47,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
+    sdl2-compat
     libGL
     zlib
   ];
@@ -72,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   preConfigure = ''
-    patchShebangs --build .
+    patchShebangs --build tools/assetmgr
   '';
 
   installPhase = ''
