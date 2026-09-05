From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libertine: use installFonts
Date: Sat, 05 Sep 2026 22:11:28 +0000
Message-ID: <560340.patch.5505effaf457@nixpkgs.nixlore.dev>
In-Reply-To: <560340@nixpkgs.nixlore.dev>
References: <560340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560340/commits/5505effaf4571dcf297c52cd0933d65b7cd04343
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libertine/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libertine/package.nix b/pkgs/by-name/li/libertine/package.nix
index aebd1d9c47d9..07bb1abae230 100644
--- a/pkgs/by-name/li/libertine/package.nix
+++ b/pkgs/by-name/li/libertine/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fontforge,
+  installFonts,
 }:
 
 stdenv.mkDerivation {
@@ -16,9 +17,13 @@ stdenv.mkDerivation {
 
   sourceRoot = ".";
 
-  nativeBuildInputs = [ fontforge ];
+  nativeBuildInputs = [
+    fontforge
+    installFonts
+  ];
 
   dontConfigure = true;
+  dontInstallFonts = true;
 
   buildPhase = ''
     runHook preBuild
@@ -40,14 +45,12 @@ stdenv.mkDerivation {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-    install -m444 -Dt $out/share/fonts/opentype/public *.otf
-    install -m444 -Dt $out/share/fonts/truetype/public *.ttf
-    install -m444 -Dt $out/share/fonts/type1/public    *.pfb
-    install -m444 -Dt $out/share/texmf/fonts/enc       *.enc
-    install -m444 -Dt $out/share/texmf/fonts/map       *.map
-    runHook postInstall
+  postInstall = ''
+    installFont otf $out/share/fonts/opentype/public
+    installFont ttf $out/share/fonts/truetype/public
+    installFont pfb $out/share/fonts/type1/public
+    installFont enc $out/share/texmf/fonts/enc
+    installFont map $out/share/texmf/fonts/map
   '';
 
   meta = {
