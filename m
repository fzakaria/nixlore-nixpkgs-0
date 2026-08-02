From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] cosmic-wallpapers: use compound license system
Date: Sun, 02 Aug 2026 22:05:54 +0000
Message-ID: <548595.patch.06a4125bce8c@nixpkgs.nixlore.dev>
In-Reply-To: <548595@nixpkgs.nixlore.dev>
References: <548595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548595/commits/06a4125bce8ca2b61681e22c9b56610a1163c4fd
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-wallpapers/package.nix | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
index ce5623ea2b27..e7ddf7330560 100644
--- a/pkgs/by-name/co/cosmic-wallpapers/package.nix
+++ b/pkgs/by-name/co/cosmic-wallpapers/package.nix
@@ -34,18 +34,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Wallpapers for the COSMIC Desktop Environment";
     homepage = "https://system76.com/cosmic";
-    license = with lib.licenses; [
-      # A_stormy_stellar_nursery_esa_379309.jpg: https://www.esa.int/ESA_Multimedia/Images/2017/06/A_stormy_stellar_nursery
-      # webb-inspired-wallpaper-system76.jpg
-      cc-by-40
+    license =
+      with lib.licenses;
+      AND [
+        # A_stormy_stellar_nursery_esa_379309.jpg: https://www.esa.int/ESA_Multimedia/Images/2017/06/A_stormy_stellar_nursery
+        # webb-inspired-wallpaper-system76.jpg
+        cc-by-40
 
-      # otherworldly_earth_nasa_ISS064-E-29444.jpg: https://earthobservatory.nasa.gov/image-use-policy
-      # phytoplankton_bloom_nasa_oli2_20240121.jpg: https://earthobservatory.nasa.gov/image-use-policy
-      # orion_nebula_nasa_heic0601a.jpg: https://hubblesite.org/copyright
-      # tarantula_nebula_nasa_PIA23646.jpg: https://webbtelescope.org/copyright
-      # round_moons_nasa.jpg: https://www.planetary.org/space-images/the-solar-systems-round-moons
-      publicDomain
-    ];
+        # otherworldly_earth_nasa_ISS064-E-29444.jpg: https://earthobservatory.nasa.gov/image-use-policy
+        # phytoplankton_bloom_nasa_oli2_20240121.jpg: https://earthobservatory.nasa.gov/image-use-policy
+        # orion_nebula_nasa_heic0601a.jpg: https://hubblesite.org/copyright
+        # tarantula_nebula_nasa_PIA23646.jpg: https://webbtelescope.org/copyright
+        # round_moons_nasa.jpg: https://www.planetary.org/space-images/the-solar-systems-round-moons
+        publicDomain
+      ];
     teams = [ lib.teams.cosmic ];
     platforms = lib.platforms.unix;
   };
