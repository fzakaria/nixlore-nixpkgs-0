From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] manifold: drop glm and skipped test
Date: Fri, 27 Feb 2026 16:05:54 +0000
Message-ID: <494851.patch.eff5ce4b15f2@nixpkgs.nixlore.dev>
In-Reply-To: <494851@nixpkgs.nixlore.dev>
References: <494851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494851/commits/eff5ce4b15f249cfa470fc0b6b2af66f7874d816
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: pca006132 <john.lck40@gmail.com>
---
 pkgs/by-name/ma/manifold/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index ecb2ac33d941..91a10d31c4a2 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -5,7 +5,6 @@
   cmake,
   clipper2,
   gtest,
-  glm,
   onetbb,
   python3Packages,
 }:
@@ -25,7 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtest
-    glm
     onetbb
   ];
 
@@ -38,9 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMANIFOLD_PAR=TBB"
   ];
 
-  excludedTestPatterns = lib.optionals stdenv.isDarwin [
-    # https://github.com/elalish/manifold/issues/1306
-    "Manifold.Simplify"
+  excludedTestPatterns = [
   ];
   doCheck = true;
   checkPhase = ''
