From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mplus-outline-fonts: use installFonts
Date: Mon, 18 May 2026 15:52:10 +0000
Message-ID: <521626.patch.c01bebe4a52c@nixpkgs.nixlore.dev>
In-Reply-To: <521626@nixpkgs.nixlore.dev>
References: <521626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521626/commits/c01bebe4a52cfc7f5b2140b9f0f3e9d94ac1db58
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fonts/mplus-outline-fonts/default.nix     | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
index d9fcbcbfec75..bf56b2bdf339 100644
--- a/pkgs/data/fonts/mplus-outline-fonts/default.nix
+++ b/pkgs/data/fonts/mplus-outline-fonts/default.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   fetchFromGitHub,
+  installFonts,
 }:
 
 let
@@ -18,13 +19,7 @@ in
       hash = "sha256-ROuXO0tq/1dN5FTbEF3cI+Z0nCKUc0vZyx4Nc05M3Xk=";
     };
 
-    installPhase = ''
-      runHook preInstall
-
-      install -m444 -Dt $out/share/fonts/truetype/${pname} *.ttf
-
-      runHook postInstall
-    '';
+    nativeBuildInputs = [ installFonts ];
 
     meta = {
       description = "M+ Outline Fonts (legacy OSDN release)";
@@ -46,15 +41,7 @@ in
       hash = "sha256-jzDDUs1dKjqNjsMeTA2/4vm+akIisnOuE2mPQS7IDSA=";
     };
 
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share/fonts/{truetype,opentype}/${pname}
-      mv fonts/ttf/* $out/share/fonts/truetype/${pname}
-      mv fonts/otf/* $out/share/fonts/opentype/${pname}
-
-      runHook postInstall
-    '';
+    nativeBuildInputs = [ installFonts ];
 
     meta = {
       description = "M+ Outline Fonts (GitHub release)";
