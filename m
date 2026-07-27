From: "Elmo Todurov" <elmo_git@todurov.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networking/wireguard-networkd.nix: Fix spike of packet loss during wireguard refresh
Date: Mon, 27 Jul 2026 06:46:39 +0000
Message-ID: <546195.patch.d8bce5075d68@nixpkgs.nixlore.dev>
In-Reply-To: <546195@nixpkgs.nixlore.dev>
References: <546195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546195/commits/d8bce5075d681ee12bda7b38315ecb816906d697
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5
---
 .../networking/wireguard-networkd.nix         | 29 +++++++------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index 7afcba232989..1a9c2b579e83 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -21,7 +21,7 @@ let
     ;
   inherit (lib.modules) mkIf;
   inherit (lib.options) literalExpression mkOption;
-  inherit (lib.strings) hasInfix replaceStrings;
+  inherit (lib.strings) concatStringsSep hasInfix replaceStrings;
   inherit (lib.trivial) flip pipe;
 
   removeNulls = filterAttrs (_: v: v != null);
@@ -98,28 +98,22 @@ let
 
   generateRefreshService =
     name: interface:
+    let
+      peersWithEndpoint = filter (peer: peer.endpoint != null) interface.peers;
+      refreshPeer = peer: ''wg set ${name} peer "${peer.publicKey}" endpoint "${peer.endpoint}"'';
+    in
     nameValuePair "wireguard-dynamic-refresh-${name}" {
       description = "Wireguard dynamic endpoint refresh (${name})";
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
-      path = with pkgs; [
-        iproute2
-        systemd
-      ];
+      path = [ pkgs.wireguard-tools ];
       # networkd doesn't automatically refresh peer endpoints.
       # See: https://github.com/systemd/systemd/issues/9911
-      script = ''
-        touch /etc/systemd/network/40-${name}.netdev
-        networkctl reload
-      '';
-    };
-
-  # netdev config must be a real file (not a symlink to a store file)
-  # so the refresh service can 'touch' it.
-  generateRefreshNetdevMode =
-    name: interface:
-    nameValuePair "systemd/network/40-${name}.netdev" {
-      mode = "0444";
+      #
+      # In case the DNS entry changes, or we roam to a different network,
+      # `wg set wg0 peer <pubkey> endpoint <host:ip>` reestablishes connection.
+      # If nothing changed, this is a cheap no-op.
+      script = concatStringsSep "\n" (map refreshPeer peersWithEndpoint);
     };
 
 in
@@ -237,7 +231,6 @@ in
       networks = mapAttrs' generateNetwork cfg.interfaces;
     };
 
-    environment.etc = mapAttrs' generateRefreshNetdevMode refreshEnabledInterfaces;
     systemd.timers = mapAttrs' generateRefreshTimer refreshEnabledInterfaces;
     systemd.services = (mapAttrs' generateRefreshService refreshEnabledInterfaces) // {
       systemd-networkd.serviceConfig.LoadCredential = flatten (
