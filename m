From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-fonts: use installFonts
Date: Sun, 06 Sep 2026 17:23:44 +0000
Message-ID: <560611.patch.32047dffc332@nixpkgs.nixlore.dev>
In-Reply-To: <560611@nixpkgs.nixlore.dev>
References: <560611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560611/commits/32047dffc33215ed26f6021bcf217585c9d11a12
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerd-fonts/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
index b1620a44c173..20201a32846a 100644
--- a/pkgs/data/fonts/nerd-fonts/default.nix
+++ b/pkgs/data/fonts/nerd-fonts/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 let
@@ -49,6 +50,9 @@ let
 
       sourceRoot = ".";
 
+      nativeBuildInputs = [ installFonts ];
+      dontInstallFonts = true;
+
       installPhase =
         let
           dirName = lib.strings.concatStrings (lib.strings.splitString " " patchedName);
@@ -56,11 +60,8 @@ let
         ''
           runHook preInstall
 
-          dst_opentype=$out/share/fonts/opentype/NerdFonts/${dirName}
-          dst_truetype=$out/share/fonts/truetype/NerdFonts/${dirName}
-
-          find -name \*.otf -exec mkdir -p $dst_opentype \; -exec cp -p {} $dst_opentype \;
-          find -name \*.ttf -exec mkdir -p $dst_truetype \; -exec cp -p {} $dst_truetype \;
+          installFont otf $out/share/fonts/opentype/NerdFonts/${dirName}
+          installFont ttf $out/share/fonts/truetype/NerdFonts/${dirName}
 
           runHook postInstall
         '';
