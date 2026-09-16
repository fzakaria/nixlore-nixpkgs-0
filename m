From: "EKHH" <90589480+ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: respect mkDefault and fix defaultText
Date: Wed, 16 Sep 2026 23:41:11 +0000
Message-ID: <564052.patch.b1fb1aa9a259@nixpkgs.nixlore.dev>
In-Reply-To: <564052@nixpkgs.nixlore.dev>
References: <564052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564052/commits/b1fb1aa9a259546061f57f96c5d15b8240cd73bd
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, mkDefault would be ignored for the wallpapers option in user
configuration due to its existing use in the module; too, the option
default was not shown as default but instead displayed as example text.
This fixes both issues.
---
 nixos/modules/system/boot/loader/limine/limine.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index e1121f7c5f47..4be3063674fe 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -259,8 +259,8 @@ in
 
     style = {
       wallpapers = lib.mkOption {
-        default = [ ];
-        example = lib.literalExpression "[ pkgs.nixos-artwork.wallpapers.simple-dark-gray-bootloader.gnomeFilePath ]";
+        default = [ defaultWallpaper ];
+        defaultText = lib.literalExpression "[ pkgs.nixos-artwork.wallpapers.simple-dark-gray-bootloader.gnomeFilePath ]";
         type = lib.types.listOf lib.types.path;
         description = ''
           A list of wallpapers.
@@ -281,7 +281,8 @@ in
       };
 
       backdrop = lib.mkOption {
-        default = null;
+        default = if (cfg.style.wallpapers == [ defaultWallpaper ]) then "2F302F" else null;
+        defaultText = lib.literalMD "`2F302F` for the default wallpaper, `null` otherwise.";
         example = "7EBAE4";
         type = lib.types.nullOr lib.types.str;
         description = ''
@@ -426,13 +427,6 @@ in
   };
 
   config = lib.mkMerge [
-    {
-      boot.loader.limine.style.wallpapers = lib.mkDefault [ defaultWallpaper ];
-    }
-    (lib.mkIf (cfg.style.wallpapers == [ defaultWallpaper ]) {
-      boot.loader.limine.style.backdrop = lib.mkDefault "2F302F";
-      boot.loader.limine.style.wallpaperStyle = lib.mkDefault "stretched";
-    })
     (lib.mkIf cfg.enable {
       assertions = [
         {
