From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/autoUpgrade: skip for containers
Date: Fri, 02 Jan 2026 20:31:55 +0000
Message-ID: <476361.patch.70acb341a952@nixpkgs.nixlore.dev>
In-Reply-To: <476361@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361/commits/70acb341a9527ba67be082c24ddfa2b4fb0c3703
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: r-vdp <ramses@well-founded.dev>
---
 nixos/modules/tasks/auto-upgrade.nix | 33 ++++++++++++++++++----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 283249bcd27a..f0cbaa47c464 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -123,8 +123,8 @@ in
         '';
         defaultText = lib.literalExpression ''
           [
-            (config.system.build.initialRamdisk or null)
-            (config.system.build.kernel or null)
+            config.system.build.initialRamdisk
+            config.system.build.kernel
             config.hardware.firmware
             (pkgs.writeTextFile {
               name = "kernel-params";
@@ -222,16 +222,7 @@ in
 
     {
       system = {
-        autoUpgrade.rebootTriggers = [
-          (config.system.build.initialRamdisk or null)
-          (config.system.build.kernel or null)
-          config.hardware.firmware
-          (pkgs.writeTextFile {
-            name = "kernel-params";
-            text = lib.concatStringsSep " " config.boot.kernelParams;
-          })
-        ]
-        ++ config.system.switch.inhibitors;
+        autoUpgrade.rebootTriggers = config.system.switch.inhibitors;
 
         systemBuilderCommands = ''
           ln -s ${config.system.build.rebootTriggers} $out/reboot-triggers
@@ -244,8 +235,26 @@ in
       };
     }
 
+    (lib.mkIf (!config.boot.isContainer) {
+      system.autoUpgrade.rebootTriggers = [
+        config.system.build.initialRamdisk
+        config.system.build.kernel
+        config.hardware.firmware
+        (pkgs.writeTextFile {
+          name = "kernel-params";
+          text = lib.concatStringsSep " " config.boot.kernelParams;
+        })
+      ];
+    })
+
     (lib.mkIf cfg.enable {
       assertions = [
+        {
+          assertion = !config.boot.isContainer;
+          message = ''
+            The option 'system.autoUpgrade.enable' cannot be enabled for a container.
+          '';
+        }
         {
           assertion = !((cfg.channel != null) && (cfg.flake != null));
           message = ''
