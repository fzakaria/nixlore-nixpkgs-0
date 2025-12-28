From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texlab: prefer finalAttrs over rec
Date: Sun, 28 Dec 2025 22:12:03 +0000
Message-ID: <474896.patch.eb1879f5c0f5@nixpkgs.nixlore.dev>
In-Reply-To: <474896@nixpkgs.nixlore.dev>
References: <474896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474896/commits/eb1879f5c0f56d7a455f7397e98da7a033541889
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texlab/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/texlab/package.nix b/pkgs/by-name/te/texlab/package.nix
index f098a0649281..7027ebf3f7d9 100644
--- a/pkgs/by-name/te/texlab/package.nix
+++ b/pkgs/by-name/te/texlab/package.nix
@@ -12,14 +12,14 @@
 let
   isCross = stdenv.hostPlatform != stdenv.buildPlatform;
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "texlab";
   version = "5.25.0";
 
   src = fetchFromGitHub {
     owner = "latex-lsp";
     repo = "texlab";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-UI88DQjLRJRPgKX3A+PoLNzgm/9uJeNERTrzh5mnAEk=";
   };
 
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Implementation of the Language Server Protocol for LaTeX";
     homepage = "https://github.com/latex-lsp/texlab";
-    changelog = "https://github.com/latex-lsp/texlab/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/latex-lsp/texlab/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       doronbehar
@@ -56,4 +56,4 @@ rustPlatform.buildRustPackage rec {
     platforms = lib.platforms.all;
     mainProgram = "texlab";
   };
-}
+})
