From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/hardware/uni-sync: add configFile option and systemd service
Date: Sun, 26 Oct 2025 08:28:08 +0000
Message-ID: <455752.patch.8927d8ce2ced@nixpkgs.nixlore.dev>
In-Reply-To: <455752@nixpkgs.nixlore.dev>
References: <455752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455752/commits/8927d8ce2cedd6218fdfa12ac20fde0f7f167f6b
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/uni-sync.nix | 39 +++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/hardware/uni-sync.nix b/nixos/modules/hardware/uni-sync.nix
index 2fc93772562d..131e10c94d3b 100644
--- a/nixos/modules/hardware/uni-sync.nix
+++ b/nixos/modules/hardware/uni-sync.nix
@@ -4,8 +4,16 @@
   pkgs,
   ...
 }:
-with lib;
 let
+  inherit (lib)
+    maintainers
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    literalExpression
+    types
+    mkIf
+    ;
   cfg = config.hardware.uni-sync;
 in
 {
@@ -103,8 +111,8 @@ in
                     };
                     speed = mkOption {
                       type = types.int;
-                      default = "50";
-                      example = "100";
+                      default = 50;
+                      example = 100;
                       description = "Fan speed as percentage (clamped between 0 and 100).";
                     };
                   };
@@ -115,14 +123,29 @@ in
         }
       );
     };
+
+    configFile = mkOption {
+      type = types.nullOr types.path;
+      default =
+        if cfg.devices == [ ] then
+          null
+        else
+          builtins.toFile "uni-sync.json" (builtins.toJSON { configs = cfg.devices; });
+      defaultText = "Generated from `config.hardware.uni-sync.devices`";
+      description = "Configuration file to be mounted at `/etc/uni-sync/uni-sync.json`.";
+    };
   };
 
   config = mkIf cfg.enable {
-    environment.etc."uni-sync/uni-sync.json".text = mkIf (cfg.devices != [ ]) (
-      builtins.toJSON { configs = cfg.devices; }
-    );
-
     environment.systemPackages = [ cfg.package ];
-    services.udev.packages = [ cfg.package ];
+
+    environment.etc."uni-sync/uni-sync.json".source = mkIf (cfg.configFile != null) cfg.configFile;
+
+    systemd.services.uni-sync = {
+      description = "Uni-Sync service";
+      serviceConfig.ExecStart = "${lib.getExe cfg.package}";
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ cfg.configFile ];
+    };
   };
 }
