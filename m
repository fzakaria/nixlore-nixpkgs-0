From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] public-sans: use installFonts
Date: Mon, 04 May 2026 20:59:52 +0000
Message-ID: <516635.patch.ed7147b32bb7@nixpkgs.nixlore.dev>
In-Reply-To: <516635@nixpkgs.nixlore.dev>
References: <516635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516635/commits/ed7147b32bb77a0e73f455cdf9b366a8af9cfe0d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/public-sans/package.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pu/public-sans/package.nix b/pkgs/by-name/pu/public-sans/package.nix
index 73ef40dbcb04..5fcfd01cfd8a 100644
--- a/pkgs/by-name/pu/public-sans/package.nix
+++ b/pkgs/by-name/pu/public-sans/package.nix
@@ -2,33 +2,32 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "public-sans";
   version = "2.001";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchzip {
-    url = "https://github.com/uswds/public-sans/releases/download/v${version}/public-sans-v${version}.zip";
+    url = "https://github.com/uswds/public-sans/releases/download/v${finalAttrs.version}/public-sans-v${finalAttrs.version}.zip";
     stripRoot = false;
     hash = "sha256-XFs/UMXI/kdrW+53t8Mj26+Rn5p+LQ6KW2K2/ShoIag=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 */*/*.otf -t $out/share/fonts/opentype
-    install -Dm644 */*/*.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Strong, neutral, principles-driven, open source typeface for text or display";
     homepage = "https://public-sans.digital.gov/";
-    changelog = "https://github.com/uswds/public-sans/raw/v${version}/FONTLOG.txt";
+    changelog = "https://github.com/uswds/public-sans/raw/v${finalAttrs.version}/FONTLOG.txt";
     license = lib.licenses.ofl;
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
