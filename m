From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/thunar: add package and finalPackage option, minor cleanup
Date: Sun, 31 Aug 2025 14:05:53 +0000
Message-ID: <438916.patch.fd7afdec8380@nixpkgs.nixlore.dev>
In-Reply-To: <438916@nixpkgs.nixlore.dev>
References: <438916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438916/commits/fd7afdec8380761575d43390f30548b94b357348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/thunar.nix | 42 ++++++++++++++++---------------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/programs/thunar.nix b/nixos/modules/programs/thunar.nix
index 76da7d94c67c..2bdef002bef3 100644
--- a/nixos/modules/programs/thunar.nix
+++ b/nixos/modules/programs/thunar.nix
@@ -7,7 +7,6 @@
 
 let
   cfg = config.programs.thunar;
-
 in
 {
   meta = {
@@ -18,35 +17,38 @@ in
     programs.thunar = {
       enable = lib.mkEnableOption "Thunar, the Xfce file manager";
 
+      package = lib.mkPackageOption pkgs "thunar" { };
+
+      finalPackage = lib.mkOption {
+        type = lib.types.package;
+        default = cfg.package.override { thunarPlugins = cfg.plugins; };
+        visible = false;
+        readOnly = true;
+        description = "The resulting Thunar package, bundled with plugins";
+      };
+
       plugins = lib.mkOption {
         default = [ ];
         type = lib.types.listOf lib.types.package;
         description = "List of thunar plugins to install.";
         example = lib.literalExpression "with pkgs; [ thunar-archive-plugin thunar-volman ]";
       };
-
     };
   };
 
-  config = lib.mkIf cfg.enable (
-    let
-      package = pkgs.thunar.override { thunarPlugins = cfg.plugins; };
-
-    in
-    {
-      environment.systemPackages = [
-        package
-      ];
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.finalPackage
+    ];
 
-      services.dbus.packages = [
-        package
-      ];
+    services.dbus.packages = [
+      cfg.finalPackage
+    ];
 
-      systemd.packages = [
-        package
-      ];
+    systemd.packages = [
+      cfg.finalPackage
+    ];
 
-      programs.xfconf.enable = true;
-    }
-  );
+    programs.xfconf.enable = true;
+  };
 }
