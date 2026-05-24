From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freefont_ttf: use installFonts
Date: Sun, 24 May 2026 21:31:44 +0000
Message-ID: <523782.patch.19302d48f36a@nixpkgs.nixlore.dev>
In-Reply-To: <523782@nixpkgs.nixlore.dev>
References: <523782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523782/commits/19302d48f36a22e3598246a3ece07917e1e5123d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefont_ttf/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fr/freefont_ttf/package.nix b/pkgs/by-name/fr/freefont_ttf/package.nix
index b1c2494dd70f..36ab6cdb1408 100644
--- a/pkgs/by-name/fr/freefont_ttf/package.nix
+++ b/pkgs/by-name/fr/freefont_ttf/package.nix
@@ -2,25 +2,19 @@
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
-
-    mkdir -p $out/share/fonts/truetype
-    mv *.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "GNU Free UCS Outline Fonts";
@@ -34,4 +28,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
-}
+})
