From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:18 +0000
Message-ID: <435551.patch.387e307a7d05@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/387e307a7d05cef563413c2f64ab9667ab2b68d2
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-back-gcc/package.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-back-gcc/package.nix b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
index ba82829bb432..b92a7e2d93be 100644
--- a/pkgs/by-name/gn/gnustep-back-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
@@ -1,15 +1,7 @@
 {
   lib,
   gobjcStdenv,
-  fetchzip,
-  cairo,
-  fontconfig,
-  freetype,
   gnustep-gui-gcc,
-  libXft,
-  libXmu,
-  pkg-config,
-  wrapGNUstepAppsHook,
   gnustep-back,
 }:
 
@@ -21,14 +13,11 @@ gobjcStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Generic backend for GNUstep (GCC environment)";
-    mainProgram = "gpbs";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
+    inherit (gnustep-back.meta) mainProgram homepage license platforms;
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
       matthewbauer
     ];
-    platforms = lib.platforms.linux;
   };
 })
