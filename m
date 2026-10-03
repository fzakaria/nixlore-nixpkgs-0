From: "Chenxin Yan" <yanchenxin2004@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/networking: test DHCP DNS with systemd-resolved
Date: Sat, 03 Oct 2026 23:52:49 +0000
Message-ID: <569997.patch.e212cd7a2874@nixpkgs.nixlore.dev>
In-Reply-To: <569997@nixpkgs.nixlore.dev>
References: <569997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569997/commits/e212cd7a2874049e9a7f4bff068ba9f06852e046
X-GitHub-Login: chenxin-yan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check that DNS servers obtained via DHCP reach systemd-resolved without
explicitly enabling polkit (#569970).

Assisted-by: pi (claude-opus-5-5)
---
 .../networking/networkd-and-scripted.nix      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index d620e9b230fb..3371582d0037 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -254,6 +254,29 @@ let
             client.wait_until_succeeds("hostname | grep -q 'client1'")
       '';
     };
+    dhcpResolved = {
+      name = "ResolvedDHCP";
+      nodes.router = router;
+      nodes.client = clientConfig {
+        # must work without explicitly enabling polkit
+        services.resolved.enable = true;
+        virtualisation.interfaces.enp1s0.vlan = 1;
+        networking.interfaces.enp1s0.useDHCP = true;
+      };
+      testScript = ''
+        router.start()
+        router.systemctl("start network-online.target")
+        router.wait_for_unit("network-online.target")
+
+        client.start()
+        client.wait_for_unit("network.target")
+
+        # dhcpcd replaces the DHCPv4 server with the router-advertised IPv6
+        # one moments later, so accept either; both arrive the same way.
+        with subtest("Wait until resolved has received the nameserver"):
+            client.wait_until_succeeds("resolvectl dns enp1s0 | grep -q -E '192.168.1.1|2001:db8::1'")
+      '';
+    };
     dhcpOneIf = {
       name = "OneInterfaceDHCP";
       nodes.router = router;
