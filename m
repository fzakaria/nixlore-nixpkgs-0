From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: 0.34.0 -> 0.35.0
Date: Mon, 16 Nov 2026 01:21:38 +0000
Message-ID: <588834.patch.4efc2f820a9e@nixpkgs.nixlore.dev>
In-Reply-To: <588834@nixpkgs.nixlore.dev>
References: <588834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588834/commits/4efc2f820a9e97e6fecffff701c646ac3bd2b823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/karakeep-app/karakeep/compare/cli/v0.34.0...cli/v0.35.0

Changelog: https://github.com/karakeep-app/karakeep/releases/tag/v0.35.0
---
 pkgs/by-name/ka/karakeep/package.nix                   | 10 +++++++---
 .../ka/karakeep/patches/dont-lock-pnpm-version.patch   |  2 +-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index aab1ddd10603..4f4e0f94f59e 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -18,13 +18,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "karakeep";
-  version = "0.34.0";
+  version = "0.35.0";
 
   src = fetchFromGitHub {
     owner = "karakeep-app";
     repo = "karakeep";
     tag = "cli/v${finalAttrs.version}";
-    hash = "sha256-UgsT5tVB8AmXzpO6KynH3kT38RCX8LEHMTDhQZBii+8=";
+    hash = "sha256-YjpgGinZe8kekSEQ9x6ASHbNx3jzY2XM9RzhhqbUnLo=";
   };
 
   patches = [
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # we don't care about git hooks
+    substituteInPlace package.json \
+      --replace-fail '"prepare": "husky",' ""
+
     ln -s ${inter}/share/fonts/truetype ./apps/web/app/fonts
 
     substituteInPlace apps/cli/src/commands/dump.ts \
@@ -60,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-0l84j5g33ngDHYyzefXRkic3mpqZ4cXP1MEZfyWEGt8=";
+    hash = "sha256-U/dnNYmYXl6ZJq+w1tZmloi26YcSnFbLTDprHu6RacY=";
   };
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/ka/karakeep/patches/dont-lock-pnpm-version.patch b/pkgs/by-name/ka/karakeep/patches/dont-lock-pnpm-version.patch
index 10e0e7d3d3cf..647d56ed4b9c 100644
--- a/pkgs/by-name/ka/karakeep/patches/dont-lock-pnpm-version.patch
+++ b/pkgs/by-name/ka/karakeep/patches/dont-lock-pnpm-version.patch
@@ -6,5 +6,5 @@ requirement.
 --- a/package.json
 +++ b/package.json
 @@ -41 +41 @@
--  "packageManager": "pnpm@11.2.1"
+-  "packageManager": "pnpm@11.28.9"
 +  "packageManager": "pnpm"
