From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arx-libertatis: don't link with ld.gold
Date: Thu, 10 Dec 2026 09:23:38 +0000
Message-ID: <600252.patch.e38b72ab87bd@nixpkgs.nixlore.dev>
In-Reply-To: <600252@nixpkgs.nixlore.dev>
References: <600252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600252/commits/e38b72ab87bd146e90a1df9dff4e5247495e9fb0
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

USE_LDGOLD defaults to ON; GNU gold is deprecated so avoid linking with
it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ar/arx-libertatis/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/arx-libertatis/package.nix b/pkgs/by-name/ar/arx-libertatis/package.nix
index 960fafc36e5a..dcafcb231e04 100644
--- a/pkgs/by-name/ar/arx-libertatis/package.nix
+++ b/pkgs/by-name/ar/arx-libertatis/package.nix
@@ -67,9 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals stdenv.hostPlatform.isLinux [ gdb ];
 
   cmakeFlags = [
-    "-DDATA_DIR_PREFIXES=$out/share"
-    "-DImageMagick_convert_EXECUTABLE=${imagemagick.out}/bin/convert"
-    "-DImageMagick_mogrify_EXECUTABLE=${imagemagick.out}/bin/mogrify"
+    (lib.cmakeFeature "DATA_DIR_PREFIXES" "$out/share")
+    (lib.cmakeFeature "ImageMagick_convert_EXECUTABLE" "${imagemagick.out}/bin/convert")
+    (lib.cmakeFeature "ImageMagick_mogrify_EXECUTABLE" "${imagemagick.out}/bin/mogrify")
+    (lib.cmakeBool "USE_LDGOLD" false)
   ];
 
   dontWrapQtApps = true;
@@ -91,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
       developed by Arkane Studios.
     '';
     homepage = "https://arx-libertatis.org/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ rnhmjoj ];
     platforms = platforms.linux;
   };
