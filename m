From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefont_ttf: enable strictDeps, structuredAttrs, use installFonts, finalAttrs
Date: Mon, 16 Nov 2026 13:51:11 +0000
Message-ID: <589025.patch.1e7a6d178dea@nixpkgs.nixlore.dev>
In-Reply-To: <589025@nixpkgs.nixlore.dev>
References: <589025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589025/commits/1e7a6d178dea901258b88f1dc3b03f533285b18c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefont_ttf/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fr/freefont_ttf/package.nix b/pkgs/by-name/fr/freefont_ttf/package.nix
index b1c2494dd70f..cdce0555360f 100644
--- a/pkgs/by-name/fr/freefont_ttf/package.nix
+++ b/pkgs/by-name/fr/freefont_ttf/package.nix
@@ -2,25 +2,22 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freefont-ttf";
   version = "20120503";
 
   src = fetchzip {
-    url = "mirror://gnu/freefont/freefont-ttf-${version}.zip";
+    url = "mirror://gnu/freefont/freefont-ttf-${finalAttrs.version}.zip";
     hash = "sha256-K3kVHGcDTxQ7N7XqSdwRObriVkBoBYPKHbyYrYvm7VU=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    mkdir -p $out/share/fonts/truetype
-    mv *.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  strictDeps = true;
+  __structuredAttrs = true;
 
   meta = {
     description = "GNU Free UCS Outline Fonts";
@@ -34,4 +31,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
-}
+})
