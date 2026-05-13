From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/suricata: add nfqueue capture mode support
Date: Wed, 13 May 2026 23:57:37 +0000
Message-ID: <519957.patch.dfbb8ceeb151@nixpkgs.nixlore.dev>
In-Reply-To: <519957@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957/commits/dfbb8ceeb151f4209d3f3fd5e9ed1a210694e18b
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suricata supports integration with iptables and nftables. Such an
integration is useful for controlling which packets go to Suricata and
distributing the firewall ruleset outside of iptables/nftables only. The
current module does not expose options to enable this mode.
---
 .../services/networking/suricata/default.nix  | 45 +++++++++++++++++--
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
index 2e17655fc1e8..89d8c4c0571a 100644
--- a/nixos/modules/services/networking/suricata/default.nix
+++ b/nixos/modules/services/networking/suricata/default.nix
@@ -149,6 +149,17 @@ in
         List of rules that should be disabled.
       '';
     };
+
+    netfilterQueues = mkOption {
+      type = types.listOf types.ints.u16;
+      default = [];
+      example = literalExpression ''
+        [ 67 68 69 ];
+      '';
+      description = ''
+        The netfilter queue numbers to listen on. They should be consecutive. Use in conjunction with `settings.nfq`.
+      '';
+    };
   };
 
   config =
@@ -167,19 +178,40 @@ in
             ++ (optionals (cfg.settings.pcap != null) cfg.settings.pcap)
           )
         );
+      netfilterQueuesSorted = builtins.sort (a: b: a < b) cfg.netfilterQueues;
+      listIsSequential =
+        l:
+        if lists.length l < 2 then
+          true
+        else
+          let
+            first = lists.head l;
+            # using tail recursively is slow
+            second = lists.head (lists.tail l);
+          in
+          second == first + 1 && listIsSequential (lists.tail l);
     in
     mkIf cfg.enable {
       assertions = [
         {
-          assertion = (builtins.length captureInterfaces) > 0;
+          assertion = lib.xor ((builtins.length captureInterfaces) > 0) ((builtins.length netfilterQueuesSorted) > 0);
+          message = "services.suricata.netfilterQueues is mutually exclusive with other capture modes (e.g. af-packet).";
+        }
+        {
+          assertion = (builtins.length captureInterfaces) > 0 || (builtins.length netfilterQueuesSorted) > 0;
           message = ''
-            At least one capture interface must be configured:
+            At least one layer 2 capture interface must be configured, or `services.suricata.netfilterQueues` must be nonempty.
+            Layer 2 capture interfaces:
             - `services.suricata.settings.af-packet`
             - `services.suricata.settings.af-xdp`
             - `services.suricata.settings.dpdk.interfaces`
             - `services.suricata.settings.pcap`
           '';
         }
+        {
+          assertion = if builtins.length captureInterfaces == 0 then listIsSequential netfilterQueuesSorted else true;
+          message = "`services.suricata.netfilterQueues` must be consecutive (e.g. [ 5 6 7 8 ]).";
+        }
       ];
 
       boot.kernelModules = mkIf (cfg.settings.af-packet != null) [ "af_packet" ];
@@ -253,11 +285,16 @@ in
           after = [ "suricata-update.service" ];
           serviceConfig =
             let
-              interfaceOptions = strings.concatMapStrings (interface: " -i ${interface}") captureInterfaces;
+              interfaceOptions = strings.concatMapStrings (interface: "-i ${interface}") captureInterfaces;
+              nfqueueOptions = lib.concatStringsSep " " (
+                map (s: "-q " + builtins.toString s) cfg.netfilterQueues
+              );
             in
             {
               ExecStartPre = "!${pkg}/bin/suricata -c ${cfg.configFile} -T";
-              ExecStart = "!${pkg}/bin/suricata -c ${cfg.configFile}${interfaceOptions}";
+              ExecStart = "!${pkg}/bin/suricata -c ${cfg.configFile} ${
+                (if cfg.settings.nfq != null then nfqueueOptions else interfaceOptions)
+              }";
               Restart = "on-failure";
 
               User = cfg.settings.run-as.user;
