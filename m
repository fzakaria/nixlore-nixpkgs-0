From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultimate-oldschool-pc-font-pack: use installFonts
Date: Mon, 07 Sep 2026 22:23:43 +0000
Message-ID: <561061.patch.7e3fd871ba2e@nixpkgs.nixlore.dev>
In-Reply-To: <561061@nixpkgs.nixlore.dev>
References: <561061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561061/commits/7e3fd871ba2e239cf7e4f8e0b9831e38ea3e1e09
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ul/ultimate-oldschool-pc-font-pack/package.nix     | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ul/ultimate-oldschool-pc-font-pack/package.nix b/pkgs/by-name/ul/ultimate-oldschool-pc-font-pack/package.nix
index 451b0e5d255c..c3c5b988c673 100644
--- a/pkgs/by-name/ul/ultimate-oldschool-pc-font-pack/package.nix
+++ b/pkgs/by-name/ul/ultimate-oldschool-pc-font-pack/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,14 +15,7 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-54U8tZzvivTSOgmGesj9QbIgkSTm9w4quMhsuEc0Xy4=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    cp */*.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Ultimate Oldschool PC Font Pack (TTF Fonts)";
