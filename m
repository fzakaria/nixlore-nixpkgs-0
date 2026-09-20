From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: add kmscon support
Date: Sun, 20 Sep 2026 19:12:35 +0000
Message-ID: <565314.patch.a8fbcbf47f91@nixpkgs.nixlore.dev>
In-Reply-To: <565314@nixpkgs.nixlore.dev>
References: <565314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565314/commits/a8fbcbf47f91ad6e9494de9b1b3c4d26cc4b1759
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/display-managers/ly.nix  | 25 ++++++++++++++++++-
 nixos/tests/ly.nix                            | 20 +++++++++++++++
 2 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index c2cecc1d239c..0ead9cfde860 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -11,6 +11,7 @@ let
   xcfg = config.services.xserver;
   xdmcfg = xcfg.displayManager;
   cfg = config.services.displayManager.ly;
+  kmsconCfg = config.services.kmscon;
   xEnv = config.systemd.services.display-manager.environment;
 
   ly = cfg.package.override { x11Support = cfg.x11Support; };
@@ -60,11 +61,20 @@ let
 
   cfgFile = iniFmt.generate "config.ini" { globalSection = finalConfig; };
 
+  lyCommand = "exec ${lib.optionalString cfg.useKmscon "${lib.getExe kmsconCfg.package} --vt=tty${toString finalConfig.tty} --no-switchvt --no-libseat --login -- "}${lib.getExe ly}${lib.optionalString cfg.useKmscon " --use-kmscon-vt"}";
+
 in
 {
   options = {
     services.displayManager.ly = {
       enable = mkEnableOption "ly as the display manager";
+      useKmscon = mkOption {
+        description = "Whether to run Ly inside kmscon";
+        type = lib.types.bool;
+        default = kmsconCfg.enable;
+        defaultText = lib.literalExpression "config.services.kmscon.enable";
+      };
+
       x11Support = mkOption {
         description = "Whether to enable support for X11";
         type = lib.types.bool;
@@ -96,6 +106,12 @@ in
           ly auto-login requires that services.displayManager.defaultSession is set.
         '';
       }
+      {
+        assertion = cfg.useKmscon -> kmsconCfg.enable;
+        message = ''
+          services.displayManager.ly.useKmscon requires services.kmscon.enable.
+        '';
+      }
     ];
 
     security.pam.services = {
@@ -202,7 +218,7 @@ in
         enable = true;
         generic = {
           enable = true;
-          execCmd = "exec /run/current-system/sw/bin/ly";
+          execCmd = lyCommand;
         };
 
         # Set this here instead of 'defaultConfig' so users get eval
@@ -225,12 +241,19 @@ in
           "plymouth-quit-wait.service"
         ];
 
+        environment = lib.mkIf cfg.useKmscon {
+          XKB_CONFIG_ROOT = config.services.xserver.xkb.dir;
+        };
+
         serviceConfig = {
           Type = "idle";
           StandardInput = "tty";
           TTYPath = "/dev/tty${toString finalConfig.tty}";
           TTYReset = "yes";
           TTYVHangup = "yes";
+        }
+        // optionalAttrs cfg.useKmscon {
+          TTYVTDisallocate = "yes";
         };
       };
     };
diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
index 2d9303308001..1efc64132e08 100644
--- a/nixos/tests/ly.nix
+++ b/nixos/tests/ly.nix
@@ -42,6 +42,20 @@ in
       services.displayManager.defaultSession = "sway";
       programs.sway.enable = true;
     };
+  nodes.machineKmscon =
+    { ... }:
+    lib.attrsets.recursiveUpdate machineBase {
+      services.kmscon.enable = true;
+      services.displayManager.ly = {
+        x11Support = false;
+      };
+      services.displayManager.defaultSession = "sway";
+      services.displayManager.autoLogin = {
+        enable = true;
+        user = "alice";
+      };
+      programs.sway.enable = true;
+    };
 
   testScript =
     { nodes, ... }:
@@ -115,5 +129,11 @@ in
       machineNoX11.wait_for_file("/run/user/${toString user.uid}/sway-ipc.*.sock")
       machineNoX11.sleep(5)
       machineNoX11.screenshot("sway")
+
+      machineKmscon.wait_for_unit("display-manager.service")
+      machineKmscon.wait_until_succeeds("pgrep -x kmscon")
+      machineKmscon.wait_until_succeeds("pgrep -af ly | grep -- --use-kmscon-vt")
+      machineKmscon.wait_for_file("/run/user/${toString user.uid}/wayland-1")
+      machineKmscon.wait_for_file("/run/user/${toString user.uid}/sway-ipc.*.sock")
     '';
 }
