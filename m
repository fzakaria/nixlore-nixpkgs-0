From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/48] nixos/networkd: guard boot.initrd.network reads with options check
Date: Tue, 07 Apr 2026 21:43:42 +0000
Message-ID: <507740.patch.37bf7b1230f0@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/37bf7b1230f0fb1eb9822e2cd4477932da2e58bd
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make networkd.nix evaluate when initrd-network.nix is not loaded.

The KeepConfiguration default and the systemd.network.enable propagation
read the real declared defaults when the option exists. The legacy
udhcpc assertion is conditionally included, instead of inventing a
literal fallback.
---
 nixos/modules/system/boot/networkd.nix | 27 ++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 4a22d6585eb9..1890f659965e 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   utils,
   ...
 }:
@@ -4281,7 +4282,7 @@ let
         with types;
         attrsOf (submodule {
           # Default in initrd is dhcp-on-stop, which is correct if flushBeforeStage2 = false
-          config = mkIf config.boot.initrd.network.flushBeforeStage2 {
+          config = mkIf (options ? boot.initrd.network && config.boot.initrd.network.flushBeforeStage2) {
             networkConfig.KeepConfiguration = mkDefault false;
           };
         });
@@ -4296,7 +4297,9 @@ let
       (commonConfig config.boot.initrd)
 
       {
-        systemd.network.enable = mkDefault config.boot.initrd.network.enable;
+        systemd.network.enable = mkDefault (
+          options ? boot.initrd.network && config.boot.initrd.network.enable
+        );
         systemd.contents = mkUnitFiles "/etc/" cfg;
 
         # Networkd link files are used early by udev to set up interfaces early.
@@ -4366,16 +4369,16 @@ in
   config = mkMerge [
     stage2Config
     (mkIf config.boot.initrd.systemd.enable {
-      assertions = [
-        {
-          assertion =
-            !config.boot.initrd.network.udhcpc.enable && config.boot.initrd.network.udhcpc.extraArgs == [ ];
-          message = ''
-            systemd stage 1 networking does not support 'boot.initrd.network.udhcpc'. Configure
-            DHCP with 'networking.*' options or with 'boot.initrd.systemd.network' options.
-          '';
-        }
-      ];
+      # Only assert against the legacy udhcpc options if initrd-network.nix is loaded;
+      # they don't exist otherwise.
+      assertions = lib.optional (options ? boot.initrd.network) {
+        assertion =
+          !config.boot.initrd.network.udhcpc.enable && config.boot.initrd.network.udhcpc.extraArgs == [ ];
+        message = ''
+          systemd stage 1 networking does not support 'boot.initrd.network.udhcpc'. Configure
+          DHCP with 'networking.*' options or with 'boot.initrd.systemd.network' options.
+        '';
+      };
 
       boot.initrd = stage1Config;
     })
