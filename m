From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/miniupnpd: don't switch the host firewall to nftables
Date: Tue, 01 Dec 2026 02:08:33 +0000
Message-ID: <595907.patch.51ebfa3b1042@nixpkgs.nixlore.dev>
In-Reply-To: <595907@nixpkgs.nixlore.dev>
References: <595907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595907/commits/51ebfa3b10422a2b98f5153d23c88bb2d325f77b
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling UPnP should not replace the iptables firewall, and hosts with
networking.nftables.enable = false got no miniupnpd table at all.
Let the service load its own table in that case.
---
 .../modules/services/networking/miniupnpd.nix | 75 +++++++++++--------
 1 file changed, 43 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
index 2d26b4d6388b..50f222e6c9cb 100644
--- a/nixos/modules/services/networking/miniupnpd.nix
+++ b/nixos/modules/services/networking/miniupnpd.nix
@@ -24,6 +24,41 @@ let
     ${cfg.appendConfig}
   '';
   miniupnpd = pkgs.miniupnpd-nftables;
+
+  # The following is omitted because it's expected that the firewall is to be responsible for it.
+  #
+  # chain forward {
+  #   type filter hook forward priority filter; policy drop;
+  #   jump miniupnpd
+  # }
+  #
+  # Otherwise, it quickly gets ugly with (potentially) two forward chains with "policy drop".
+  # This means the chain "miniupnpd" never actually gets triggered and is simply there to satisfy
+  # miniupnpd. If you're doing it yourself (without networking.firewall), the easiest way to get
+  # it to work is adding a rule "ct status dnat accept" - this is what networking.firewall does.
+  # If you don't want to simply accept forwarding for all "ct status dnat" packets, override
+  # upnp_table_name with whatever your table is, create a chain "miniupnpd" in your table and
+  # jump into it from your forward chain.
+  tableContent = ''
+    chain miniupnpd {}
+    chain prerouting_miniupnpd {
+      type nat hook prerouting priority dstnat; policy accept;
+    }
+    chain postrouting_miniupnpd {
+      type nat hook postrouting priority srcnat; policy accept;
+    }
+  '';
+
+  # The iptables based firewall is backed by nf_tables as well, so our table
+  # can live next to it without switching the whole host to nftables.
+  standaloneRuleset = pkgs.writeText "miniupnpd.nft" ''
+    table inet miniupnpd
+    delete table inet miniupnpd
+    table inet miniupnpd {
+    ${tableContent}
+    }
+  '';
+  nft = lib.getExe pkgs.nftables;
 in
 {
   options = {
@@ -69,47 +104,23 @@ in
   };
 
   config = mkIf cfg.enable {
-    networking.nftables = {
-      enable = lib.mkDefault true;
-      tables.miniupnpd = {
-        family = "inet";
-        # The following is omitted because it's expected that the firewall is to be responsible for it.
-        #
-        # chain forward {
-        #   type filter hook forward priority filter; policy drop;
-        #   jump miniupnpd
-        # }
-        #
-        # Otherwise, it quickly gets ugly with (potentially) two forward chains with "policy drop".
-        # This means the chain "miniupnpd" never actually gets triggered and is simply there to satisfy
-        # miniupnpd. If you're doing it yourself (without networking.firewall), the easiest way to get
-        # it to work is adding a rule "ct status dnat accept" - this is what networking.firewall does.
-        # If you don't want to simply accept forwarding for all "ct status dnat" packets, override
-        # upnp_table_name with whatever your table is, create a chain "miniupnpd" in your table and
-        # jump into it from your forward chain.
-        content = ''
-          chain miniupnpd {}
-          chain prerouting_miniupnpd {
-            type nat hook prerouting priority dstnat; policy accept;
-          }
-          chain postrouting_miniupnpd {
-            type nat hook postrouting priority srcnat; policy accept;
-          }
-        '';
-      };
+    networking.nftables.tables.miniupnpd = lib.mkIf config.networking.nftables.enable {
+      family = "inet";
+      content = tableContent;
     };
 
     systemd.services.miniupnpd = {
       description = "MiniUPnP daemon";
-      after = [
-        "network.target"
-        "nftables.service"
-      ];
+      after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         ExecStart = "${miniupnpd}/bin/miniupnpd -f ${configFile}";
         PIDFile = "/run/miniupnpd.pid";
         Type = "forking";
+      }
+      // lib.optionalAttrs (!config.networking.nftables.enable) {
+        ExecStartPre = "${nft} -f ${standaloneRuleset}";
+        ExecStopPost = "-${nft} delete table inet miniupnpd";
       };
     };
   };
