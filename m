From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vista-fonts-cht: use installFonts
Date: Tue, 08 Sep 2026 21:57:06 +0000
Message-ID: <561433.patch.b2a47f3fcb31@nixpkgs.nixlore.dev>
In-Reply-To: <561433@nixpkgs.nixlore.dev>
References: <561433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561433/commits/b2a47f3fcb31bda539f6800c3ca5abc92b698cc1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts-cht/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vista-fonts-cht/package.nix b/pkgs/by-name/vi/vista-fonts-cht/package.nix
index eeffdccd0455..e0dd5dd70eb7 100644
--- a/pkgs/by-name/vi/vista-fonts-cht/package.nix
+++ b/pkgs/by-name/vi/vista-fonts-cht/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   cabextract,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -14,7 +15,10 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-fSnbbxlMPzbhFSQyKxQaS5paiWji8njK7tS8Eppsj6g=";
   };
 
-  nativeBuildInputs = [ cabextract ];
+  nativeBuildInputs = [
+    cabextract
+    installFonts
+  ];
 
   unpackPhase = ''
     runHook preUnpack
@@ -27,9 +31,6 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-
     # Set up no-op font configs to override any aliases set up by
     # other packages.
     mkdir -p $out/etc/fonts/conf.d
