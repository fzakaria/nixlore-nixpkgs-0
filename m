From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishnet: 2.14.0 -> 2.15.1
Date: Tue, 08 Sep 2026 10:23:01 +0000
Message-ID: <561222.patch.5248d323f087@nixpkgs.nixlore.dev>
In-Reply-To: <561222@nixpkgs.nixlore.dev>
References: <561222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561222/commits/5248d323f0870e633df0e23754b976bfacde8d5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fishnet/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
index 638c9ba28a77..bcc331079144 100644
--- a/pkgs/by-name/fi/fishnet/package.nix
+++ b/pkgs/by-name/fi/fishnet/package.nix
@@ -13,8 +13,8 @@
 
 let
   # This file can be found in Stockfish/src/evaluate.h
-  nnueFile = "nn-89cb98a217f7.nnue";
-  nnueHash = "sha256-icuYohf3IBR8coYXYQl76koEKJl90iDsioGlYkMbu+Y=";
+  nnueFile = "nn-1a298aa575a0.nnue";
+  nnueHash = "sha256-GimKpXWghUNNKQJ5eNw2hn/pxbzqk3ZlS3qOuh5S38I=";
   nnue = fetchurl {
     url = "https://tests.stockfishchess.org/api/nn/${nnueFile}";
     hash = nnueHash;
@@ -22,13 +22,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fishnet";
-  version = "2.14.0";
+  version = "2.15.1";
 
   src = fetchFromGitHub {
     owner = "lichess-org";
     repo = "fishnet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p6gZEQfC/XX0qp7nJZps5FNDea5iOVXN4hQ6f5nGKCc=";
+    hash = "sha256-v3wtFZMinDfw13ofsRPZWL0jTvUl6yZdrriXV7vfT4M=";
     fetchSubmodules = true;
   };
 
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -v '${nnue}' 'Fairy-Stockfish/src/${nnueFile}'
   '';
 
-  cargoHash = "sha256-S3mgeYujRLvEoJYLG8Np1f1JYuftF3lZlptG33QqbNM=";
+  cargoHash = "sha256-b6rRXaNpcQ9S/IdpwxvzQPl6/cXyyDDa9nracqS+vRA=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
