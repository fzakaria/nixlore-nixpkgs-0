From: "Pinguin" <linux@cj-k.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/miniupnpd: use miniupnpd-nftables and enable nftables by default
Date: Tue, 01 Dec 2026 02:08:31 +0000
Message-ID: <595907.patch.0f1e2795335b@nixpkgs.nixlore.dev>
In-Reply-To: <595907@nixpkgs.nixlore.dev>
References: <595907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595907/commits/0f1e2795335b2d36bedecb20f5619d77f90567b0
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/miniupnpd.nix | 37 +++++--------------
 1 file changed, 9 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
index c723ff16d3cd..2d26b4d6388b 100644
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
@@ -75,24 +69,8 @@ in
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
+    networking.nftables = {
+      enable = lib.mkDefault true;
       tables.miniupnpd = {
         family = "inet";
         # The following is omitted because it's expected that the firewall is to be responsible for it.
@@ -123,7 +101,10 @@ in
 
     systemd.services.miniupnpd = {
       description = "MiniUPnP daemon";
-      after = [ "network.target" ];
+      after = [
+        "network.target"
+        "nftables.service"
+      ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         ExecStart = "${miniupnpd}/bin/miniupnpd -f ${configFile}";
