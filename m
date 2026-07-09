From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] rPackages.sodium: move dependencies
Date: Thu, 09 Jul 2026 14:50:16 +0000
Message-ID: <540016.patch.d39b1fa954bb@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/d39b1fa954bb7cfbe35b6504fad3cb1b9653b653
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6ea2c5f43134..a1226db57a9e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -635,6 +635,7 @@ let
       gfortran
       gettext
     ];
+    sodium = [ pkgs.pkg-config ];
     lwgeom = with pkgs; [
       pkg-config
       geos # for geos-config
@@ -1226,6 +1227,7 @@ let
       cgl
       clp
     ];
+    sodium = [ pkgs.libsodium ];
     gdalcubes = with pkgs; [
       proj.dev
       gdal
@@ -2937,15 +2939,11 @@ let
       '';
     });
 
-    sodium = old.sodium.overrideAttrs (
-      attrs: with pkgs; {
-        preConfigure = ''
-          patchShebangs configure
-        '';
-        nativeBuildInputs = [ pkg-config ] ++ attrs.nativeBuildInputs;
-        buildInputs = [ libsodium.dev ] ++ attrs.buildInputs;
-      }
-    );
+    sodium = old.sodium.overrideAttrs (attrs: {
+      preConfigure = ''
+        patchShebangs configure
+      '';
+    });
 
     keyring = old.keyring.overrideAttrs (attrs: {
       preConfigure = ''
