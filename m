From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openxcom: modernize
Date: Fri, 16 Oct 2026 23:52:13 +0000
Message-ID: <575042.patch.f1f9b80afb09@nixpkgs.nixlore.dev>
In-Reply-To: <575042@nixpkgs.nixlore.dev>
References: <575042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575042/commits/f1f9b80afb090d7ccab97a696c99794fca567e41
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openxcom/package.nix | 36 ++++++++++++++--------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/op/openxcom/package.nix b/pkgs/by-name/op/openxcom/package.nix
index 57f6fed1d1b5..45602a17d108 100644
--- a/pkgs/by-name/op/openxcom/package.nix
+++ b/pkgs/by-name/op/openxcom/package.nix
@@ -1,25 +1,26 @@
 {
-  boost,
-  cmake,
-  fetchFromGitHub,
   lib,
-  libGLU,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
   libGL,
-  openssl,
+  libGLU,
+  nix-update-script,
   pkg-config,
-  sdl12-compat,
+  SDL_gfx,
   SDL_image,
   SDL_mixer,
-  SDL_gfx,
-  stdenv,
+  sdl12-compat,
   yaml-cpp,
-  zlib,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openxcom";
   version = "1.0-unstable-2026-09-28";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "OpenXcom";
     repo = "OpenXcom";
@@ -33,24 +34,23 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    boost
     libGL
     libGLU
-    sdl12-compat
     SDL_gfx
     SDL_image
     SDL_mixer
+    sdl12-compat
     yaml-cpp
-    openssl
-    zlib
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Open source clone of UFO: Enemy Unknown";
-    mainProgram = "openxcom";
     homepage = "https://openxcom.org";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    mainProgram = "openxcom";
     platforms = lib.platforms.linux;
   };
-}
+})
