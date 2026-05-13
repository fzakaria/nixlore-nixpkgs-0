From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/suricata: add option extraArgs, runtime fixes
Date: Wed, 13 May 2026 23:57:40 +0000
Message-ID: <519957.patch.c3d24beb8c15@nixpkgs.nixlore.dev>
In-Reply-To: <519957@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957/commits/c3d24beb8c152aa7671f9f35af7c11283b657cb4
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the tests relied on machine.succeed which was failing due to
a missing socket file. Probably a race condition. Switched to using
machine.wait_until_succeeds with a 5 second timeout. Removed support for
specifying fwmarks as hexadecimal strings due to types.coercedTo
throwing errors. Added missing descriptions to options in settings.nfq.
---
 .../services/networking/suricata/default.nix  | 27 ++++++++++++++-----
 .../services/networking/suricata/settings.nix | 21 ++++++++++++---
 nixos/tests/suricata/af-packet.nix            |  2 +-
 nixos/tests/suricata/common.nix               |  2 +-
 nixos/tests/suricata/nfqueue.nix              |  7 ++++-
 5 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
index 89d8c4c0571a..205a87e1a276 100644
--- a/nixos/modules/services/networking/suricata/default.nix
+++ b/nixos/modules/services/networking/suricata/default.nix
@@ -152,7 +152,7 @@ in
 
     netfilterQueues = mkOption {
       type = types.listOf types.ints.u16;
-      default = [];
+      default = [ ];
       example = literalExpression ''
         [ 67 68 69 ];
       '';
@@ -160,6 +160,18 @@ in
         The netfilter queue numbers to listen on. They should be consecutive. Use in conjunction with `settings.nfq`.
       '';
     };
+
+    extraArgs = mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "-v"
+        "--simulate-ips"
+      ];
+      description = ''
+        Additional command-line arguments to pass to suricata.
+      '';
+    };
   };
 
   config =
@@ -194,7 +206,9 @@ in
     mkIf cfg.enable {
       assertions = [
         {
-          assertion = lib.xor ((builtins.length captureInterfaces) > 0) ((builtins.length netfilterQueuesSorted) > 0);
+          assertion = lib.xor ((builtins.length captureInterfaces) > 0) (
+            (builtins.length netfilterQueuesSorted) > 0
+          );
           message = "services.suricata.netfilterQueues is mutually exclusive with other capture modes (e.g. af-packet).";
         }
         {
@@ -209,7 +223,8 @@ in
           '';
         }
         {
-          assertion = if builtins.length captureInterfaces == 0 then listIsSequential netfilterQueuesSorted else true;
+          assertion =
+            if builtins.length captureInterfaces == 0 then listIsSequential netfilterQueuesSorted else true;
           message = "`services.suricata.netfilterQueues` must be consecutive (e.g. [ 5 6 7 8 ]).";
         }
       ];
@@ -289,12 +304,12 @@ in
               nfqueueOptions = lib.concatStringsSep " " (
                 map (s: "-q " + builtins.toString s) cfg.netfilterQueues
               );
+              extraOptions = lib.concatStringsSep " " cfg.extraArgs;
+              captureModeOptions = if cfg.settings.nfq != null then nfqueueOptions else interfaceOptions;
             in
             {
               ExecStartPre = "!${pkg}/bin/suricata -c ${cfg.configFile} -T";
-              ExecStart = "!${pkg}/bin/suricata -c ${cfg.configFile} ${
-                (if cfg.settings.nfq != null then nfqueueOptions else interfaceOptions)
-              }";
+              ExecStart = "!${pkg}/bin/suricata -c ${cfg.configFile} ${captureModeOptions} ${extraOptions}";
               Restart = "on-failure";
 
               User = cfg.settings.run-as.user;
diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
index b607840012d7..644bc40677c4 100644
--- a/nixos/modules/services/networking/suricata/settings.nix
+++ b/nixos/modules/services/networking/suricata/settings.nix
@@ -526,34 +526,47 @@ in
                 "route"
               ];
               default = "accept";
+              description = ''
+                The mode determines how packets are handled.
+                - `accept`: Suricata accepts or rejects the packet, and does not send it back through the kernel network stack.
+                - `repeat`: Suricata sends packets back through the kernel network stack after processing.
+                - `route`: Suricata sends packets to another netfilter queue.
+              '';
             };
             repeat-mark = mkOption {
-              type = types.either types.ints.u32 (types.coercedTo (types.str lib.fromHexString types.ints.u32));
+              type = types.ints.u32;
               default = 1;
+              description = "Firewall mark to apply to packets in repeat mode.";
             };
             repeat-mask = mkOption {
-              type = types.either types.ints.u32 (types.coercedTo (types.str lib.fromHexString types.ints.u32));
+              type = types.ints.u32;
               default = 1;
+              description = "Firewall mark mask to apply to packets in repeat mode.";
             };
             bypass-mark = mkOption {
-              type = types.either types.ints.u32 (types.coercedTo (types.str lib.fromHexString types.ints.u32));
+              type = types.ints.u32;
               default = 1;
+              description = "Firewall mark to apply to packets in bypass mode.";
             };
             bypass-mask = mkOption {
-              type = types.either types.ints.u32 (types.coercedTo (types.str lib.fromHexString types.ints.u32));
+              type = types.ints.u32;
               default = 1;
+              description = "Firewall mark mask to apply to packets in bypass mode";
             };
             route-queue = mkOption {
               type = types.ints.u16;
               default = 2;
+              description = "Netfilter queue to route packets to in route mode.";
             };
             batchcount = mkOption {
               type = types.int;
               default = 1;
+              description = "Process this many packets before sending a verdict (worker runmode only).";
             };
             fail-open = mkOption {
               type = types.bool;
               default = true;
+              description = "Whether to accept packets if Suricata is not able to keep pace.";
             };
           };
         });
diff --git a/nixos/tests/suricata/af-packet.nix b/nixos/tests/suricata/af-packet.nix
index 9eaea7d4cf67..81bf9136d012 100644
--- a/nixos/tests/suricata/af-packet.nix
+++ b/nixos/tests/suricata/af-packet.nix
@@ -19,7 +19,7 @@
     # check that configuration has been applied correctly with suricatasc
     with subtest("suricata configuration test"):
         ids.wait_for_unit("suricata.service")
-        assert '1' in ids.succeed("suricatasc -c 'iface-list' | ${pkgs.jq}/bin/jq .message.count")
+        assert '1' in ids.wait_until_succeeds("suricatasc -c 'iface-list' | ${pkgs.jq}/bin/jq .message.count", timeout=5)
 
     # test detection of events based on a static ruleset (output of id command)
     with subtest("suricata rule test"):
diff --git a/nixos/tests/suricata/common.nix b/nixos/tests/suricata/common.nix
index 11dbd7704561..f71979fa3ec4 100644
--- a/nixos/tests/suricata/common.nix
+++ b/nixos/tests/suricata/common.nix
@@ -1,7 +1,7 @@
 { lib, pkgs, ... }:
 {
   # shared configuration module for suricata tests. it not a NixOS test by itself.
-  meta.maintainers= with lib.maintainers; [ felbinger ];
+  meta.maintainers = with lib.maintainers; [ felbinger ];
 
   nodes = {
     ids = {
diff --git a/nixos/tests/suricata/nfqueue.nix b/nixos/tests/suricata/nfqueue.nix
index c9d8150228eb..7e1de28397b0 100644
--- a/nixos/tests/suricata/nfqueue.nix
+++ b/nixos/tests/suricata/nfqueue.nix
@@ -24,7 +24,12 @@
       '';
       services.suricata = {
         enable = true;
-        netfilterQueues = [ 100 101 102 103 ];
+        netfilterQueues = [
+          100
+          101
+          102
+          103
+        ];
         settings.nfq = {
           mode = "accept";
           fail-open = true;
