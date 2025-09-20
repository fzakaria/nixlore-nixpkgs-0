From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] misskey: Switch from nix-update-script to gitUpdater
Date: Sat, 20 Sep 2025 19:27:18 +0000
Message-ID: <444745.patch.fbb4b2403d6f@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745/commits/fbb4b2403d6f90444e3e49506a1f4f08dd303b86
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update can't handle the pnpm lockfile needing patching.
---
 pkgs/by-name/mi/misskey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index 1fdff9d1b014..533058bab6c9 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -3,6 +3,7 @@
   lib,
   nixosTests,
   fetchFromGitHub,
+  gitUpdater,
   nodejs,
   pnpm_9,
   makeWrapper,
@@ -12,7 +13,6 @@
   ffmpeg-headless,
   writeShellScript,
   xcbuild,
-  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit (finalAttrs) pnpmDeps;
     tests.misskey = nixosTests.misskey;
-    updateScript = nix-update-script { };
+    updateScript = gitUpdater { };
   };
 
   meta = {
