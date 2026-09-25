From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/miniupnpd: require nftables
Date: Fri, 25 Sep 2026 20:15:06 +0000
Message-ID: <566944.patch.4bc46557ce52@nixpkgs.nixlore.dev>
In-Reply-To: <566944@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944/commits/4bc46557ce521012b3408663a18f77d832f894aa
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default NixOS kernel no longer builds the legacy ip_tables modules.
miniupnpd's iptables backend and init scripts require them, so the
daemon fails to start. Require its nftables backend instead.

Fixes #495821

Assisted-by: Codex, gpt-5.6-sol high
---
 .../manual/release-notes/rl-2705.section.md   |  3 +
 .../modules/services/networking/miniupnpd.nix | 82 +++++++------------
 nixos/tests/all-tests.nix                     |  3 +-
 nixos/tests/bittorrent.nix                    |  1 +
 nixos/tests/upnp.nix                          |  6 +-
 5 files changed, 38 insertions(+), 57 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index da0144922374..5985a858db66 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -21,6 +21,9 @@
   - Values other than booleans, ints, strings, paths or packages will be rejected.
   - `null` values now unset the value instead of producing an empty string.
 
+- `services.miniupnpd` now requires the nftables firewall. Configurations using
+  this service must set `networking.nftables.enable = true`.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
index c723ff16d3cd..4b140c06d9f4 100644
--- a/nixos/modules/services/networking/miniupnpd.nix
+++ b/nixos/modules/services/networking/miniupnpd.nix
@@ -18,18 +18,12 @@ let
       listening_ip=${range}
     '') cfg.internalIPs}
 
-    ${lib.optionalString (firewall == "nftables") ''
-      upnp_table_name=miniupnpd
-      upnp_nat_table_name=miniupnpd
-    ''}
+    upnp_table_name=miniupnpd
+    upnp_nat_table_name=miniupnpd
 
     ${cfg.appendConfig}
   '';
-  firewall = if config.networking.nftables.enable then "nftables" else "iptables";
-  miniupnpd = pkgs.miniupnpd.override { inherit firewall; };
-  firewallScripts = lib.optionals (firewall == "iptables") (
-    [ "iptables" ] ++ lib.optional (config.networking.enableIPv6) "ip6tables"
-  );
+  miniupnpd = pkgs.miniupnpd-nftables;
 in
 {
   options = {
@@ -75,50 +69,34 @@ in
   };
 
   config = mkIf cfg.enable {
-    networking.firewall.extraCommands = lib.mkIf (firewallScripts != [ ]) (
-      builtins.concatStringsSep "\n" (
-        map (fw: ''
-          EXTIF=${cfg.externalInterface} ${pkgs.bash}/bin/bash -x ${miniupnpd}/etc/miniupnpd/${fw}_init.sh
-        '') firewallScripts
-      )
-    );
-
-    networking.firewall.extraStopCommands = lib.mkIf (firewallScripts != [ ]) (
-      builtins.concatStringsSep "\n" (
-        map (fw: ''
-          EXTIF=${cfg.externalInterface} ${pkgs.bash}/bin/bash -x ${miniupnpd}/etc/miniupnpd/${fw}_removeall.sh
-        '') firewallScripts
-      )
-    );
-
-    networking.nftables = lib.mkIf (firewall == "nftables") {
-      # see nft_init in ${miniupnpd-nftables}/etc/miniupnpd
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
+    assertions = [
+      {
+        assertion = config.networking.nftables.enable;
+        message = ''
+          The MiniUPnP daemon requires an nftables-based firewall.
+          networking.nftables.enable must be set to true.
         '';
-      };
+      }
+    ];
+
+    networking.nftables.tables.miniupnpd = {
+      family = "inet";
+      # miniupnpd requires the regular `miniupnpd` chain below and updates it
+      # with forwarding rules, but the NixOS firewall handles forwarding itself
+      # by accepting DNATed connections. Hooking another base chain with a drop
+      # policy into the forward path would interfere with that firewall. Custom
+      # firewalls must either accept DNATed connections or, via appendConfig,
+      # put miniupnpd's forward chain in their table and jump to it from their
+      # own forward chain.
+      content = ''
+        chain miniupnpd {}
+        chain prerouting_miniupnpd {
+          type nat hook prerouting priority dstnat; policy accept;
+        }
+        chain postrouting_miniupnpd {
+          type nat hook postrouting priority srcnat; policy accept;
+        }
+      '';
     };
 
     systemd.services.miniupnpd = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 665615ca3806..23550e175b97 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1966,8 +1966,7 @@ in
   unifi = runTest ./unifi.nix;
   unit-perl = runTest ./web-servers/unit-perl.nix;
   unpackerr = runTest ./unpackerr.nix;
-  upnp.iptables = handleTest ./upnp.nix { useNftables = false; };
-  upnp.nftables = handleTest ./upnp.nix { useNftables = true; };
+  upnp = handleTest ./upnp.nix { };
   uptermd = runTest ./uptermd.nix;
   uptime-kuma = runTest ./uptime-kuma.nix;
   urn-timer = runTest ./urn-timer.nix;
diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 11758605a4eb..752d7d2555e9 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -83,6 +83,7 @@ in
         networking.nat.externalInterface = "eth1";
         networking.firewall.enable = true;
         networking.firewall.trustedInterfaces = [ "eth2" ];
+        networking.nftables.enable = true;
         networking.interfaces.eth0.ipv4.addresses = [ ];
         networking.interfaces.eth1.ipv4.addresses = [
           {
diff --git a/nixos/tests/upnp.nix b/nixos/tests/upnp.nix
index 1971943b267c..84c6e99c4f20 100644
--- a/nixos/tests/upnp.nix
+++ b/nixos/tests/upnp.nix
@@ -6,7 +6,7 @@
 # mapping.
 
 import ./make-test-python.nix (
-  { pkgs, useNftables, ... }:
+  { pkgs, ... }:
 
   let
     internalRouterAddress = "192.168.3.1";
@@ -31,7 +31,7 @@ import ./make-test-python.nix (
           networking.nat.enable = true;
           networking.nat.internalInterfaces = [ "eth2" ];
           networking.nat.externalInterface = "eth1";
-          networking.nftables.enable = useNftables;
+          networking.nftables.enable = true;
           networking.firewall.enable = true;
           networking.firewall.trustedInterfaces = [ "eth2" ];
           networking.interfaces.eth1.ipv4.addresses = [
@@ -110,7 +110,7 @@ import ./make-test-python.nix (
         router.systemctl("start network-online.target")
         router.wait_for_unit("network-online.target")
         # $router.wait_for_unit("nat")
-        router.wait_for_unit("${if useNftables then "nftables" else "firewall"}.service")
+        router.wait_for_unit("nftables.service")
         router.wait_for_unit("miniupnpd")
 
         client1.systemctl("start network-online.target")
