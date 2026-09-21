From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] golden-cheetah: 3.8-DEV2605 -> 3.8
Date: Mon, 21 Sep 2026 20:48:45 +0000
Message-ID: <565645.patch.e72a6bee77b0@nixpkgs.nixlore.dev>
In-Reply-To: <565645@nixpkgs.nixlore.dev>
References: <565645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565645/commits/e72a6bee77b02c0ff551e334bebcba375d179b0c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GoldenCheetah/GoldenCheetah/releases/tag/v3.8
---
 pkgs/by-name/go/golden-cheetah/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/golden-cheetah/package.nix b/pkgs/by-name/go/golden-cheetah/package.nix
index 1de8fbe8d3ff..f3e4cc1b0bfa 100644
--- a/pkgs/by-name/go/golden-cheetah/package.nix
+++ b/pkgs/by-name/go/golden-cheetah/package.nix
@@ -26,13 +26,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "golden-cheetah";
-  version = "3.8-DEV2605";
+  version = "3.8";
 
   src = fetchFromGitHub {
     owner = "GoldenCheetah";
     repo = "GoldenCheetah";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-umy1EcLSoSDO5XFiGxfunniDr8RruyPvRTbypMbl7xU=";
+    hash = "sha256-NGb8u2xdmDkh0Vx5kf2KHGmsojguS2Of6NVajc6iEBI=";
   };
 
   buildInputs =
@@ -114,13 +114,19 @@ stdenv.mkDerivation (finalAttrs: {
     else
       abort "unsupported platform";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=v([0-9\\.]+)"
+    ];
+  };
 
   meta = {
     description = "Performance software for cyclists, runners and triathletes. Built from source and without API tokens";
+    changelog = "https://github.com/GoldenCheetah/GoldenCheetah/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/GoldenCheetah/GoldenCheetah";
     mainProgram = "GoldenCheetah";
-    platforms = with lib.platforms; darwin ++ linux;
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    badPlatforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ adamcstephens ];
     license = lib.licenses.gpl2Plus;
   };
