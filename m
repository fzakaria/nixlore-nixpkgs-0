From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmltoman: Fix executable shebangs
Date: Sun, 06 Dec 2026 15:09:48 +0000
Message-ID: <598342.patch.b21c7a820751@nixpkgs.nixlore.dev>
In-Reply-To: <598342@nixpkgs.nixlore.dev>
References: <598342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598342/commits/b21c7a820751c39a0834e52bbeb81e9a8a5d83a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce5ccec21a37bcaf572b7868779e32f38bb5442e)
---
 pkgs/by-name/xm/xmltoman/package.nix | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
index 754d33cb61bd..623acca6b97f 100644
--- a/pkgs/by-name/xm/xmltoman/package.nix
+++ b/pkgs/by-name/xm/xmltoman/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  makeWrapper,
   perlPackages,
   perl,
   installShellFiles,
@@ -21,6 +22,7 @@ stdenvNoCC.mkDerivation rec {
   nativeBuildInputs = [
     perl
     installShellFiles
+    makeWrapper
   ];
 
   buildInputs = [
@@ -33,17 +35,31 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    perl xmltoman xml/xmltoman.1.xml > xmltoman.1
-    perl xmltoman xml/xmlmantohtml.1.xml > xmlmantohtml.1
-    install -d $out/bin $out/share/xmltoman
-    install -m 0755 xmltoman xmlmantohtml $out/bin
+    mkdir -p $out/bin $out/share/xmltoman
+    install -m 0755 xmltoman xmlmantohtml "$out/bin"
+    patchShebangs "$out/bin/xmltoman" "$out/bin/xmlmantohtml"
+    wrapProgram "$out/bin/xmltoman" --set PERL5LIB $PERL5LIB
+    wrapProgram "$out/bin/xmlmantohtml" --set PERL5LIB $PERL5LIB
+
+    "$out/bin/xmltoman" xml/xmltoman.1.xml > xmltoman.1
+    "$out/bin/xmltoman" xml/xmlmantohtml.1.xml > xmlmantohtml.1
     install -m 0644 xmltoman.dtd xmltoman.css xmltoman.xsl $out/share/xmltoman
     installManPage *.1
 
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheckPhase
+
+    "$out/bin/xmltoman" <(echo '<xml/>')
+    "$out/bin/xmlmantohtml" <(echo '<xml/>')
+
+    runHook postInstallCheckPhase
+  '';
+
   meta = {
     description = "Two very simple scripts for converting xml to groff or html";
     homepage = "https://github.com/atsb/xmltoman";
