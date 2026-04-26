From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dunst: generate config in INI instead of TOML
Date: Sun, 26 Apr 2026 08:54:16 +0000
Message-ID: <513634.patch.8e6ccfbdaa28@nixpkgs.nixlore.dev>
In-Reply-To: <513634@nixpkgs.nixlore.dev>
References: <513634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513634/commits/8e6ccfbdaa28b599737e3f05b8caaa654c6d485c
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround for #513610
---
 nixos/modules/services/desktops/dunst.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index a1198f828021..ca9014dfa764 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  toml = pkgs.formats.toml { };
+  ini = pkgs.formats.ini { };
   cfg = config.services.dunst;
 in
 {
@@ -22,7 +22,7 @@ in
     };
 
     settings = lib.mkOption {
-      type = toml.type;
+      type = ini.type;
       default = { };
       description = "Dunst configuration, see dunst(5)";
       example = lib.literalExpression ''
@@ -69,7 +69,7 @@ in
 
     environment = {
       systemPackages = [ cfg.package ];
-      etc."xdg/dunst/dunstrc".source = toml.generate "dunstrc" cfg.settings;
+      etc."xdg/dunst/dunstrc".source = ini.generate "dunstrc" cfg.settings;
     };
 
     services.dbus.packages = [ cfg.package ];
