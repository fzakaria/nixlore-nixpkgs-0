From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] git-latexdiff: install manual page
Date: Thu, 20 Nov 2025 06:44:29 +0000
Message-ID: <463389.patch.9f79fd7ec187@nixpkgs.nixlore.dev>
In-Reply-To: <463389@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389/commits/9f79fd7ec187f0dfc2110c2f7eb1f3b14e5b8c9a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-latexdiff/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gi/git-latexdiff/package.nix b/pkgs/by-name/gi/git-latexdiff/package.nix
index 9c62b950777c..46972784aec3 100644
--- a/pkgs/by-name/gi/git-latexdiff/package.nix
+++ b/pkgs/by-name/gi/git-latexdiff/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   installShellFiles,
+  asciidoc,
   git,
   bash,
 }:
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    asciidoc
   ];
 
   buildInputs = [
@@ -39,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     installBin git-latexdiff
+    make git-latexdiff.1
+    installManPage git-latexdiff.1
   '';
 
   meta = {
