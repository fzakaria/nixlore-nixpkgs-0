From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cozette: use installFonts hook
Date: Sun, 07 Jun 2026 18:49:47 +0000
Message-ID: <529223.patch.cdea372f1b22@nixpkgs.nixlore.dev>
In-Reply-To: <529223@nixpkgs.nixlore.dev>
References: <529223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529223/commits/cdea372f1b222d4d3139ec8f66b3501556e7a270
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozette/package.nix | 26 ++++++++++----------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix
index 7e2bcf5fd033..a772272ea4dc 100644
--- a/pkgs/by-name/co/cozette/package.nix
+++ b/pkgs/by-name/co/cozette/package.nix
@@ -5,6 +5,7 @@
   writeText,
   bdf2psf,
   codepoints ? (import ./default-codepoints.nix),
+  installFonts,
 }:
 
 let
@@ -14,6 +15,11 @@ stdenvNoCC.mkDerivation rec {
   pname = "cozette";
   version = "1.30.0";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchzip {
     url = "https://github.com/the-moonwitch/Cozette/releases/download/v.${version}/CozetteFonts-v-${
       builtins.replaceStrings [ "." ] [ "-" ] version
@@ -21,7 +27,10 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-Njh6V5wTBKM/1QKmPwG1qiOYyAJSVQXLTBLN03V6DaE=";
   };
 
-  nativeBuildInputs = [ bdf2psf ];
+  nativeBuildInputs = [
+    bdf2psf
+    installFonts
+  ];
 
   postBuild = ''
     # Confine Powerline left divider symbols to strictly 6 pixels wide
@@ -35,21 +44,6 @@ stdenvNoCC.mkDerivation rec {
     bdf2psf --fb cozette_hidpi.bdf ${bdf2psf}/share/bdf2psf/standard.equivalents ${codepoints_set} 512 cozette12x26.psfu
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 *.otf -t $out/share/fonts/opentype
-    install -Dm644 *.bdf -t $out/share/fonts/misc
-    install -Dm644 *.otb -t $out/share/fonts/misc
-    install -Dm644 *.woff -t $out/share/fonts/woff
-    install -Dm644 *.woff2 -t $out/share/fonts/woff2
-
-    install -Dm644 *.psfu -t "$out/share/consolefonts/"
-
-    runHook postInstall
-  '';
-
   meta = {
     description = "Bitmap programming font optimized for coziness";
     homepage = "https://github.com/the-moonwitch/cozette";
