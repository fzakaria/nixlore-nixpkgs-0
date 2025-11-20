From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] git-latexdiff: use versionCheckHook; wrap it properly
Date: Thu, 20 Nov 2025 06:44:30 +0000
Message-ID: <463389.patch.8d25cd9fc965@nixpkgs.nixlore.dev>
In-Reply-To: <463389@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389/commits/8d25cd9fc965a448b3f4cbf3a007578903b502eb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap it with coreutils & gnused for no errors in --help
---
 pkgs/by-name/gi/git-latexdiff/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git-latexdiff/package.nix b/pkgs/by-name/gi/git-latexdiff/package.nix
index 46972784aec3..fd181fe4a084 100644
--- a/pkgs/by-name/gi/git-latexdiff/package.nix
+++ b/pkgs/by-name/gi/git-latexdiff/package.nix
@@ -4,8 +4,10 @@
   fetchFromGitLab,
   installShellFiles,
   asciidoc,
-  git,
-  bash,
+  makeBinaryWrapper,
+  coreutils,
+  gnused,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,17 +32,25 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     asciidoc
+    makeBinaryWrapper
   ];
 
-  buildInputs = [
-    git
-    bash
+  nativeInstallCheckInputs = [
+    versionCheckHook
   ];
+  doInstallCheck = true;
 
   dontBuild = true;
 
   installPhase = ''
     installBin git-latexdiff
+    wrapProgram ''${!outputBin}/bin/git-latexdiff \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnused
+        ]
+      }
     make git-latexdiff.1
     installManPage git-latexdiff.1
   '';
