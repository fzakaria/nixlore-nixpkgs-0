From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.odhcpd: remove leasefile and leasetrigger options testing because upstream has removed them
Date: Wed, 02 Dec 2026 09:49:02 +0000
Message-ID: <596525.patch.92f63561a50b@nixpkgs.nixlore.dev>
In-Reply-To: <596525@nixpkgs.nixlore.dev>
References: <596525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596525/commits/92f63561a50b62c9e36047a3c2f2e4a73bb5a6ce
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/odhcpd/dhcp.nix         | 15 ++++-----------
 nixos/tests/odhcpd/lease-trigger.sh |  2 --
 nixos/tests/odhcpd/ra.nix           |  4 ++--
 3 files changed, 6 insertions(+), 15 deletions(-)
 delete mode 100755 nixos/tests/odhcpd/lease-trigger.sh

diff --git a/nixos/tests/odhcpd/dhcp.nix b/nixos/tests/odhcpd/dhcp.nix
index 016dd8e81234..14f52e1c2185 100644
--- a/nixos/tests/odhcpd/dhcp.nix
+++ b/nixos/tests/odhcpd/dhcp.nix
@@ -48,11 +48,9 @@ in
         settings = {
           odhcpd.odhcpd = {
             maindhcp = true;
-            leasefile = "/var/lib/odhcpd/leases";
+            leasedir = "/var/lib/odhcpd";
             hostsdir = "/var/lib/odhcpd";
             loglevel = 7;
-            # A path literal, to check it is copied to the store.
-            leasetrigger = ./lease-trigger.sh;
           };
           dhcp.lan = {
             ifname = "eth1";
@@ -149,17 +147,12 @@ in
         assert delegated.subnet_of(ipaddress.IPv6Network("2001:db8:300::/56")), delegated
 
     with subtest("Leases are recorded in the lease file and hosts file"):
-        router.wait_until_succeeds("grep -q 192.168.1.42 /var/lib/odhcpd/leases", timeout=120)
-        router.wait_until_succeeds("grep -q pdclient /var/lib/odhcpd/leases", timeout=120)
-        router.succeed("cat /var/lib/odhcpd/leases >&2")
+        router.wait_until_succeeds("grep -q 192.168.1.42 /var/lib/odhcpd/odhcpd.leases.lan", timeout=120)
+        router.wait_until_succeeds("grep -q pdclient /var/lib/odhcpd/odhcpd.leases.lan", timeout=120)
+        router.succeed("cat /var/lib/odhcpd/odhcpd.leases.lan >&2")
         router.succeed("cat /var/lib/odhcpd/odhcpd.hosts.lan >&2")
         router.succeed("grep -q '192.168.1.42.*reserved' /var/lib/odhcpd/odhcpd.hosts.lan")
 
-    with subtest("The lease trigger runs from the store"):
-        config = router.succeed("systemctl show -p ExecStart odhcpd").split(" -c ")[1].split()[0]
-        router.succeed(f"grep -q 'option leasetrigger /nix/store/[^ ]*-lease-trigger.sh' {config}/dhcp")
-        router.wait_until_succeeds("test -e /var/lib/odhcpd/lease-trigger-ran", timeout=120)
-
     with subtest("The firewall is only opened on the served interface"):
         rules = router.succeed("nft list chain inet nixos-fw input-allow")
         assert re.search(r'iifname "eth1" udp dport \{ 67, 547 \} accept', rules), rules
diff --git a/nixos/tests/odhcpd/lease-trigger.sh b/nixos/tests/odhcpd/lease-trigger.sh
deleted file mode 100755
index 3d88d2f9aad1..000000000000
--- a/nixos/tests/odhcpd/lease-trigger.sh
+++ /dev/null
@@ -1,2 +0,0 @@
-#!/bin/sh
-: > /var/lib/odhcpd/lease-trigger-ran
diff --git a/nixos/tests/odhcpd/ra.nix b/nixos/tests/odhcpd/ra.nix
index f63cf16dd0a1..dc47c761d37d 100644
--- a/nixos/tests/odhcpd/ra.nix
+++ b/nixos/tests/odhcpd/ra.nix
@@ -137,7 +137,7 @@
         wait_preferred("2001:db8:20:")
         wait_deprecated("2001:db8:10:")
         wait_default_route()
-        router.succeed("journalctl -u odhcpd | grep -q 'rfc9096: eth1: stale 2001:db8:10::1/64'")
+        router.succeed("journalctl -u odhcpd | grep -q 'rfc9096: eth1: stale 2001:db8:10::/64'")
         assert_pio("2001:db8:10::/64", stale=True)
 
     with subtest("Restart without renumbering keeps the current prefix usable"):
@@ -173,7 +173,7 @@
         wait_deprecated("2001:db8:20:")
         wait_default_route()
         assert_pio("2001:db8:20::/64", stale=True)
-        router.succeed("jq -e '.slaac | map(.prefix) | index(\"2001:db8:30::1\")' /var/lib/odhcpd/*")
+        router.succeed("jq -e '.slaac | map(.prefix) | index(\"2001:db8:30::\")' /var/lib/odhcpd/*")
 
     with subtest("Router reboot with a clock that went backwards"):
         router.succeed("date -s '+1 day'")
