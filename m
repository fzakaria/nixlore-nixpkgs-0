From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.netbox-kea: init
Date: Sat, 15 Mar 2025 14:28:41 +0000
Message-ID: <390144.patch.6c09720d0e09@nixpkgs.nixlore.dev>
In-Reply-To: <390144@nixpkgs.nixlore.dev>
References: <390144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390144/commits/6c09720d0e090a48854e0f383bc71c64647a828f
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |   1 +
 nixos/tests/netbox-kea.nix | 179 +++++++++++++++++++++++++++++++++++++
 2 files changed, 180 insertions(+)
 create mode 100644 nixos/tests/netbox-kea.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f9ecf72845ed..62667204ba50 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1078,6 +1078,7 @@ in
   nebula.reload = runTest ./nebula/reload.nix;
   neo4j = runTest ./neo4j.nix;
   netbird = runTest ./netbird.nix;
+  netbox-kea = runTest ./netbox-kea.nix;
   netbox-upgrade = runTest ./web-apps/netbox-upgrade.nix;
   netbox_4_4 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_4; };
   netbox_4_5 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_5; };
diff --git a/nixos/tests/netbox-kea.nix b/nixos/tests/netbox-kea.nix
new file mode 100644
index 000000000000..b0623862ff6e
--- /dev/null
+++ b/nixos/tests/netbox-kea.nix
@@ -0,0 +1,179 @@
+{ pkgs, lib, ... }:
+{
+  name = "netbox-kea";
+
+  nodes = {
+    server = {
+      environment.etc."netbox/secret.key".text = ''
+        secretsecretsecretsecretsecretsecretsecretsecret00
+      '';
+
+      services = {
+        postgresql = {
+          enable = true;
+          ensureDatabases = [ "netbox" ];
+          ensureUsers = [
+            {
+              name = "netbox";
+              ensureDBOwnership = true;
+            }
+          ];
+        };
+
+        netbox = {
+          enable = true;
+          secretKeyFile = "/etc/netbox/secret.key";
+          plugins = ps: [ ps.netbox-kea ];
+          settings.PLUGINS = [ "netbox_kea" ];
+        };
+
+        kea = {
+          ctrl-agent = {
+            enable = true;
+            settings = {
+              # see https://kea.readthedocs.io/en/kea-2.6.2/arm/agent.html
+              http-host = "127.0.0.1";
+              http-port = 8000;
+              authentication = {
+                type = "basic";
+                realm = "kea-control-agent";
+                clients = [
+                  {
+                    user = "admin";
+                    password = "1234";
+                  }
+                ];
+              };
+              control-sockets.dhcp4 = {
+                comment = "main server";
+                socket-type = "unix";
+                socket-name = "/run/kea/kea4-ctrl-socket";
+              };
+            };
+          };
+          dhcp4 = {
+            enable = true;
+            settings = {
+              interfaces-config.interfaces = [ "eth1" ];
+              control-socket = {
+                socket-type = "unix";
+                socket-name = "/run/kea/kea4-ctrl-socket";
+              };
+              hooks-libraries = [
+                {
+                  library = "${pkgs.kea}/lib/kea/hooks/libdhcp_lease_cmds.so";
+                }
+              ];
+              subnet4 = [
+                {
+                  id = 1;
+                  subnet = "192.0.2.0/24";
+                  pools = [
+                    {
+                      pool = "192.0.2.100-192.0.2.199";
+                    }
+                  ];
+                }
+              ];
+            };
+          };
+        };
+      };
+
+      # initial django database migrations exceeds default timeout
+      systemd.services.netbox.serviceConfig.TimeoutStartSec = "10min";
+    };
+    client = {
+      networking.interfaces = {
+        # prevent creation of default route from management network
+        eth0.useDHCP = false;
+        eth1 = {
+          ipv4.addresses = lib.mkForce [ ];
+          ipv6.addresses = lib.mkForce [ ];
+          useDHCP = true;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    server.start()
+    server.wait_for_unit("netbox.service")
+    server.wait_for_open_port(8001)
+
+    server.wait_for_unit("kea-dhcp4-server.service")
+    server.wait_for_unit("kea-ctrl-agent.service")
+    server.wait_for_open_port(8000)
+
+    with subtest("access kea control agent without proper authorisation"):
+        server.succeed("""
+          curl -s -X POST \
+            -H 'Content-Type: application/json' \
+            -d '{"command": "list-commands"}' \
+            http://localhost:8000/ \
+            | ${lib.getExe pkgs.jq} -r '.text' \
+            | grep 'Unauthorized'
+        """)
+
+    with subtest("access kea control agent"):
+        server.succeed("""
+          curl -s -X POST \
+            -H 'Content-Type: application/json' \
+            -u admin:1234 \
+            -d '{"command": "list-commands"}' \
+            http://localhost:8000/ \
+            | ${lib.getExe pkgs.jq} -r '.[].arguments.[]' \
+            | ${lib.getExe' pkgs.busybox "xargs"} \
+            | grep 'status-get'
+        """)
+
+    with subtest("get dhcp leases from kea control agent"):
+        print(server.succeed("""
+          curl -s -X POST \
+            -H 'Content-Type: application/json' \
+            -u admin:1234 \
+            -d '{"command": "lease4-get-all", "service": ["dhcp4"]}' \
+            http://localhost:8000/ \
+            | ${lib.getExe pkgs.jq} -r '.[].arguments.[] | length' \
+            | grep '0'
+        """))
+
+        client.start()
+        # TODO not working
+        client.wait_for_unit("dhcpcd.service")
+        client.succeed("ip -br a | grep -E 'eth1.*192.0.2.1[0-9]{2}'")
+
+        print(server.succeed("""
+          curl -s -X POST \
+            -H 'Content-Type: application/json' \
+            -u admin:1234 \
+            -d '{"command": "lease4-get-all", "service": ["dhcp4"]}' \
+            http://localhost:8000/ \
+            | ${lib.getExe pkgs.jq} -r '.[].arguments.[] | length' \
+            | grep '1'
+        """))
+
+    with subtest("plugin is installed"):
+        server.succeed("${lib.getExe pkgs.netbox} shell -c 'from django.conf import settings; print(settings.PLUGINS)' | grep netbox_kea")
+
+    with subtest("plugin is working"):
+        server.succeed("""
+          ${lib.getExe pkgs.netbox} shell <<_EOF
+          from netbox_kea.models import Server
+          Server.objects.create(
+              name="test-kea-server",
+              server_url="http://127.0.0.1:8000",
+              username="admin",
+              password="1234",
+              ssl_verify=False,
+              dhcp4=True,
+              dhcp6=False
+          )
+          _EOF
+        """)
+
+        # TODO check leases (should be one from previous test)
+  '';
+
+  meta.maintainers = with lib.maintainers; [ felbinger ];
+}
