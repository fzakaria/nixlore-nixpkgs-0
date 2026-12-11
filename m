From: "qrzbing" <qrzbing@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] picgo: use default nodejs
Date: Fri, 11 Dec 2026 02:54:37 +0000
Message-ID: <600600.patch.9b587c64ac5a@nixpkgs.nixlore.dev>
In-Reply-To: <600600@nixpkgs.nixlore.dev>
References: <600600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600600/commits/9b587c64ac5a261500596f4fa4d6284b7c4f5963
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: #581880

- Migrate from nodejs_22 to default nodejs (matches upstream Node 24)
- Enable strictDeps
- Remove redundant writableTmpDirAsHomeHook (propagated by pnpmConfigHook) and unused env.NODE_ENV

(cherry picked from commit 7f1ee1cf935293b1a01ec7cdb1f24cb1fa496799)
---
 pkgs/by-name/pi/picgo/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
index 10dd8844db0d..d79b7b52df12 100644
--- a/pkgs/by-name/pi/picgo/package.nix
+++ b/pkgs/by-name/pi/picgo/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nodejs_22,
+  nodejs,
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -10,7 +10,6 @@
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
-  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 let
@@ -20,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "picgo";
   version = "3.0.5";
 
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Molunerfinn";
     repo = "PicGo";
@@ -35,18 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    nodejs_22
+    nodejs
     pnpm
     pnpmConfigHook
     makeWrapper
     copyDesktopItems
-    writableTmpDirAsHomeHook
   ];
 
-  env = {
-    NODE_ENV = "development";
-  };
-
   buildPhase = ''
     runHook preBuild
 
