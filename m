From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/pelican-panel: add plugins.enable option
Date: Tue, 17 Nov 2026 18:30:19 +0000
Message-ID: <589604.patch.207467d7baf7@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604/commits/207467d7baf730a6d8c327f6bd3590eac5dad7c0
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 96c02cd18ba5..41753b43648f 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -10,7 +10,6 @@ let
   inherit (lib)
     mkOption
     mkEnableOption
-    mkPackageOption
     types
     maintainers
     generators
@@ -144,7 +143,16 @@ in
       description = "Webserver to serve Pelican Panel with. Set to `none` to configure it yourself.";
     };
 
-    package = mkPackageOption pkgs "pelican-panel" { };
+    package = mkOption {
+      type = types.package;
+      default =
+        if cfg.plugins.enable then
+          pkgs.pelican-panel.override { enablePlugins = true; }
+        else
+          pkgs.pelican-panel;
+      defaultText = lib.literalExpression "pkgs.pelican-panel";
+      description = "The pelican-panel package to use.";
+    };
 
     phpPackage = mkOption {
       type = types.package;
@@ -231,6 +239,10 @@ in
       type = types.path;
       description = "Path to a .env file containing secret configuration values. Merged before configuration at runtime so its values take precedence.";
     };
+
+    plugins = {
+      enable = mkEnableOption "pelican panel plugins";
+    };
   };
 
   config = mkIf cfg.enable {
