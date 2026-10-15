From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] misskey: 2026.6.0 -> 2026.10.0
Date: Thu, 15 Oct 2026 13:20:46 +0000
Message-ID: <574455.patch.3cfb500c14fd@nixpkgs.nixlore.dev>
In-Reply-To: <574455@nixpkgs.nixlore.dev>
References: <574455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574455/commits/3cfb500c14fd77ab94a7f3b316c7436833c76285
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/misskey/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index 35bfec707916..7b14a99046e7 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -11,6 +11,7 @@
   makeWrapper,
   python3,
   dart-sass,
+  node-gyp,
   bash,
   jemalloc,
   ffmpeg-headless,
@@ -21,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "misskey";
-  version = "2026.6.0";
+  version = "2026.10.0";
 
   src = fetchFromGitHub {
     owner = "misskey-dev";
     repo = "misskey";
     tag = finalAttrs.version;
-    hash = "sha256-jq1HtLabix9qxaAjaCgUN3nsY438ruHgHgC3MuGeR2E=";
+    hash = "sha256-GRJcqCItqQJToxnJGxlTOnBSiaIq8uxQNAFLEW1KJy0=";
     fetchSubmodules = true;
   };
 
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     python3
     dart-sass
+    node-gyp # for sharp and re2
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -62,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-GCkSASkgwUvlAlm8hiy4Yk/QMVerVGacxOh1AYouH0g=";
+    hash = "sha256-l19dCv7vid/6rbNLU0fjMAewMgo12JOdqGfN4IVh5DY=";
   };
 
   buildPhase = ''
@@ -80,10 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
       cd node_modules/.pnpm/node_modules/re2
       pnpm run rebuild --nodedir=${nodejs}
     )
-    (
-      cd node_modules/.pnpm/node_modules/sharp
-      pnpm run install
-    )
 
     # Force sass-embedded npm package to use our dart-sass instead of bundled binaries.
     substituteInPlace node_modules/.pnpm/sass-embedded@*/node_modules/sass-embedded/dist/lib/src/compiler-path.js \
@@ -155,6 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Open source, federated social media platform";
     homepage = "https://misskey-hub.net/";
+    changelog = "https://github.com/misskey-dev/misskey/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.feathecutie ];
     teams = [ lib.teams.ngi ];
