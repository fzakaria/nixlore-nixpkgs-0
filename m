From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.kea: add test with DHCPv6 and PostgreSQL
Date: Fri, 16 Jan 2026 18:06:49 +0000
Message-ID: <480768.patch.6518c4de3b90@nixpkgs.nixlore.dev>
In-Reply-To: <480768@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768/commits/6518c4de3b906ce4021e93a1fa71f971f10722a5
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                          |   2 +-
 nixos/tests/all-tests.nix          |   2 +-
 nixos/tests/kea.nix                | 232 -----------------------------
 nixos/tests/kea/default.nix        |   5 +
 nixos/tests/kea/dhcp4-ddns.nix     | 232 +++++++++++++++++++++++++++++
 nixos/tests/kea/dhcp6-postgres.nix | 208 ++++++++++++++++++++++++++
 6 files changed, 447 insertions(+), 234 deletions(-)
 delete mode 100644 nixos/tests/kea.nix
 create mode 100644 nixos/tests/kea/default.nix
 create mode 100644 nixos/tests/kea/dhcp4-ddns.nix
 create mode 100644 nixos/tests/kea/dhcp6-postgres.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 2d1a46e2ccff..1c120b780563 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -318,7 +318,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/modules/services/networking/knot.nix @mweinelt
 /nixos/modules/services/monitoring/prometheus/exporters/kea.nix @mweinelt
 /nixos/tests/babeld.nix @mweinelt
-/nixos/tests/kea.nix @mweinelt
+/nixos/tests/kea @mweinelt
 /nixos/tests/knot.nix @mweinelt
 
 # Web servers
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a74e80ca39e8..7dba4a8eb9e9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -887,7 +887,7 @@ in
   kavita = runTest ./kavita.nix;
   kbd-setfont-decompress = runTest ./kbd-setfont-decompress.nix;
   kbd-update-search-paths-patch = runTest ./kbd-update-search-paths-patch.nix;
-  kea = runTest ./kea.nix;
+  kea = import ./kea { inherit runTest; };
   keepalived = discoverTests (import ./keepalived.nix);
   keepassxc = runTest ./keepassxc.nix;
   kerberos = handleTest ./kerberos/default.nix { };
diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
deleted file mode 100644
index ec249f0c7150..000000000000
--- a/nixos/tests/kea.nix
+++ /dev/null
@@ -1,232 +0,0 @@
-# This test verifies DHCPv4 interaction between a client and a router.
-# For successful DHCP allocations a dynamic update request is sent
-# towards a nameserver to allocate a name in the lan.nixos.test zone.
-# We then verify whether client and router can ping each other, and
-# that the nameserver can resolve the clients fqdn to the correct IP
-# address.
-
-{
-  lib,
-  ...
-}:
-{
-  meta.maintainers = with lib.maintainers; [ hexa ];
-
-  name = "kea";
-
-  containers = {
-    router =
-      { config, pkgs, ... }:
-      {
-        virtualisation.vlans = [ 1 ];
-
-        networking = {
-          useDHCP = false;
-          firewall.allowedUDPPorts = [ 67 ];
-        };
-
-        services.resolved.enable = false;
-        systemd.network = {
-          enable = true;
-          networks = {
-            "01-eth1" = {
-              name = "eth1";
-              networkConfig = {
-                Address = "10.0.0.1/29";
-              };
-            };
-          };
-        };
-
-        services.kea.dhcp4 = {
-          enable = true;
-          settings = {
-            valid-lifetime = 3600;
-            renew-timer = 900;
-            rebind-timer = 1800;
-
-            lease-database = {
-              type = "memfile";
-              persist = true;
-              name = "/var/lib/kea/dhcp4.leases";
-            };
-
-            control-socket = {
-              socket-type = "unix";
-              socket-name = "/run/kea/dhcp4.sock";
-            };
-
-            interfaces-config = {
-              dhcp-socket-type = "raw";
-              interfaces = [
-                "eth1"
-              ];
-            };
-
-            subnet4 = [
-              {
-                id = 1;
-                subnet = "10.0.0.0/29";
-                pools = [
-                  {
-                    pool = "10.0.0.3 - 10.0.0.3";
-                  }
-                ];
-              }
-            ];
-
-            # Enable communication between dhcp4 and a local dhcp-ddns
-            # instance.
-            # https://kea.readthedocs.io/en/kea-3.2.0/arm/dhcp4-srv.html#ddns-for-dhcpv4
-            dhcp-ddns = {
-              enable-updates = true;
-            };
-
-            ddns-send-updates = true;
-            ddns-qualifying-suffix = "lan.nixos.test.";
-          };
-        };
-
-        services.kea.dhcp-ddns = {
-          enable = true;
-          settings = {
-            forward-ddns = {
-              # Configure updates of a forward zone named `lan.nixos.test`
-              # hosted at the nameserver at 10.0.0.2
-              # https://kea.readthedocs.io/en/kea-3.2.0/arm/ddns.html#adding-forward-dns-servers
-              ddns-domains = [
-                {
-                  name = "lan.nixos.test.";
-                  # Use a TSIG key in production!
-                  key-name = "";
-                  dns-servers = [
-                    {
-                      ip-address = "10.0.0.2";
-                      port = 53;
-                    }
-                  ];
-                }
-              ];
-            };
-          };
-        };
-
-        services.prometheus.exporters.kea = {
-          enable = true;
-          controlSocketPaths = [
-            config.services.kea.dhcp4.settings.control-socket.socket-name
-          ];
-        };
-      };
-
-    nameserver =
-      { config, pkgs, ... }:
-      {
-        virtualisation.vlans = [ 1 ];
-
-        networking = {
-          useDHCP = false;
-          firewall.allowedUDPPorts = [ 53 ];
-        };
-
-        services.resolved.enable = false;
-        systemd.network = {
-          enable = true;
-          networks = {
-            "01-eth1" = {
-              name = "eth1";
-              networkConfig = {
-                Address = "10.0.0.2/29";
-              };
-            };
-          };
-        };
-
-        # Set up an authoritative nameserver, serving the `lan.nixos.test`
-        # zone and configure an ACL that allows dynamic updates from
-        # the router's ip address.
-        # This ACL is likely insufficient for production usage. Please
-        # use TSIG keys.
-        services.knot =
-          let
-            zone = pkgs.writeTextDir "lan.nixos.test.zone" ''
-              @ SOA ns.nixos.test nox.nixos.test 0 86400 7200 3600000 172800
-              @ NS nameserver
-              nameserver A 10.0.0.3
-              router A 10.0.0.1
-            '';
-            zonesDir = pkgs.buildEnv {
-              name = "knot-zones";
-              paths = [ zone ];
-            };
-          in
-          {
-            enable = true;
-            extraArgs = [
-              "-v"
-            ];
-            settings = {
-              server.listen = [
-                "0.0.0.0@53"
-              ];
-
-              log.syslog.any = "info";
-
-              acl.dhcp_ddns = {
-                address = "10.0.0.1";
-                action = "update";
-              };
-
-              template.default = {
-                storage = zonesDir;
-                zonefile-sync = "-1";
-                zonefile-load = "difference-no-serial";
-                journal-content = "all";
-              };
-
-              zone."lan.nixos.test" = {
-                file = "lan.nixos.test.zone";
-                acl = [
-                  "dhcp_ddns"
-                ];
-              };
-            };
-          };
-
-      };
-
-    client =
-      { config, pkgs, ... }:
-      {
-        virtualisation.vlans = [ 1 ];
-        systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-        services.resolved.enable = false;
-        networking = {
-          useNetworkd = true;
-          useDHCP = false;
-          firewall.enable = false;
-          interfaces.eth1.useDHCP = true;
-        };
-      };
-  };
-  testScript =
-    # python
-    ''
-      start_all()
-
-      router.wait_for_unit("kea-dhcp4-server.service")
-
-      with subtest("DHCPv4"):
-          client.systemctl("start systemd-networkd-wait-online.service")
-          client.wait_for_unit("systemd-networkd-wait-online.service")
-          client.wait_until_succeeds("ping -c 5 10.0.0.1")
-          router.wait_until_succeeds("ping -c 5 10.0.0.3")
-
-      with subtest("DDNS"):
-          nameserver.wait_until_succeeds("kdig +short client.lan.nixos.test @10.0.0.2 | grep -q 10.0.0.3")
-
-      with subtest("Prometheus Exporter"):
-        router.log(router.execute("curl 127.0.0.1:9547")[1])
-        router.succeed("curl --silent 127.0.0.1:9547 | grep -qE '^kea_dhcp4_addresses_assigned_total.*1.0$'")
-    '';
-}
diff --git a/nixos/tests/kea/default.nix b/nixos/tests/kea/default.nix
new file mode 100644
index 000000000000..2c6083af40aa
--- /dev/null
+++ b/nixos/tests/kea/default.nix
@@ -0,0 +1,5 @@
+{ runTest }:
+{
+  dhcp4-ddns = runTest ./dhcp4-ddns.nix;
+  dhcp6-postgres = runTest ./dhcp6-postgres.nix;
+}
diff --git a/nixos/tests/kea/dhcp4-ddns.nix b/nixos/tests/kea/dhcp4-ddns.nix
new file mode 100644
index 000000000000..43e0a11529e7
--- /dev/null
+++ b/nixos/tests/kea/dhcp4-ddns.nix
@@ -0,0 +1,232 @@
+# This test verifies DHCPv4 interaction between a client and a router.
+# For successful DHCP allocations a dynamic update request is sent
+# towards a nameserver to allocate a name in the lan.nixos.test zone.
+# We then verify whether client and router can ping each other, and
+# that the nameserver can resolve the clients fqdn to the correct IP
+# address.
+
+{
+  lib,
+  ...
+}:
+{
+  meta.maintainers = with lib.maintainers; [ hexa ];
+
+  name = "dhcp4-ddns";
+
+  containers = {
+    router =
+      { config, pkgs, ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useDHCP = false;
+          firewall.allowedUDPPorts = [ 67 ];
+        };
+
+        services.resolved.enable = false;
+        systemd.network = {
+          enable = true;
+          networks = {
+            "01-eth1" = {
+              name = "eth1";
+              networkConfig = {
+                Address = "10.0.0.1/29";
+              };
+            };
+          };
+        };
+
+        services.kea.dhcp4 = {
+          enable = true;
+          settings = {
+            valid-lifetime = 3600;
+            renew-timer = 900;
+            rebind-timer = 1800;
+
+            lease-database = {
+              type = "memfile";
+              persist = true;
+              name = "/var/lib/kea/dhcp4.leases";
+            };
+
+            control-socket = {
+              socket-type = "unix";
+              socket-name = "/run/kea/dhcp4.sock";
+            };
+
+            interfaces-config = {
+              dhcp-socket-type = "raw";
+              interfaces = [
+                "eth1"
+              ];
+            };
+
+            subnet4 = [
+              {
+                id = 1;
+                subnet = "10.0.0.0/29";
+                pools = [
+                  {
+                    pool = "10.0.0.3 - 10.0.0.3";
+                  }
+                ];
+              }
+            ];
+
+            # Enable communication between dhcp4 and a local dhcp-ddns
+            # instance.
+            # https://kea.readthedocs.io/en/kea-3.2.0/arm/dhcp4-srv.html#ddns-for-dhcpv4
+            dhcp-ddns = {
+              enable-updates = true;
+            };
+
+            ddns-send-updates = true;
+            ddns-qualifying-suffix = "lan.nixos.test.";
+          };
+        };
+
+        services.kea.dhcp-ddns = {
+          enable = true;
+          settings = {
+            forward-ddns = {
+              # Configure updates of a forward zone named `lan.nixos.test`
+              # hosted at the nameserver at 10.0.0.2
+              # https://kea.readthedocs.io/en/kea-3.2.0/arm/ddns.html#adding-forward-dns-servers
+              ddns-domains = [
+                {
+                  name = "lan.nixos.test.";
+                  # Use a TSIG key in production!
+                  key-name = "";
+                  dns-servers = [
+                    {
+                      ip-address = "10.0.0.2";
+                      port = 53;
+                    }
+                  ];
+                }
+              ];
+            };
+          };
+        };
+
+        services.prometheus.exporters.kea = {
+          enable = true;
+          controlSocketPaths = [
+            config.services.kea.dhcp4.settings.control-socket.socket-name
+          ];
+        };
+      };
+
+    nameserver =
+      { config, pkgs, ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useDHCP = false;
+          firewall.allowedUDPPorts = [ 53 ];
+        };
+
+        services.resolved.enable = false;
+        systemd.network = {
+          enable = true;
+          networks = {
+            "01-eth1" = {
+              name = "eth1";
+              networkConfig = {
+                Address = "10.0.0.2/29";
+              };
+            };
+          };
+        };
+
+        # Set up an authoritative nameserver, serving the `lan.nixos.test`
+        # zone and configure an ACL that allows dynamic updates from
+        # the router's ip address.
+        # This ACL is likely insufficient for production usage. Please
+        # use TSIG keys.
+        services.knot =
+          let
+            zone = pkgs.writeTextDir "lan.nixos.test.zone" ''
+              @ SOA ns.nixos.test nox.nixos.test 0 86400 7200 3600000 172800
+              @ NS nameserver
+              nameserver A 10.0.0.3
+              router A 10.0.0.1
+            '';
+            zonesDir = pkgs.buildEnv {
+              name = "knot-zones";
+              paths = [ zone ];
+            };
+          in
+          {
+            enable = true;
+            extraArgs = [
+              "-v"
+            ];
+            settings = {
+              server.listen = [
+                "0.0.0.0@53"
+              ];
+
+              log.syslog.any = "info";
+
+              acl.dhcp_ddns = {
+                address = "10.0.0.1";
+                action = "update";
+              };
+
+              template.default = {
+                storage = zonesDir;
+                zonefile-sync = "-1";
+                zonefile-load = "difference-no-serial";
+                journal-content = "all";
+              };
+
+              zone."lan.nixos.test" = {
+                file = "lan.nixos.test.zone";
+                acl = [
+                  "dhcp_ddns"
+                ];
+              };
+            };
+          };
+
+      };
+
+    client =
+      { config, pkgs, ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+        systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+        services.resolved.enable = false;
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          firewall.enable = false;
+          interfaces.eth1.useDHCP = true;
+        };
+      };
+  };
+  testScript =
+    # python
+    ''
+      start_all()
+
+      router.wait_for_unit("kea-dhcp4-server.service")
+
+      with subtest("DHCPv4"):
+          client.systemctl("start systemd-networkd-wait-online.service")
+          client.wait_for_unit("systemd-networkd-wait-online.service")
+          client.wait_until_succeeds("ping -c 5 10.0.0.1")
+          router.wait_until_succeeds("ping -c 5 10.0.0.3")
+
+      with subtest("DDNS"):
+          nameserver.wait_until_succeeds("kdig +short client.lan.nixos.test @10.0.0.2 | grep -q 10.0.0.3")
+
+      with subtest("Prometheus Exporter"):
+        router.log(router.execute("curl 127.0.0.1:9547")[1])
+        router.succeed("curl --silent 127.0.0.1:9547 | grep -qE '^kea_dhcp4_addresses_assigned_total.*1.0$'")
+    '';
+}
diff --git a/nixos/tests/kea/dhcp6-postgres.nix b/nixos/tests/kea/dhcp6-postgres.nix
new file mode 100644
index 000000000000..af5778434fa8
--- /dev/null
+++ b/nixos/tests/kea/dhcp6-postgres.nix
@@ -0,0 +1,208 @@
+# This test verifies DHCPv6 interaction between a client and a router.
+# The DHCPv6 server uses a PostgreSQL database, where a reservation is
+# made through the control socket.
+# We then verify whether client and router can ping each other.
+
+{
+  pkgs,
+  lib,
+  ...
+}:
+{
+  meta.maintainers = with lib.maintainers; [ wfdewith ];
+
+  name = "dhcp6-postgres";
+
+  containers = {
+    router =
+      { config, pkgs, ... }:
+      {
+        virtualisation.interfaces.eth1 = {
+          vlan = 1;
+          assignIP = false;
+        };
+
+        networking = {
+          useDHCP = false;
+          firewall.enable = false;
+        };
+
+        services.resolved.enable = false;
+        systemd.network = {
+          enable = true;
+          networks = {
+            "01-eth1" = {
+              name = "eth1";
+              networkConfig = {
+                Address = "fc00:c0de::1/64";
+                IPv6SendRA = true;
+              };
+              ipv6Prefixes = [
+                {
+                  Prefix = "fc00:c0de::/64";
+                  AddressAutoconfiguration = false;
+                }
+              ];
+              ipv6SendRAConfig.Managed = true;
+            };
+          };
+        };
+
+        services.postgresql = {
+          enable = true;
+          settings = {
+            password_encryption = "md5";
+          };
+          initialScript = pkgs.writeText "init-kea-db" ''
+            CREATE ROLE kea WITH LOGIN PASSWORD 'kea';
+            CREATE DATABASE kea OWNER kea;
+          '';
+        };
+
+        services.kea.dhcp6 = {
+          enable = true;
+          extraArgs = [ "-X" ];
+          settings = {
+            valid-lifetime = 3600;
+            renew-timer = 900;
+            rebind-timer = 1800;
+
+            hooks-libraries = [
+              { library = "libdhcp_pgsql.so"; }
+              { library = "libdhcp_host_cmds.so"; }
+            ];
+
+            lease-database = {
+              type = "postgresql";
+              name = "kea";
+              user = "kea";
+              password = "kea";
+              host = "localhost";
+            };
+
+            hosts-databases = [
+              {
+                type = "postgresql";
+                name = "kea";
+                user = "kea";
+                password = "kea";
+                host = "localhost";
+              }
+            ];
+
+            control-sockets = [
+              {
+                socket-type = "unix";
+                socket-name = "/run/kea/dhcp6.sock";
+              }
+              {
+                socket-type = "http";
+                socket-address = "127.0.0.1";
+                socket-port = 8000;
+              }
+            ];
+
+            interfaces-config = {
+              interfaces = [
+                "eth1"
+              ];
+            };
+
+            subnet6 = [
+              {
+                id = 1;
+                subnet = "fc00:c0de::/64";
+                interface = "eth1";
+                pools = [
+                  {
+                    pool = "fc00:c0de::dead - fc00:c0de::dead";
+                  }
+                ];
+              }
+            ];
+          };
+        };
+
+        services.prometheus.exporters.kea = {
+          enable = true;
+          targets = [
+            "/run/kea/dhcp6.sock"
+          ];
+        };
+
+        environment.systemPackages = with pkgs; [ jq ];
+      };
+
+    client =
+      { config, pkgs, ... }:
+      {
+        virtualisation.interfaces.eth1 = {
+          vlan = 1;
+          assignIP = false;
+        };
+
+        services.resolved.enable = false;
+        systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+        networking = {
+          useDHCP = false;
+          firewall.enable = false;
+        };
+
+        systemd.network = {
+          enable = true;
+          networks = {
+            "01-eth1" = {
+              name = "eth1";
+              networkConfig = {
+                DHCP = true;
+              };
+              dhcpV6Config = {
+                DUIDType = "uuid";
+                DUIDRawData = "30:0e:49:fb:08:9f:44:d1:9d:47:a7:9c:9e:56:68:9a";
+              };
+            };
+          };
+        };
+      };
+  };
+  testScript =
+    # python
+    ''
+      import shlex
+
+      router.start()
+      router.systemctl("stop kea-dhcp6-server.service")
+      router.systemctl("stop prometheus-kea-exporter.service")
+
+      with subtest("PostgreSQL initialization"):
+        router.wait_for_unit("postgresql-setup.service")
+        router.succeed("kea-admin db-init pgsql -u kea -p kea -n kea")
+
+      with subtest("DHCPv6 reservation"):
+        router.systemctl("start kea-dhcp6-server.service")
+        router.wait_until_succeeds("kea-shell version-get")
+
+        reservation = r"""
+        "reservation": {
+          "subnet-id": 1,
+          "duid": "00:04:30:0e:49:fb:08:9f:44:d1:9d:47:a7:9c:9e:56:68:9a",
+          "ip-addresses": ["fc00:c0de::cafe"]
+        }
+        """
+        router.succeed(f"kea-shell reservation-add <<< {shlex.quote(reservation)} | jq -e 'all(.[], .result == 0)'")
+
+      with subtest("DHCPv6"):
+        client.start()
+        client.systemctl("start systemd-networkd-wait-online.service")
+        client.wait_for_unit("systemd-networkd-wait-online.service")
+        client.wait_until_succeeds("ping -c 5 fc00:c0de::1")
+        router.wait_until_succeeds("ping -c 5 fc00:c0de::cafe")
+
+      with subtest("Prometheus Exporter"):
+        router.systemctl("start prometheus-kea-exporter.service")
+        router.wait_for_open_port(9547)
+        router.log(router.execute("curl 127.0.0.1:9547")[1])
+        # Reservations don't count against this value, so check if it is still 0
+        router.succeed("curl --no-buffer 127.0.0.1:9547 | grep -qE '^kea_dhcp6_na_assigned_total.*0.0$'")
+    '';
+}
