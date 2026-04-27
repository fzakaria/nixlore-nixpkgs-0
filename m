From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dunst: fix config format
Date: Mon, 27 Apr 2026 11:25:26 +0000
Message-ID: <513983.patch.2ef4f67a5c56@nixpkgs.nixlore.dev>
In-Reply-To: <513983@nixpkgs.nixlore.dev>
References: <513983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513983/commits/2ef4f67a5c56aa589b54531f36cac33419586acc
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dunst expects config values to be double quoted, toml uses singe quotes,
ini does not uses quotes at all

Upstream dust even calls it file for the config parser. `ini.c`:
https://github.com/dunst-project/dunst/blob/master/src/ini.c
---
 nixos/modules/services/desktops/dunst.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index a1198f828021..5713a300347e 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  toml = pkgs.formats.toml { };
+  gitIni = pkgs.formats.gitIni { };
   cfg = config.services.dunst;
 in
 {
@@ -22,7 +22,7 @@ in
     };
 
     settings = lib.mkOption {
-      type = toml.type;
+      type = gitIni.type;
       default = { };
       description = "Dunst configuration, see dunst(5)";
       example = lib.literalExpression ''
@@ -69,7 +69,7 @@ in
 
     environment = {
       systemPackages = [ cfg.package ];
-      etc."xdg/dunst/dunstrc".source = toml.generate "dunstrc" cfg.settings;
+      etc."xdg/dunst/dunstrc".source = gitIni.generate "dunstrc" cfg.settings;
     };
 
     services.dbus.packages = [ cfg.package ];
