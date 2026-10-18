From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] SDL_image: add pkg-config tester
Date: Sun, 18 Oct 2026 09:30:06 +0000
Message-ID: <575541.patch.f5daa8577fcc@nixpkgs.nixlore.dev>
In-Reply-To: <575541@nixpkgs.nixlore.dev>
References: <575541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575541/commits/f5daa8577fcccc854ac97b366cec4bb08c2a8b4c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_image/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_image/package.nix b/pkgs/by-name/sd/SDL_image/package.nix
index 36726a8c59d8..54bf9a35e6d0 100644
--- a/pkgs/by-name/sd/SDL_image/package.nix
+++ b/pkgs/by-name/sd/SDL_image/package.nix
@@ -11,6 +11,7 @@
   pkg-config,
   stdenv,
   unstableGitUpdater,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,10 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  passthru.updateScript = unstableGitUpdater {
-    tagFormat = "release-1.*";
-    tagPrefix = "release-";
-    branch = "SDL-1.2";
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = unstableGitUpdater {
+      tagFormat = "release-1.*";
+      tagPrefix = "release-";
+      branch = "SDL-1.2";
+    };
   };
 
   meta = {
@@ -68,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.zlib;
     teams = [ lib.teams.sdl ];
     inherit (SDL.meta) platforms;
+    pkgConfigModules = [ "SDL_image" ];
     identifiers.cpeParts =
       let
         # version shenanigans to strip -unstable suffix which is not supported by CPE
