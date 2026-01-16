From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pop-gtk-theme: fix cross compilation
Date: Fri, 16 Jan 2026 00:16:26 +0000
Message-ID: <480532.patch.2bfc8a91e9c1@nixpkgs.nixlore.dev>
In-Reply-To: <480532@nixpkgs.nixlore.dev>
References: <480532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480532/commits/2bfc8a91e9c1c8650e013f87d84570911970c611
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop-gtk-theme/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pop-gtk-theme/package.nix b/pkgs/by-name/po/pop-gtk-theme/package.nix
index 1fd06b2dcb3b..54248c16162b 100644
--- a/pkgs/by-name/po/pop-gtk-theme/package.nix
+++ b/pkgs/by-name/po/pop-gtk-theme/package.nix
@@ -13,6 +13,7 @@
   librsvg,
   python3,
   buildPackages,
+  pkgsBuildBuild,
 }:
 
 stdenv.mkDerivation {
@@ -31,8 +32,6 @@ stdenv.mkDerivation {
     ninja
     sassc
     gtk3
-    inkscape
-    optipng
     python3
   ];
 
@@ -45,15 +44,20 @@ stdenv.mkDerivation {
     gtk-engine-murrine
   ];
 
+  depsBuildBuild = [
+    inkscape
+    optipng
+  ];
+
   postPatch = ''
     patchShebangs .
 
     for file in $(find -name render-\*.sh); do
       substituteInPlace "$file" \
         --replace 'INKSCAPE="/usr/bin/inkscape"' \
-                  'INKSCAPE="${buildPackages.inkscape}/bin/inkscape"' \
+                  'INKSCAPE="${pkgsBuildBuild.inkscape}/bin/inkscape"' \
         --replace 'OPTIPNG="/usr/bin/optipng"' \
-                  'OPTIPNG="${buildPackages.optipng}/bin/optipng"'
+                  'OPTIPNG="${pkgsBuildBuild.optipng}/bin/optipng"'
     done
   '';
 
