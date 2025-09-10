From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] anytype: use finalAttrs
Date: Wed, 10 Sep 2025 12:37:38 +0000
Message-ID: <441753.patch.e45cedbedcea@nixpkgs.nixlore.dev>
In-Reply-To: <441753@nixpkgs.nixlore.dev>
References: <441753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441753/commits/e45cedbedceace0d8585250aabd6a24cdfda5f81
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ed9fdf9ef6397e1714798df24b9fcd84993747c)
---
 pkgs/by-name/an/anytype/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 27c852a664cf..8572e1635da5 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -12,17 +12,16 @@
   commandLineArgs ? "",
 }:
 
-let
+buildNpmPackage (finalAttrs: {
   pname = "anytype";
   version = "0.49.2";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "anytype-ts";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8+x2FmyR5x9Zrm3t71RSyxAKcJCvnR98+fqHXjBE7aU=";
   };
-  description = "P2P note-taking tool";
 
   locales = fetchFromGitHub {
     owner = "anyproto";
@@ -30,9 +29,6 @@ let
     rev = "873b42df7320ebbbc80d7e2477914dac70363ef7";
     hash = "sha256-Mr0KfXn9NO86QqgBhVjSs2przN/GtjuhJHJ9djo8Feg=";
   };
-in
-buildNpmPackage {
-  inherit pname version src;
 
   npmDepsHash = "sha256-fuNTSZl+4DG/YL34f/+bYK26ruRFAc1hyHVAm256LiE=";
 
@@ -62,7 +58,7 @@ buildNpmPackage {
     cp -r ${anytype-heart}/lib dist/
     cp -r ${anytype-heart}/bin/anytypeHelper dist/
 
-    for lang in ${locales}/locales/*; do
+    for lang in ${finalAttrs.locales}/locales/*; do
       cp "$lang" "dist/lib/json/lang/$(basename $lang)"
     done
 
@@ -106,7 +102,7 @@ buildNpmPackage {
       exec = "anytype %U";
       icon = "anytype";
       desktopName = "Anytype";
-      comment = description;
+      comment = finalAttrs.meta.description;
       mimeTypes = [ "x-scheme-handler/anytype" ];
       categories = [
         "Utility"
@@ -119,7 +115,7 @@ buildNpmPackage {
   ];
 
   meta = {
-    inherit description;
+    description = "P2P note-taking tool";
     homepage = "https://anytype.io/";
     license = lib.licenses.unfreeRedistributable;
     mainProgram = "anytype";
@@ -137,4 +133,4 @@ buildNpmPackage {
     ];
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
