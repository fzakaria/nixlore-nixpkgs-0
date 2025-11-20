From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] git-latexdiff: use installShellFiles
Date: Thu, 20 Nov 2025 06:44:28 +0000
Message-ID: <463389.patch.95c75a44b5d3@nixpkgs.nixlore.dev>
In-Reply-To: <463389@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389/commits/95c75a44b5d3aee003e6a94a7d4d3b27bc079e87
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-latexdiff/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-latexdiff/package.nix b/pkgs/by-name/gi/git-latexdiff/package.nix
index 5afe2e663242..9c62b950777c 100644
--- a/pkgs/by-name/gi/git-latexdiff/package.nix
+++ b/pkgs/by-name/gi/git-latexdiff/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  installShellFiles,
   git,
   bash,
 }:
@@ -25,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs git-latexdiff
   '';
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   buildInputs = [
     git
     bash
@@ -33,9 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $prefix/bin
-    mv git-latexdiff $prefix/bin
-    chmod +x $prefix/bin/git-latexdiff
+    installBin git-latexdiff
   '';
 
   meta = {
