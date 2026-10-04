From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/yazi: add finalPackage
Date: Sun, 04 Oct 2026 22:48:10 +0000
Message-ID: <570308.patch.69a5f5e4483e@nixpkgs.nixlore.dev>
In-Reply-To: <570308@nixpkgs.nixlore.dev>
References: <570308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570308/commits/69a5f5e4483e69643aeea2c8faa11b22140fb28e
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/yazi.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
index ffab1747d991..cba5c79985c6 100644
--- a/nixos/modules/programs/yazi.nix
+++ b/nixos/modules/programs/yazi.nix
@@ -23,6 +23,21 @@ in
 
     package = lib.mkPackageOption pkgs "yazi" { };
 
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      default = cfg.package.override {
+        inherit (cfg)
+          settings
+          initLua
+          plugins
+          flavors
+          ;
+      };
+      visible = false;
+      readOnly = true;
+      description = "The resulting yazi package, bundled with settings, initLua, plugins and flavors";
+    };
+
     settings = lib.mkOption {
       type =
         with lib.types;
@@ -100,16 +115,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [
-      (cfg.package.override {
-        inherit (cfg)
-          settings
-          initLua
-          plugins
-          flavors
-          ;
-      })
-    ];
+    environment.systemPackages = [ cfg.finalPackage ];
   };
 
   meta = {
