From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.odhcpd: init
Date: Wed, 11 Nov 2026 04:34:43 +0000
Message-ID: <586551.patch.b4218039cf5d@nixpkgs.nixlore.dev>
In-Reply-To: <586551@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551/commits/b4218039cf5d6c28f2ed0f12830cbc36829fe53f
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 nixos/tests/all-tests.nix           |   5 +
 nixos/tests/odhcpd/dhcp.nix         | 169 +++++++++++++++++++++++
 nixos/tests/odhcpd/interfaces.nix   | 200 ++++++++++++++++++++++++++++
 nixos/tests/odhcpd/lease-trigger.sh |   2 +
 nixos/tests/odhcpd/ra.nix           | 192 ++++++++++++++++++++++++++
 pkgs/by-name/od/odhcpd/package.nix  |   6 +-
 6 files changed, 573 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/odhcpd/dhcp.nix
 create mode 100644 nixos/tests/odhcpd/interfaces.nix
 create mode 100755 nixos/tests/odhcpd/lease-trigger.sh
 create mode 100644 nixos/tests/odhcpd/ra.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8bd5c75b63f1..6252abb7eff1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1334,6 +1334,11 @@ in
   ocsinventory-agent = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./ocsinventory-agent.nix { };
   octoprint = runTest ./octoprint.nix;
   oddjobd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./oddjobd.nix { };
+  odhcpd = {
+    dhcp = runTest ./odhcpd/dhcp.nix;
+    interfaces = runTest ./odhcpd/interfaces.nix;
+    ra = runTest ./odhcpd/ra.nix;
+  };
   odoo17 = runTest {
     imports = [ ./odoo/single-process.nix ];
     _module.args.package = pkgs.odoo17;
diff --git a/nixos/tests/odhcpd/dhcp.nix b/nixos/tests/odhcpd/dhcp.nix
new file mode 100644
index 000000000000..016dd8e81234
--- /dev/null
+++ b/nixos/tests/odhcpd/dhcp.nix
@@ -0,0 +1,169 @@
+{ lib, ... }:
+let
+  client =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.ndisc6 ];
+      networking.useDHCP = false;
+      networking.useNetworkd = true;
+      networking.interfaces.eth1 = {
+        ipv4.addresses = lib.mkForce [ ];
+        ipv6.addresses = lib.mkForce [ ];
+      };
+      systemd.network.networks."30-eth1" = {
+        matchConfig.Name = "eth1";
+        networkConfig = {
+          DHCP = "yes";
+          IPv6AcceptRA = true;
+        };
+        dhcpV4Config.UseDomains = true;
+      };
+    };
+in
+{
+  name = "odhcpd-dhcp";
+  meta.maintainers = with lib.maintainers; [ savyajha ];
+
+  nodes = {
+    router = {
+      networking.nftables.enable = true;
+      networking.interfaces.eth1.ipv6.addresses = [
+        {
+          address = "2001:db8:200::1";
+          prefixLength = 64;
+        }
+        {
+          address = "2001:db8:300::1";
+          prefixLength = 56;
+        }
+      ];
+      networking.defaultGateway6 = {
+        address = "fe80::1";
+        interface = "eth0";
+      };
+
+      services.odhcpd = {
+        enable = true;
+        openFirewall = true;
+        settings = {
+          odhcpd.odhcpd = {
+            maindhcp = true;
+            leasefile = "/var/lib/odhcpd/leases";
+            hostsdir = "/var/lib/odhcpd";
+            loglevel = 7;
+            # A path literal, to check it is copied to the store.
+            leasetrigger = ./lease-trigger.sh;
+          };
+          dhcp.lan = {
+            ifname = "eth1";
+            ra = "server";
+            dhcpv4 = "server";
+            dhcpv6 = "server";
+            ra_flags = [
+              "managed-config"
+              "other-config"
+            ];
+            start = 100;
+            limit = 50;
+            leasetime = "1h";
+            dns = [
+              "192.168.1.53"
+              "2001:db8:200::53"
+            ];
+            domain = [ "odhcpd.test" ];
+          };
+          host.reserved = {
+            mac = "52:54:00:12:01:01";
+            ip = "192.168.1.42";
+            name = "reserved";
+          };
+        };
+      };
+    };
+
+    dhcpclient = client;
+
+    pdclient = {
+      imports = [ client ];
+      systemd.network.networks."30-eth1".dhcpV6Config.PrefixDelegationHint = "::/62";
+      systemd.network.netdevs."50-downstream".netdevConfig = {
+        Name = "downstream";
+        Kind = "dummy";
+      };
+      systemd.network.networks."50-downstream" = {
+        matchConfig.Name = "downstream";
+        networkConfig.DHCPPrefixDelegation = true;
+        dhcpPrefixDelegationConfig.UplinkInterface = "eth1";
+      };
+    };
+  };
+
+  testScript = ''
+    import ipaddress
+    import re
+
+    clients = [dhcpclient, pdclient]
+
+    def ipv4_address(machine):
+        out = machine.succeed("ip -4 -o addr show dev eth1 scope global")
+        addrs = [line.split()[3].split("/")[0] for line in out.splitlines()]
+        assert len(addrs) == 1, out
+        return ipaddress.IPv4Address(addrs[0])
+
+    start_all()
+    router.wait_for_unit("odhcpd.service")
+    for c in clients:
+        c.wait_for_unit("systemd-networkd.service")
+
+    with subtest("DHCPv4 hands out a reserved lease by MAC address"):
+        dhcpclient.wait_until_succeeds("ip -4 addr show dev eth1 | grep -q 'inet 192.168.1.42/24'", timeout=120)
+
+    with subtest("DHCPv4 hands out a pool lease"):
+        pdclient.wait_until_succeeds("ip -4 -o addr show dev eth1 scope global | grep -q inet", timeout=120)
+        address = ipv4_address(pdclient)
+        assert ipaddress.IPv4Address("192.168.1.100") <= address <= ipaddress.IPv4Address("192.168.1.149"), address
+
+    with subtest("DHCPv4 options carry the router, DNS and search domain"):
+        for c in clients:
+            c.wait_until_succeeds("ip -4 route show default | grep -q 'via 192.168.1.3'", timeout=120)
+            c.wait_until_succeeds("networkctl status eth1 | grep -q 192.168.1.53", timeout=120)
+            c.wait_until_succeeds("networkctl status eth1 | grep -q odhcpd.test", timeout=120)
+
+    with subtest("Stateful DHCPv6 hands out an address and DNS"):
+        for c in clients:
+            c.wait_until_succeeds("ip -6 addr show dev eth1 scope global | grep -q 'inet6 2001:db8:200:[0-9a-f:]*/128'", timeout=120)
+            c.wait_until_succeeds("networkctl status eth1 | grep -q 2001:db8:200::53", timeout=120)
+
+    with subtest("Router advertisements carry the managed and other-config flags"):
+        for c in clients:
+            ra = c.succeed("rdisc6 -1 -r 3 eth1")
+            assert re.search(r"Stateful address conf\.\s*:\s*Yes", ra), ra
+            assert re.search(r"Stateful other conf\.\s*:\s*Yes", ra), ra
+            c.wait_until_succeeds("ip -6 addr show dev eth1 scope global | grep -q 'inet6 2001:db8:200:[0-9a-f:]*/64'", timeout=120)
+            c.wait_until_succeeds("ip -6 route show default dev eth1 | grep -q 'via fe80::'", timeout=120)
+
+    with subtest("DHCPv6 delegates a prefix from the router's /56"):
+        pdclient.wait_until_succeeds("ip -6 addr show dev downstream scope global | grep -q 'inet6 2001:db8:300:'", timeout=120)
+        out = pdclient.succeed("ip -6 -o addr show dev downstream scope global")
+        delegated = ipaddress.IPv6Network(out.split()[3], strict=False)
+        assert delegated.subnet_of(ipaddress.IPv6Network("2001:db8:300::/56")), delegated
+
+    with subtest("Leases are recorded in the lease file and hosts file"):
+        router.wait_until_succeeds("grep -q 192.168.1.42 /var/lib/odhcpd/leases", timeout=120)
+        router.wait_until_succeeds("grep -q pdclient /var/lib/odhcpd/leases", timeout=120)
+        router.succeed("cat /var/lib/odhcpd/leases >&2")
+        router.succeed("cat /var/lib/odhcpd/odhcpd.hosts.lan >&2")
+        router.succeed("grep -q '192.168.1.42.*reserved' /var/lib/odhcpd/odhcpd.hosts.lan")
+
+    with subtest("The lease trigger runs from the store"):
+        config = router.succeed("systemctl show -p ExecStart odhcpd").split(" -c ")[1].split()[0]
+        router.succeed(f"grep -q 'option leasetrigger /nix/store/[^ ]*-lease-trigger.sh' {config}/dhcp")
+        router.wait_until_succeeds("test -e /var/lib/odhcpd/lease-trigger-ran", timeout=120)
+
+    with subtest("The firewall is only opened on the served interface"):
+        rules = router.succeed("nft list chain inet nixos-fw input-allow")
+        assert re.search(r'iifname "eth1" udp dport \{ 67, 547 \} accept', rules), rules
+        others = [line for line in rules.splitlines() if "dport" in line and 'iifname "eth1"' not in line]
+        assert not any(re.search(r"\b(67|547)\b", line) for line in others), rules
+  '';
+}
diff --git a/nixos/tests/odhcpd/interfaces.nix b/nixos/tests/odhcpd/interfaces.nix
new file mode 100644
index 000000000000..a66b540e2e00
--- /dev/null
+++ b/nixos/tests/odhcpd/interfaces.nix
@@ -0,0 +1,200 @@
+{ lib, ... }:
+let
+  noAddrs =
+    ifs:
+    lib.genAttrs ifs (_: {
+      ipv4.addresses = lib.mkForce [ ];
+      ipv6.addresses = lib.mkForce [ ];
+    });
+
+  client =
+    vlan:
+    { pkgs, ... }:
+    {
+      virtualisation.vlans = [ vlan ];
+      boot.kernel.sysctl."net.ipv6.conf.all.autoconf" = true;
+      networking.interfaces = noAddrs [ "eth1" ];
+      environment.systemPackages = [ pkgs.jq ];
+    };
+in
+{
+  name = "odhcpd-interfaces";
+  meta.maintainers = with lib.maintainers; [ savyajha ];
+
+  nodes = {
+    # Announces 2001:db8:f::/64 on the router's WAN link.
+    upstream = {
+      virtualisation.vlans = [ 2 ];
+      networking.interfaces = noAddrs [ "eth1" ] // {
+        eth1.ipv6.addresses = lib.mkForce [
+          {
+            address = "2001:db8:f::1";
+            prefixLength = 64;
+          }
+        ];
+      };
+      services.odhcpd = {
+        enable = true;
+        settings.dhcp.lan = {
+          ifname = "eth1";
+          ra = "server";
+          ra_maxinterval = 10;
+          ra_mininterval = 4;
+        };
+      };
+    };
+
+    # Serves br0 (created by the test), relays RAs from wan0 (created by the test) to br1,
+    # and has a section for ppp0 that serves nothing.
+    router =
+      { pkgs, ... }:
+      {
+        virtualisation.vlans = [
+          1
+          2
+          3
+        ];
+        boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
+        networking.interfaces = noAddrs [
+          "eth1"
+          "eth2"
+          "eth3"
+        ];
+        networking.bridges.br1.interfaces = [ "eth3" ];
+        networking.defaultGateway6 = {
+          address = "fe80::1";
+          interface = "eth0";
+        };
+        environment.systemPackages = [ pkgs.jq ];
+
+        services.odhcpd = {
+          enable = true;
+          openFirewall = true;
+          settings = {
+            odhcpd.odhcpd.loglevel = 7;
+            dhcp.lan = {
+              ifname = "br0";
+              ra = "server";
+              dhcpv4 = "disabled";
+              dhcpv6 = "disabled";
+              ra_maxinterval = 10;
+              ra_mininterval = 4;
+            };
+            dhcp.relayed = {
+              ifname = "br1";
+              ra = "relay";
+              ndp = "relay";
+            };
+            dhcp.upstream = {
+              ifname = "wan0";
+              master = true;
+              ra = "relay";
+              ndp = "relay";
+            };
+            dhcp.wan = {
+              ifname = "ppp0";
+              ra = "disabled";
+              dhcpv4 = "disabled";
+              dhcpv6 = "disabled";
+              ndp = "disabled";
+            };
+          };
+        };
+      };
+
+    lanclient = client 1;
+    relayclient = client 3;
+  };
+
+  testScript = ''
+    def prefix_query(prefix, cond):
+        return (
+            "ip -j -6 addr show dev eth1 scope global | jq -e '"
+            f"[.[].addr_info[] | select((.local // \"\") | startswith(\"{prefix}\"))] as $a"
+            f" | ($a | length) > 0 and ($a | {cond})'"
+        )
+
+    def wait_preferred(c, prefix):
+        c.wait_until_succeeds(prefix_query(prefix, "any(.preferred_life_time > 0)"), timeout=120)
+
+    def wait_deprecated(c, prefix):
+        c.wait_until_succeeds(prefix_query(prefix, "all(.preferred_life_time == 0)"), timeout=120)
+
+    def mainpid():
+        return router.succeed("systemctl show -P MainPID odhcpd").strip()
+
+    def cursor():
+        return router.succeed("journalctl -n0 --show-cursor | tail -1 | cut -d' ' -f3").strip()
+
+    def wait_reloaded(iface, since):
+        router.wait_until_succeeds(
+            f"journalctl --after-cursor='{since}' -u odhcpd-reload-{iface} | grep -q Finished"
+        )
+
+    def make_br0(prefix):
+        router.succeed(
+            "ip link add br0 type bridge",
+            "ip link set eth1 master br0",
+            "ip link set br0 up",
+            f"ip -6 addr add {prefix}1/64 dev br0 valid_lft 86400 preferred_lft 86400",
+        )
+
+    start_all()
+    upstream.wait_for_unit("odhcpd.service")
+    router.wait_for_unit("odhcpd.service")
+    router.wait_until_succeeds("journalctl -b -u odhcpd-reload-br1 | grep -q Finished")
+    for c in (lanclient, relayclient):
+        c.wait_for_unit("network.target")
+    pid = mainpid()
+
+    with subtest("Only interfaces odhcpd serves get reload units and firewall rules"):
+        units = router.succeed(
+            "systemctl list-unit-files --plain --no-legend 'odhcpd-reload-*' | cut -d' ' -f1"
+        ).split()
+        assert sorted(units) == [
+            "odhcpd-reload-br0.service",
+            "odhcpd-reload-br1.service",
+            "odhcpd-reload-wan0.service",
+        ], units
+        rules = router.succeed("ip6tables-save")
+        for iface in ("br0", "br1", "wan0"):
+            assert f"-i {iface} " in rules, rules
+        assert "ppp0" not in rules, rules
+
+    with subtest("A served interface created after startup is picked up"):
+        since = cursor()
+        make_br0("2001:db8:a::")
+        wait_reloaded("br0", since)
+        wait_preferred(lanclient, "2001:db8:a:")
+        assert mainpid() == pid
+
+    with subtest("A recreated interface is picked up and its old prefix is deprecated"):
+        router.succeed("ip link del br0")
+        router.wait_until_fails("ip link show br0")
+        since = cursor()
+        make_br0("2001:db8:b::")
+        wait_reloaded("br0", since)
+        wait_preferred(lanclient, "2001:db8:b:")
+        wait_deprecated(lanclient, "2001:db8:a:")
+        assert mainpid() == pid
+
+    with subtest("A relay master created after startup is picked up"):
+        since = cursor()
+        router.succeed(
+            "ip link add wan0 type bridge",
+            "ip link set eth2 master wan0",
+            "ip link set wan0 up",
+        )
+        wait_reloaded("wan0", since)
+        wait_preferred(relayclient, "2001:db8:f:")
+        assert mainpid() == pid
+
+    with subtest("An interface odhcpd does not serve causes no reload"):
+        since = cursor()
+        router.succeed("ip link add ppp0 type dummy", "ip link set ppp0 up")
+        router.wait_for_unit("sys-subsystem-net-devices-ppp0.device")
+        router.sleep(2)
+        router.fail(f"journalctl --after-cursor='{since}' | grep -q 'Reloading odhcpd'")
+        assert mainpid() == pid
+  '';
+}
diff --git a/nixos/tests/odhcpd/lease-trigger.sh b/nixos/tests/odhcpd/lease-trigger.sh
new file mode 100755
index 000000000000..3d88d2f9aad1
--- /dev/null
+++ b/nixos/tests/odhcpd/lease-trigger.sh
@@ -0,0 +1,2 @@
+#!/bin/sh
+: > /var/lib/odhcpd/lease-trigger-ran
diff --git a/nixos/tests/odhcpd/ra.nix b/nixos/tests/odhcpd/ra.nix
new file mode 100644
index 000000000000..f63cf16dd0a1
--- /dev/null
+++ b/nixos/tests/odhcpd/ra.nix
@@ -0,0 +1,192 @@
+{ lib, ... }:
+{
+  name = "odhcpd-ra";
+  meta.maintainers = with lib.maintainers; [ savyajha ];
+
+  nodes = {
+    router =
+      { pkgs, ... }:
+      {
+        boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
+        environment.systemPackages = [ pkgs.jq ];
+        networking.defaultGateway6 = {
+          address = "fe80::1";
+          interface = "eth0";
+        };
+
+        services.odhcpd = {
+          enable = true;
+          settings = {
+            odhcpd.odhcpd.loglevel = 7;
+            dhcp.lan = {
+              ifname = "eth1";
+              ra = "server";
+              dhcpv4 = "disabled";
+              dhcpv6 = "disabled";
+              ra_maxinterval = 10;
+              ra_mininterval = 4;
+              ra_flags = [ "none" ];
+              dns = [ "fd00::53" ];
+            };
+          };
+        };
+      };
+
+    kernelclient =
+      { pkgs, ... }:
+      {
+        boot.kernel.sysctl."net.ipv6.conf.all.autoconf" = true;
+        environment.systemPackages = with pkgs; [
+          jq
+          ndisc6
+        ];
+      };
+
+    networkdclient =
+      { pkgs, ... }:
+      {
+        networking.useDHCP = false;
+        networking.useNetworkd = true;
+        systemd.network.networks."40-eth1" = {
+          matchConfig.Name = "eth1";
+          networkConfig.IPv6AcceptRA = true;
+        };
+        environment.systemPackages = [ pkgs.jq ];
+      };
+  };
+
+  testScript = ''
+    clients = [kernelclient, networkdclient]
+
+    def prefix_query(prefix, cond):
+        return (
+            "ip -j -6 addr show dev eth1 scope global | jq -e '"
+            f"[.[].addr_info[] | select((.local // \"\") | startswith(\"{prefix}\"))] as $a"
+            f" | ($a | length) > 0 and ($a | {cond})'"
+        )
+
+    def wait_preferred(prefix):
+        for c in clients:
+            c.wait_until_succeeds(prefix_query(prefix, "any(.preferred_life_time > 0)"), timeout=120)
+
+    def wait_deprecated(prefix):
+        for c in clients:
+            c.wait_until_succeeds(prefix_query(prefix, "all(.preferred_life_time == 0)"), timeout=120)
+
+    def wait_default_route():
+        for c in clients:
+            c.wait_until_succeeds("ip -6 route show default dev eth1 | grep -q 'via fe80::'", timeout=120)
+
+    def solicit_ra():
+        out = kernelclient.succeed("rdisc6 -1 -r 3 eth1")
+        ra = {"prefixes": []}
+        prefix = None
+        for line in out.splitlines():
+            key, _, value = (part.strip() for part in line.partition(":"))
+            number = value.split()[0] if value else ""
+            if key == "Hop limit":
+                ra["hop_limit"] = int(number)
+            elif key == "Router lifetime":
+                ra["router_lifetime"] = int(number)
+            elif key == "Prefix":
+                prefix = {"prefix": value, "length": int(value.split("/")[1])}
+                ra["prefixes"].append(prefix)
+            elif prefix is not None and key == "On-link":
+                prefix["on_link"] = value == "Yes"
+            elif prefix is not None and key == "Autonomous address conf.":
+                prefix["autonomous"] = value == "Yes"
+            elif prefix is not None and key == "Valid time":
+                prefix["valid"] = int(number)
+            elif prefix is not None and key == "Pref. time":
+                prefix["preferred"] = int(number)
+        print(ra)
+        return ra
+
+    def assert_pio(prefix, stale):
+        pios = [p for p in solicit_ra()["prefixes"] if p["prefix"] == prefix]
+        assert len(pios) == 1, pios
+        assert ((pios[0]["valid"], pios[0]["preferred"]) == (0, 0)) == stale, pios
+
+    def set_prefix(old, new):
+        if old:
+            router.succeed(f"ip -6 addr del {old}1/64 dev eth1")
+        if new:
+            router.succeed(f"ip -6 addr add {new}1/64 dev eth1 valid_lft 86400 preferred_lft 86400")
+
+    start_all()
+    router.wait_for_unit("odhcpd.service")
+    for c in clients:
+        c.wait_for_unit("network.target")
+
+    with subtest("Prefix appears on the LAN"):
+        set_prefix(None, "2001:db8:10::")
+        wait_preferred("2001:db8:10:")
+        wait_default_route()
+
+    with subtest("A solicited RA carries an on-link, autonomous /64 with sane lifetimes"):
+        ra = solicit_ra()
+        assert ra["hop_limit"] > 0, ra
+        assert ra["router_lifetime"] > 0, ra
+        assert any(p["on_link"] and p["autonomous"] for p in ra["prefixes"]), ra
+        for p in ra["prefixes"]:
+            assert p["length"] == 64 or not p["autonomous"], p
+            assert p["preferred"] <= p["valid"], p
+
+    with subtest("Runtime renumbering deprecates the old prefix"):
+        set_prefix("2001:db8:10::", "2001:db8:20::")
+        wait_preferred("2001:db8:20:")
+        wait_deprecated("2001:db8:10:")
+        wait_default_route()
+        router.succeed("journalctl -u odhcpd | grep -q 'rfc9096: eth1: stale 2001:db8:10::1/64'")
+        assert_pio("2001:db8:10::/64", stale=True)
+
+    with subtest("Restart without renumbering keeps the current prefix usable"):
+        router.succeed("systemctl restart odhcpd")
+        router.wait_for_unit("odhcpd.service")
+        for c in clients:
+            c.succeed(prefix_query("2001:db8:20:", "any(.preferred_life_time > 0)"))
+            c.succeed("ip -6 route show default dev eth1 | grep -q 'via fe80::'")
+        assert_pio("2001:db8:20::/64", stale=False)
+        assert_pio("2001:db8:10::/64", stale=True)
+
+    with subtest("A default route without a nexthop counts as a default route"):
+        router.succeed("ip link add wan0 type dummy && ip link set wan0 up")
+        router.succeed("while ip -6 route del default; do :; done")
+        router.succeed("ip -6 route add default dev wan0 metric 4096")
+        since = router.succeed("date +%s").strip()
+        router.succeed("systemctl restart odhcpd")
+        router.wait_for_unit("odhcpd.service")
+        lifetimes = []
+        for _ in range(3):
+            lifetimes.append(solicit_ra()["router_lifetime"])
+            router.sleep(5)
+        assert all(t > 0 for t in lifetimes), lifetimes
+        router.fail(f"journalctl -u odhcpd --since @{since} | grep 'No default route'")
+        router.succeed("ip link del wan0")
+        router.succeed("ip -6 route replace default via fe80::1 dev eth0")
+
+    with subtest("Renumbering while odhcpd is stopped is caught from the state file"):
+        router.succeed("systemctl stop odhcpd")
+        set_prefix("2001:db8:20::", "2001:db8:30::")
+        router.succeed("systemctl start odhcpd")
+        wait_preferred("2001:db8:30:")
+        wait_deprecated("2001:db8:20:")
+        wait_default_route()
+        assert_pio("2001:db8:20::/64", stale=True)
+        router.succeed("jq -e '.slaac | map(.prefix) | index(\"2001:db8:30::1\")' /var/lib/odhcpd/*")
+
+    with subtest("Router reboot with a clock that went backwards"):
+        router.succeed("date -s '+1 day'")
+        router.succeed("systemctl stop odhcpd")
+        router.shutdown()
+        router.start()
+        router.wait_for_unit("odhcpd.service")
+        set_prefix(None, "2001:db8:40::")
+        wait_preferred("2001:db8:40:")
+        wait_deprecated("2001:db8:30:")
+        wait_default_route()
+        assert_pio("2001:db8:40::/64", stale=False)
+        assert_pio("2001:db8:30::/64", stale=True)
+        assert_pio("2001:db8:20::/64", stale=True)
+  '';
+}
diff --git a/pkgs/by-name/od/odhcpd/package.nix b/pkgs/by-name/od/odhcpd/package.nix
index 601de8aeed1c..33d47060e5cf 100644
--- a/pkgs/by-name/od/odhcpd/package.nix
+++ b/pkgs/by-name/od/odhcpd/package.nix
@@ -8,6 +8,7 @@
   libubox,
   ubus,
   uci,
+  nixosTests,
   unstableGitUpdater,
   withDhcpv4 ? true,
   withUbus ? false,
@@ -40,7 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "DHCPV4_SUPPORT" withDhcpv4)
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru = {
+    tests = nixosTests.odhcpd;
+    updateScript = unstableGitUpdater { };
+  };
 
   meta = {
     description = "Embedded DHCP, DHCPv6 and router advertisement server for OpenWrt";
