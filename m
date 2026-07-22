From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitify: 6.20.0 -> 7.0.1
Date: Wed, 22 Jul 2026 02:09:48 +0000
Message-ID: <544408.patch.5a4c71fa7d9d@nixpkgs.nixlore.dev>
In-Reply-To: <544408@nixpkgs.nixlore.dev>
References: <544408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544408/commits/5a4c71fa7d9dc5d1f1982a5717718832f1f9d84b
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pin electron version to 43
---
 pkgs/by-name/gi/gitify/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
index a1a7e0824265..92b43bc922c4 100644
--- a/pkgs/by-name/gi/gitify/package.nix
+++ b/pkgs/by-name/gi/gitify/package.nix
@@ -2,29 +2,31 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
-  electron,
+  electron_43,
   makeDesktopItem,
   copyDesktopItems,
   imagemagick,
   makeWrapper,
+  cacert,
   nix-update-script,
 }:
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_11;
+  electron = electron_43;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitify";
-  version = "6.20.0";
+  version = "7.0.1";
 
   src = fetchFromGitHub {
     owner = "gitify-app";
     repo = "gitify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zKvI9uwKiKKbHTzM/LIhCzUCcM104UNReRJb51iQonc=";
+    hash = "sha256-04vvupEmAIZ4/nNWlxqMNisaKsxq20GlBjP6Ov3o6WU=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     imagemagick
     makeWrapper
+    cacert
   ];
 
   strictDeps = true;
@@ -43,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-KjRcUVeByCXetX7skJoxt6LU6EZcOG+5U2y3sr3XP7A=";
+    hash = "sha256-9/nT2JuQi8hWqVxy+9UcsD9BplYn+BgRUM/WT4t06Ds=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
