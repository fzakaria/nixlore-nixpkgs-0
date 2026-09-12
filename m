From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honey-home: move icon to spec-compliant location
Date: Sat, 12 Sep 2026 21:03:56 +0000
Message-ID: <562691.patch.982feea1316f@nixpkgs.nixlore.dev>
In-Reply-To: <562691@nixpkgs.nixlore.dev>
References: <562691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562691/commits/982feea1316f0b592c881cdeffbb7a81c4ee9fd8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honey-home/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/honey-home/package.nix b/pkgs/by-name/ho/honey-home/package.nix
index 709031683399..2459071374c2 100644
--- a/pkgs/by-name/ho/honey-home/package.nix
+++ b/pkgs/by-name/ho/honey-home/package.nix
@@ -65,14 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/share/pixmaps
     # generate a logo as the title logo in the readme is too wide for an app icon
     magick \
       res/tree_hive.png \
       res/hud_bee.png -gravity Center -geometry -8+15 -composite \
       res/hud_bee.png -gravity Center -geometry -24+8 -composite \
       honey-home-logo.png
-    install -Dm644 honey-home-logo.png $out/share/pixmaps/honey-home.png
+    install -Dm644 honey-home-logo.png $out/share/icons/hicolor/64x64/apps/honey-home.png
     rm honey-home-logo.png
     zip -9 -r honey-home.love ./*
     strip-nondeterminism --type zip honey-home.love
