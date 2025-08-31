From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satisfactorymodmanager: fix build by using nodejs_20
Date: Sun, 31 Aug 2025 15:11:16 +0000
Message-ID: <438942.patch.35fe573e0d0f@nixpkgs.nixlore.dev>
In-Reply-To: <438942@nixpkgs.nixlore.dev>
References: <438942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438942/commits/35fe573e0d0f0d572c3f0048b845adbf9a30bd35
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satisfactorymodmanager/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
index 3f1b73e63d3f..dadfa5a94938 100644
--- a/pkgs/by-name/sa/satisfactorymodmanager/package.nix
+++ b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  nodejs,
+  nodejs_20,
   pnpm_8,
   wails,
   wrapGAppsHook3,
@@ -12,6 +12,10 @@
   copyDesktopItems,
 }:
 
+let
+  # NodeJS 22.18.0 broke our build, not sure why
+  wails' = wails.override { nodejs = nodejs_20; };
+in
 buildGoModule rec {
   pname = "satisfactorymodmanager";
   version = "3.0.3";
@@ -38,9 +42,8 @@ buildGoModule rec {
   '';
 
   nativeBuildInputs = [
-    nodejs
     pnpm_8.configHook
-    wails
+    wails'
     wrapGAppsHook3
     copyDesktopItems
   ];
