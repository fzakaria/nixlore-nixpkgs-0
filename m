From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-awesome: use installFonts
Date: Sun, 06 Sep 2026 17:43:29 +0000
Message-ID: <560619.patch.7585015a0f80@nixpkgs.nixlore.dev>
In-Reply-To: <560619@nixpkgs.nixlore.dev>
References: <560619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560619/commits/7585015a0f80a9027570631ff130725e23f106ba
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/font-awesome/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
index 5e98e045701e..eae5c5b8fe24 100644
--- a/pkgs/data/fonts/font-awesome/default.nix
+++ b/pkgs/data/fonts/font-awesome/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 let
   font-awesome =
@@ -10,7 +11,7 @@ let
       hash,
       rev ? version,
     }:
-    stdenvNoCC.mkDerivation {
+    stdenvNoCC.mkDerivation (finalAttrs: {
       pname = "font-awesome";
       inherit version;
 
@@ -20,13 +21,10 @@ let
         inherit rev hash;
       };
 
-      installPhase = ''
-        runHook preInstall
+      nativeBuildInputs = [ installFonts ];
+      dontInstallWebfonts = true;
 
-        install -m444 -Dt $out/share/fonts/opentype {fonts,otfs}/*.otf
-
-        runHook postInstall
-      '';
+      sourceRoot = "${finalAttrs.src.name}/${if version == "4.7.0" then "fonts" else "otfs"}";
 
       meta = {
         description = "Font Awesome - OTF font";
@@ -42,7 +40,7 @@ let
           johnazoidberg
         ];
       };
-    };
+    });
 in
 {
   # Keeping version 4 and 5 because version 6 is incompatible for some icons. That
