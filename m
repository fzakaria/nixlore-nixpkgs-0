From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/tests/netbird: reorganize and add server tests
Date: Thu, 05 Feb 2026 18:04:04 +0000
Message-ID: <487367.patch.10e756f8cd84@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/10e756f8cd84078acac986cb250aece7a853ec5e
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the client test from netbird.nix into netbird/client.nix and add
a default.nix orchestrator. Add NixOS integration tests for the server
components:

- server-signal: verifies the signal service starts with correct state
  directory (regression test for the netbird-mgmt -> netbird-signal fix)
- server-management: tests basic management, relay config integration,
  and PostgreSQL backend
- server-relay: tests relay service startup with firewall rules
---
 nixos/tests/all-tests.nix                 |   2 +-
 nixos/tests/netbird.nix                   | 149 ----------------------
 nixos/tests/netbird/client.nix            | 149 ++++++++++++++++++++++
 nixos/tests/netbird/default.nix           |   8 ++
 nixos/tests/netbird/server-management.nix | 127 ++++++++++++++++++
 nixos/tests/netbird/server-relay.nix      |  48 +++++++
 nixos/tests/netbird/server-signal.nix     |  40 ++++++
 7 files changed, 373 insertions(+), 150 deletions(-)
 delete mode 100644 nixos/tests/netbird.nix
 create mode 100644 nixos/tests/netbird/client.nix
 create mode 100644 nixos/tests/netbird/default.nix
 create mode 100644 nixos/tests/netbird/server-management.nix
 create mode 100644 nixos/tests/netbird/server-relay.nix
 create mode 100644 nixos/tests/netbird/server-signal.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f6093eb7e14a..df49c84158c8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1060,7 +1060,7 @@ in
   nebula.connectivity = runTest ./nebula/connectivity.nix;
   nebula.reload = runTest ./nebula/reload.nix;
   neo4j = runTest ./neo4j.nix;
-  netbird = runTest ./netbird.nix;
+  netbird = import ./netbird { inherit runTest; };
   netbox-upgrade = runTest ./web-apps/netbox-upgrade.nix;
   netbox_4_4 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_4; };
   netbox_4_5 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_5; };
diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
deleted file mode 100644
index 6b798aaba40e..000000000000
--- a/nixos/tests/netbird.nix
+++ /dev/null
@@ -1,149 +0,0 @@
-{ pkgs, lib, ... }:
-{
-  name = "netbird";
-
-  meta.maintainers = with pkgs.lib.maintainers; [
-    nazarewk
-  ];
-
-  nodes = {
-    node = {
-      services.netbird = {
-        enable = true;
-        clients.custom.port = 51819;
-        ui.enable = true;
-
-        # Test advanced options
-        clients.advanced = {
-          port = 51830;
-          dns.disable = true;
-          routing.blockLanAccess = true;
-          mtu = 1280;
-          debug.anonymizeLogs = true;
-        };
-
-        # Test SSH and security options
-        clients.withSsh = {
-          port = 51831;
-          ssh.enable = true;
-          ssh.sftp.enable = true;
-          rosenpass.enable = true;
-          rosenpass.permissive = true;
-        };
-
-        # Test connection and server options
-        clients.selfhosted = {
-          port = 51832;
-          connection.lazy = true;
-          connection.networkMonitor = false;
-          server.managementUrl = "https://management.example.com:443";
-          hostname = "test-peer";
-        };
-      };
-    };
-  };
-
-  /*
-    Historically waiting for the NetBird client daemon initialization helped catch number of bugs with the service,
-     so we keep try to keep it here in as much details as it makes sense.
-
-    Initially `netbird status` returns a "Disconnected" messages:
-        OS: linux/amd64
-        Daemon version: 0.54.0
-        CLI version: 0.54.0
-        Profile: default
-        Management: Disconnected, reason: rpc error: code = FailedPrecondition desc = failed connecting to Management Service : context deadline exceeded
-        Signal: Disconnected
-        Relays: 0/0 Available
-        Nameservers: 0/0 Available
-        FQDN:
-        NetBird IP: N/A
-        Interface type: N/A
-        Quantum resistance: false
-        Lazy connection: false
-        Networks: -
-        Forwarding rules: 0
-        Peers count: 0/0 Connected
-
-    After a while passes it should start returning "NeedsLogin" help message.
-
-    As of ~0.53.0+ in ~30 second intervals the `netbird status` instead of "NeedsLogin" it briefly (for under 2 seconds) crashes with:
-
-        Error: status failed: failed connecting to Management Service : context deadline exceeded
-
-    This might be related to the following log line:
-
-        2025-08-11T15:03:25Z ERRO shared/management/client/grpc.go:65: failed creating connection to Management Service: context deadline exceeded
-  */
-  # TODO: confirm the whole solution is working end-to-end when netbird server is implemented
-  testScript = ''
-    import textwrap
-    import time
-
-    start_all()
-
-    def run_with_debug(node, cmd, check=True, display=True, **kwargs):
-      cmd = f"{cmd} 2>&1"
-      start = time.time()
-      ret, output = node.execute(cmd, **kwargs)
-      duration = time.time() - start
-      txt = f">>> {cmd=} {ret=} {duration=:.2f}:\n{textwrap.indent(output, '... ')}"
-      if check:
-        assert ret == 0, txt
-      if display:
-        print(txt)
-      return ret, output
-
-    def wait_until_rcode(node, cmd, rcode=0, retries=30, **kwargs):
-      def check_success(_last_try):
-        nonlocal output
-        ret, output = run_with_debug(node, cmd, **kwargs)
-        return ret == rcode
-
-      kwargs.setdefault('check', False)
-      output = None
-      with node.nested(f"waiting for {cmd=} to exit with {rcode=}"):
-          retry(check_success, retries)
-          return output
-
-    instances = ["netbird", "netbird-custom", "netbird-advanced", "netbird-withSsh", "netbird-selfhosted"]
-
-    for name in instances:
-      node.wait_for_unit(f"{name}.service")
-      node.wait_for_file(f"/var/run/{name}/sock")
-
-    for name in instances:
-      wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=5)
-
-    # Verify environment variables are set correctly for advanced client
-    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_DISABLE_DNS=true")
-    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_BLOCK_LAN_ACCESS=true")
-    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_ANONYMIZE=true")
-
-    # Verify environment variables for SSH client
-    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ALLOW_SERVER_SSH=true")
-    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_SSH_ALLOW_SFTP=true")
-    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ENABLE_ROSENPASS=true")
-    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ROSENPASS_PERMISSIVE=true")
-
-    # Verify environment variables for selfhosted client
-    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_ENABLE_LAZY_CONNECTION=true")
-    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_DISABLE_NETWORK_MONITOR=true")
-    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_HOSTNAME=test-peer")
-
-    # Verify config.json contains MTU and ManagementURL
-    node.succeed("cat /etc/netbird-advanced/config.d/50-nixos.json | grep -q '\"Mtu\": 1280'")
-    node.succeed("cat /etc/netbird-selfhosted/config.d/50-nixos.json | grep -q 'ManagementURL'")
-    node.succeed("cat /etc/netbird-selfhosted/config.d/50-nixos.json | grep -q 'management.example.com'")
-  ''
-  # The status used to turn into `NeedsLogin`, but recently started crashing instead.
-  # leaving the snippets in here, in case some update goes back to the old behavior and can be tested again
-  + lib.optionalString false ''
-    for name in instances:
-      #wait_until_rcode(node, f"{name} status |& grep -C20 NeedsLogin", 0, retries=20)
-      output = wait_until_rcode(node, f"{name} status", 1, retries=61)
-      msg = "Error: status failed: failed connecting to Management Service : context deadline exceeded"
-      assert output.strip() == msg, f"expected {msg=}, got {output=} instead"
-      wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=10)
-  '';
-}
diff --git a/nixos/tests/netbird/client.nix b/nixos/tests/netbird/client.nix
new file mode 100644
index 000000000000..6b798aaba40e
--- /dev/null
+++ b/nixos/tests/netbird/client.nix
@@ -0,0 +1,149 @@
+{ pkgs, lib, ... }:
+{
+  name = "netbird";
+
+  meta.maintainers = with pkgs.lib.maintainers; [
+    nazarewk
+  ];
+
+  nodes = {
+    node = {
+      services.netbird = {
+        enable = true;
+        clients.custom.port = 51819;
+        ui.enable = true;
+
+        # Test advanced options
+        clients.advanced = {
+          port = 51830;
+          dns.disable = true;
+          routing.blockLanAccess = true;
+          mtu = 1280;
+          debug.anonymizeLogs = true;
+        };
+
+        # Test SSH and security options
+        clients.withSsh = {
+          port = 51831;
+          ssh.enable = true;
+          ssh.sftp.enable = true;
+          rosenpass.enable = true;
+          rosenpass.permissive = true;
+        };
+
+        # Test connection and server options
+        clients.selfhosted = {
+          port = 51832;
+          connection.lazy = true;
+          connection.networkMonitor = false;
+          server.managementUrl = "https://management.example.com:443";
+          hostname = "test-peer";
+        };
+      };
+    };
+  };
+
+  /*
+    Historically waiting for the NetBird client daemon initialization helped catch number of bugs with the service,
+     so we keep try to keep it here in as much details as it makes sense.
+
+    Initially `netbird status` returns a "Disconnected" messages:
+        OS: linux/amd64
+        Daemon version: 0.54.0
+        CLI version: 0.54.0
+        Profile: default
+        Management: Disconnected, reason: rpc error: code = FailedPrecondition desc = failed connecting to Management Service : context deadline exceeded
+        Signal: Disconnected
+        Relays: 0/0 Available
+        Nameservers: 0/0 Available
+        FQDN:
+        NetBird IP: N/A
+        Interface type: N/A
+        Quantum resistance: false
+        Lazy connection: false
+        Networks: -
+        Forwarding rules: 0
+        Peers count: 0/0 Connected
+
+    After a while passes it should start returning "NeedsLogin" help message.
+
+    As of ~0.53.0+ in ~30 second intervals the `netbird status` instead of "NeedsLogin" it briefly (for under 2 seconds) crashes with:
+
+        Error: status failed: failed connecting to Management Service : context deadline exceeded
+
+    This might be related to the following log line:
+
+        2025-08-11T15:03:25Z ERRO shared/management/client/grpc.go:65: failed creating connection to Management Service: context deadline exceeded
+  */
+  # TODO: confirm the whole solution is working end-to-end when netbird server is implemented
+  testScript = ''
+    import textwrap
+    import time
+
+    start_all()
+
+    def run_with_debug(node, cmd, check=True, display=True, **kwargs):
+      cmd = f"{cmd} 2>&1"
+      start = time.time()
+      ret, output = node.execute(cmd, **kwargs)
+      duration = time.time() - start
+      txt = f">>> {cmd=} {ret=} {duration=:.2f}:\n{textwrap.indent(output, '... ')}"
+      if check:
+        assert ret == 0, txt
+      if display:
+        print(txt)
+      return ret, output
+
+    def wait_until_rcode(node, cmd, rcode=0, retries=30, **kwargs):
+      def check_success(_last_try):
+        nonlocal output
+        ret, output = run_with_debug(node, cmd, **kwargs)
+        return ret == rcode
+
+      kwargs.setdefault('check', False)
+      output = None
+      with node.nested(f"waiting for {cmd=} to exit with {rcode=}"):
+          retry(check_success, retries)
+          return output
+
+    instances = ["netbird", "netbird-custom", "netbird-advanced", "netbird-withSsh", "netbird-selfhosted"]
+
+    for name in instances:
+      node.wait_for_unit(f"{name}.service")
+      node.wait_for_file(f"/var/run/{name}/sock")
+
+    for name in instances:
+      wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=5)
+
+    # Verify environment variables are set correctly for advanced client
+    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_DISABLE_DNS=true")
+    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_BLOCK_LAN_ACCESS=true")
+    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_ANONYMIZE=true")
+
+    # Verify environment variables for SSH client
+    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ALLOW_SERVER_SSH=true")
+    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_SSH_ALLOW_SFTP=true")
+    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ENABLE_ROSENPASS=true")
+    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ROSENPASS_PERMISSIVE=true")
+
+    # Verify environment variables for selfhosted client
+    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_ENABLE_LAZY_CONNECTION=true")
+    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_DISABLE_NETWORK_MONITOR=true")
+    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_HOSTNAME=test-peer")
+
+    # Verify config.json contains MTU and ManagementURL
+    node.succeed("cat /etc/netbird-advanced/config.d/50-nixos.json | grep -q '\"Mtu\": 1280'")
+    node.succeed("cat /etc/netbird-selfhosted/config.d/50-nixos.json | grep -q 'ManagementURL'")
+    node.succeed("cat /etc/netbird-selfhosted/config.d/50-nixos.json | grep -q 'management.example.com'")
+  ''
+  # The status used to turn into `NeedsLogin`, but recently started crashing instead.
+  # leaving the snippets in here, in case some update goes back to the old behavior and can be tested again
+  + lib.optionalString false ''
+    for name in instances:
+      #wait_until_rcode(node, f"{name} status |& grep -C20 NeedsLogin", 0, retries=20)
+      output = wait_until_rcode(node, f"{name} status", 1, retries=61)
+      msg = "Error: status failed: failed connecting to Management Service : context deadline exceeded"
+      assert output.strip() == msg, f"expected {msg=}, got {output=} instead"
+      wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=10)
+  '';
+}
diff --git a/nixos/tests/netbird/default.nix b/nixos/tests/netbird/default.nix
new file mode 100644
index 000000000000..69d1631ba99f
--- /dev/null
+++ b/nixos/tests/netbird/default.nix
@@ -0,0 +1,8 @@
+{ runTest }:
+
+{
+  client = runTest ./client.nix;
+  server-signal = runTest ./server-signal.nix;
+  server-management = runTest ./server-management.nix;
+  server-relay = runTest ./server-relay.nix;
+}
diff --git a/nixos/tests/netbird/server-management.nix b/nixos/tests/netbird/server-management.nix
new file mode 100644
index 000000000000..d2562b5d3aab
--- /dev/null
+++ b/nixos/tests/netbird/server-management.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  ...
+}:
+{
+  name = "netbird-server-management";
+
+  meta.maintainers = with lib.maintainers; [
+    shuuri-labs
+  ];
+
+  nodes = {
+    management = {
+      services.netbird.server.management = {
+        enable = true;
+        domain = "mgmt.test";
+        turnDomain = "turn.test";
+        port = 8011;
+        metricsPort = 9090;
+        logLevel = "DEBUG";
+        oidcConfigEndpoint = "https://idp.test/.well-known/openid-configuration";
+
+        settings = {
+          # Use a test encryption key
+          DataStoreEncryptionKey = "test-encryption-key-for-testing";
+        };
+      };
+    };
+
+    managementWithRelay = {
+      services.netbird.server.management = {
+        enable = true;
+        domain = "mgmt-relay.test";
+        turnDomain = "turn.test";
+        port = 8011;
+        metricsPort = 9090;
+        oidcConfigEndpoint = "https://idp.test/.well-known/openid-configuration";
+
+        # Configure relay
+        relayAddresses = [ "rels://relay.test:443" ];
+        relaySecretFile = "/run/secrets/relay-secret";
+
+        settings = {
+          DataStoreEncryptionKey = "test-encryption-key-for-testing";
+        };
+      };
+
+      # Create a test secret file
+      systemd.services.netbird-management.preStart = lib.mkBefore ''
+        mkdir -p /run/secrets
+        echo "test-relay-secret" > /run/secrets/relay-secret
+      '';
+    };
+
+    managementWithPostgres = {
+      services.netbird.server.management = {
+        enable = true;
+        domain = "mgmt-pg.test";
+        turnDomain = "turn.test";
+        port = 8011;
+        metricsPort = 9090;
+        oidcConfigEndpoint = "https://idp.test/.well-known/openid-configuration";
+
+        store = {
+          engine = "postgres";
+          postgres.dsnFile = "/run/secrets/postgres-dsn";
+        };
+
+        settings = {
+          DataStoreEncryptionKey = "test-encryption-key-for-testing";
+        };
+      };
+
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ "netbird" ];
+        ensureUsers = [
+          {
+            name = "netbird";
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+
+      systemd.services.netbird-management = {
+        after = [ "postgresql.service" ];
+        requires = [ "postgresql.service" ];
+        preStart = lib.mkBefore ''
+          mkdir -p /run/secrets
+          echo "postgres://netbird@localhost/netbird?sslmode=disable" > /run/secrets/postgres-dsn
+        '';
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    # Test basic management server
+    management.wait_for_unit("netbird-management.service")
+    management.wait_for_open_port(8011)
+    management.wait_for_open_port(9090)
+
+    # Verify state directory exists
+    management.succeed("test -d /var/lib/netbird-mgmt")
+    management.succeed("test -d /var/lib/netbird-mgmt/data")
+
+    # Verify config file was generated
+    management.succeed("test -f /var/lib/netbird-mgmt/management.json")
+
+    # Test management with relay configuration
+    managementWithRelay.wait_for_unit("netbird-management.service")
+    managementWithRelay.wait_for_open_port(8011)
+
+    # Verify relay config is in the generated config
+    managementWithRelay.succeed("grep -q 'Relay' /var/lib/netbird-mgmt/management.json")
+    managementWithRelay.succeed("grep -q 'rels://relay.test:443' /var/lib/netbird-mgmt/management.json")
+
+    # Test management with PostgreSQL
+    managementWithPostgres.wait_for_unit("postgresql.service")
+    managementWithPostgres.wait_for_unit("netbird-management.service")
+    managementWithPostgres.wait_for_open_port(8011)
+
+    # Verify postgres engine is in config
+    managementWithPostgres.succeed("grep -q 'postgres' /var/lib/netbird-mgmt/management.json")
+  '';
+}
diff --git a/nixos/tests/netbird/server-relay.nix b/nixos/tests/netbird/server-relay.nix
new file mode 100644
index 000000000000..617cae38363f
--- /dev/null
+++ b/nixos/tests/netbird/server-relay.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  ...
+}:
+{
+  name = "netbird-server-relay";
+
+  meta.maintainers = with lib.maintainers; [
+    shuuri-labs
+  ];
+
+  nodes = {
+    relay =
+      { pkgs, ... }:
+      {
+        services.netbird.server.relay = {
+          enable = true;
+          port = 8443;
+          exposedAddress = "rels://relay.test:8443";
+          # pkgs.writeText is world-readable but acceptable for tests
+          authSecretFile = pkgs.writeText "relay-auth" "test-auth-secret";
+          logLevel = "debug";
+
+          stun = {
+            enable = true;
+            ports = [ 3478 ];
+          };
+
+          openFirewall = true;
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    # Test basic relay server
+    relay.wait_for_unit("netbird-relay.service")
+    relay.wait_for_open_port(8443)
+
+    # Verify state directory exists
+    relay.succeed("test -d /var/lib/netbird-relay")
+
+    # Verify firewall is configured (relay port and STUN)
+    relay.succeed("iptables -L INPUT -n | grep -q 8443")
+    relay.succeed("iptables -L INPUT -n | grep -q 3478")
+  '';
+}
diff --git a/nixos/tests/netbird/server-signal.nix b/nixos/tests/netbird/server-signal.nix
new file mode 100644
index 000000000000..9291ae7a486a
--- /dev/null
+++ b/nixos/tests/netbird/server-signal.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  ...
+}:
+{
+  name = "netbird-server-signal";
+
+  meta.maintainers = with lib.maintainers; [
+    shuuri-labs
+  ];
+
+  nodes = {
+    signal = {
+      services.netbird.server.signal = {
+        enable = true;
+        domain = "signal.test";
+        port = 8012;
+        metricsPort = 9091;
+        logLevel = "DEBUG";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    # Test basic signal server
+    signal.wait_for_unit("netbird-signal.service")
+
+    # Verify the service is running on the correct port
+    signal.wait_for_open_port(8012)
+    signal.wait_for_open_port(9091)
+
+    # Verify state directory is correct (not netbird-mgmt)
+    signal.succeed("test -d /var/lib/netbird-signal")
+
+    # Verify working directory is correct
+    signal.succeed("systemctl show netbird-signal -p WorkingDirectory | grep '/var/lib/netbird-signal'")
+  '';
+}
