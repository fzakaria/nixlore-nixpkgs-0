From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall: allow virtual network DHCP requests
Date: Mon, 09 Mar 2026 10:10:54 +0000
Message-ID: <498177.patch.4cff0e1b267c@nixpkgs.nixlore.dev>
In-Reply-To: <498177@nixpkgs.nixlore.dev>
References: <498177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498177/commits/4cff0e1b267cd65807ad5337be76f2417dbb3788
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-networkd has a bunch of .network configs included that
will make networking for containers automatically work. They depend on
DHCP working however, with this change e.g. systemd-nspawn with
--network-veth (which is the default for systemd-nspawn@.service) will
give you a container that has a private network but is NAT-ed.
---
 .../modules/services/networking/firewall-iptables.nix  | 10 ++++++++++
 .../modules/services/networking/firewall-nftables.nix  | 10 ++++++++++
 nixos/tests/systemd-machinectl.nix                     |  5 -----
 3 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
index 36b4cfc6f9b7..bd4addb88fdd 100644
--- a/nixos/modules/services/networking/firewall-iptables.nix
+++ b/nixos/modules/services/networking/firewall-iptables.nix
@@ -150,6 +150,16 @@ let
       ip46tables -A nixos-fw -i ${iface} -j nixos-fw-accept
     '')}
 
+    # Allow DHCP server requests from systemd virtual network interfaces.
+    # ve-+: nspawn --network-veth
+    ip46tables -A nixos-fw -i ve-+ -p udp --dport 67 -j nixos-fw-accept
+    # vz-+: nspawn --network-zone
+    ip46tables -A nixos-fw -i vz-+ -p udp --dport 67 -j nixos-fw-accept
+    # vt-+: vmspawn TAP
+    ip46tables -A nixos-fw -i vt-+ -p udp --dport 67 -j nixos-fw-accept
+    # ns-+: nsresourced network namespaces.
+    ip46tables -A nixos-fw -i ns-+ -p udp --dport 67 -j nixos-fw-accept
+
     # Accept packets from established or related connections.
     ip46tables -A nixos-fw -m conntrack --ctstate ESTABLISHED,RELATED -j nixos-fw-accept
 
diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index 093160e78dbf..d318317e3743 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -176,6 +176,16 @@ in
         icmpv6 type != { nd-redirect, 139 } accept comment "Accept all ICMPv6 messages except redirects and node information queries (type 139).  See RFC 4890, section 4.4."
         ip6 daddr fe80::/64 udp dport 546 accept comment "DHCPv6 client"
 
+        # Allow DHCP server requests from systemd virtual network interfaces.
+        # ve-*: nspawn --network-veth
+        iifname "ve-*" udp dport 67 accept comment "systemd-nspawn veth DHCP server"
+        # vz-*: nspawn --network-zone
+        iifname "vz-*" udp dport 67 accept comment "systemd-nspawn zone DHCP server"
+        # vt-*: vmspawn TAP
+        iifname "vt-*" udp dport 67 accept comment "systemd-vmspawn TAP DHCP server"
+        # ns-*: nsresourced network namespaces.
+        iifname "ns-*" udp dport 67 accept comment "systemd-nsresourced DHCP server"
+
         ${cfg.extraInputRules}
 
       }
diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index 8238bcea3f3a..8a39aaeb0f06 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -101,11 +101,6 @@ in
         ];
         overrideStrategy = "asDropin";
       };
-
-      # open DHCP for container
-      networking.firewall.extraCommands = ''
-        ${pkgs.iptables}/bin/iptables -A nixos-fw -i ve-+ -p udp -m udp --dport 67 -j nixos-fw-accept
-      '';
     };
 
   testScript = ''
