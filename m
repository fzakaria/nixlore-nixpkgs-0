From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] nixos/systemd: explicitly set systemd.settings.Manager.Default*Accounting
Date: Sat, 19 Jul 2025 15:33:59 +0000
Message-ID: <426692.patch.265152f770a8@nixpkgs.nixlore.dev>
In-Reply-To: <426692@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692/commits/265152f770a8ccd503bd93f5638d0c68aff82536
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 38 ++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 0da75aa40b03..c5317b1c40af 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -424,6 +424,38 @@ in
       '';
       type = lib.types.submodule {
         freeformType = types.attrsOf unitOption;
+        options = {
+          DefaultCPUAccounting = mkOption {
+            type = types.bool;
+            default = cfg.enableCgroupAccounting;
+            defaultText = lib.literalExpression "config.systemd.enableCgroupAccounting";
+            description = "Turn on CPU usage accounting";
+          };
+
+          DefaultIOAccounting = mkOption {
+            type = types.bool;
+            default = cfg.enableCgroupAccounting;
+            defaultText = lib.literalExpression "config.systemd.enableCgroupAccounting";
+            description = "Turn on Block I/O accounting.";
+          };
+
+          DefaultBlockIOAccounting = mkOption {
+            type = types.bool;
+            default = cfg.enableCgroupAccounting;
+            defaultText = lib.literalExpression "config.systemd.enableCgroupAccounting";
+            description = "(Deprecated since systemd 252).";
+          };
+
+          DefaultIPAccounting = mkOption {
+            type = types.bool;
+            default = cfg.enableCgroupAccounting;
+            defaultText = lib.literalExpression "config.systemd.enableCgroupAccounting";
+            description = ''
+              If true, turns on IPv4 and IPv6 network traffic accounting for packets sent or received by the unit. When
+              this option is turned on, all IPv4 and IPv6 sockets created by any process are accounted for.
+            '';
+          };
+        };
       };
       example = {
         WatchdogDevice = "/dev/watchdog";
@@ -599,12 +631,6 @@ in
 
         "systemd/system.conf".text = ''
           [Manager]
-          ${optionalString cfg.enableCgroupAccounting ''
-            DefaultCPUAccounting=yes
-            DefaultIOAccounting=yes
-            DefaultBlockIOAccounting=yes
-            DefaultIPAccounting=yes
-          ''}
           ${attrsToSection cfg.settings.Manager}
         '';
 
