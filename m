From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/gel-server: init module and test
Date: Sat, 19 Sep 2026 14:28:37 +0000
Message-ID: <564944.patch.f5ef08a07bc5@nixpkgs.nixlore.dev>
In-Reply-To: <564944@nixpkgs.nixlore.dev>
References: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944/commits/f5ef08a07bc5dc42521ad24cfc3734ae560adac1
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal service (package, dataDir, port, loopback bind, required
passwordFile applied once at bootstrap via --bootstrap-command-file;
no trust-auth mode). nixosTests.gel-server boots it, authenticates
over TCP with a file-provided password, and runs a query.

Assisted-by: OpenCode (Muse Spark)
---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/databases/gel-server.nix | 111 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/gel-server.nix                    |  30 +++++
 4 files changed, 143 insertions(+)
 create mode 100644 nixos/modules/services/databases/gel-server.nix
 create mode 100644 nixos/tests/gel-server.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7fb0c1e79616..b38c60d46a31 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -554,6 +554,7 @@
   ./services/databases/ferretdb.nix
   ./services/databases/firebird.nix
   ./services/databases/foundationdb.nix
+  ./services/databases/gel-server.nix
   ./services/databases/hbase-standalone.nix
   ./services/databases/influxdb2.nix
   ./services/databases/influxdb.nix
diff --git a/nixos/modules/services/databases/gel-server.nix b/nixos/modules/services/databases/gel-server.nix
new file mode 100644
index 000000000000..d00cbac1eaf0
--- /dev/null
+++ b/nixos/modules/services/databases/gel-server.nix
@@ -0,0 +1,111 @@
+# Gel database server.
+#
+# Minimal service: runs gel-server against a local data directory with a
+# file-provided admin password applied once at bootstrap. No trust-auth
+# mode, no ambient credentials.
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}: let
+  cfg = config.services.gel-server;
+in {
+  options.services.gel-server = {
+    enable = lib.mkEnableOption "Gel database server";
+
+    package = lib.mkPackageOption pkgs "gel-server" {};
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/gel-server";
+      description = "Database cluster directory.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5656;
+      description = "Port to listen on.";
+    };
+
+    bindAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "Address to listen on. Loopback unless TLS is reviewed.";
+    };
+
+    passwordFile = lib.mkOption {
+      type = lib.types.path;
+      description = ''
+        File containing the admin password, applied once when the cluster
+        is first bootstrapped. Read at runtime, never copied to the store.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "gel-server";
+      description = "User the server runs as.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "gel-server";
+      description = "Group the server runs as.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users = lib.mkIf (cfg.user == "gel-server") {
+      gel-server = {
+        isSystemUser = true;
+        group = cfg.group;
+        description = "Gel database server";
+      };
+    };
+    users.groups = lib.mkIf (cfg.group == "gel-server") {
+      gel-server = {};
+    };
+
+    systemd.services.gel-server = {
+      description = "Gel database server";
+      wantedBy = ["multi-user.target"];
+      after = ["network.target"];
+
+      preStart = ''
+        mkdir -p "${cfg.dataDir}"
+        chown ${cfg.user}:${cfg.group} "${cfg.dataDir}"
+        chmod 0700 "${cfg.dataDir}"
+        # First boot only: bootstrap the cluster with the admin password
+        # from the password file. EdgeQL single-quote escaping by doubling.
+        if [ ! -e "${cfg.dataDir}/PG_VERSION" ]; then
+          pass="$(cat "${cfg.passwordFile}")"
+          esc_pass="$(printf '%s' "$pass" | sed "s/'/'''/g")"
+          printf "ALTER ROLE admin SET password := '%s';" "$esc_pass" \
+            > "${cfg.dataDir}/bootstrap-admin.edgeql"
+          chmod 600 "${cfg.dataDir}/bootstrap-admin.edgeql"
+          ${lib.getExe cfg.package} \
+            -D "${cfg.dataDir}" \
+            --bootstrap-only \
+            --bootstrap-command-file "${cfg.dataDir}/bootstrap-admin.edgeql"
+          rm -f "${cfg.dataDir}/bootstrap-admin.edgeql"
+        fi
+        chown -R ${cfg.user}:${cfg.group} "${cfg.dataDir}"
+      '';
+
+      serviceConfig = {
+        ExecStart = ''
+          ${lib.getExe cfg.package} \
+            -D "${cfg.dataDir}" \
+            -P ${toString cfg.port} \
+            -I "${cfg.bindAddress}" \
+            --tls-cert-mode=generate_self_signed
+        '';
+        User = cfg.user;
+        Group = cfg.group;
+        # The server manages its postgres cluster itself (bundled fork
+        # binaries); no external database needed.
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b76170e0e6e9..8b3eb25a901e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -747,6 +747,7 @@ in
   gatus = runTest ./gatus.nix;
   gemstash = import ./gemstash.nix { inherit pkgs runTest; };
   geoclue2 = runTest ./geoclue2.nix;
+  gel-server = runTest ./gel-server.nix;
   geoserver = runTest ./geoserver.nix;
   gerrit = runTest ./gerrit.nix;
   getaddrinfo = runTest ./getaddrinfo.nix;
diff --git a/nixos/tests/gel-server.nix b/nixos/tests/gel-server.nix
new file mode 100644
index 000000000000..5043dbe84788
--- /dev/null
+++ b/nixos/tests/gel-server.nix
@@ -0,0 +1,30 @@
+# Gel database server: boot with a file-provided admin password,
+# authenticate over TCP, and run a query. No trust-auth anywhere.
+{pkgs, ...}: {
+  name = "gel-server";
+
+  nodes.machine = {...}: {
+    services.gel-server = {
+      enable = true;
+      passwordFile = pkgs.writeText "gel-test-admin-pw" "test-admin-pw";
+    };
+    environment.systemPackages = [pkgs.gel];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("gel-server.service")
+    machine.succeed(
+        "printf '%s' '{\"host\":\"127.0.0.1\",\"port\":5656,\"user\":\"admin\","
+        "\"password\":\"test-admin-pw\",\"branch\":\"main\",\"tls_security\":\"insecure\"}'"
+        " > /tmp/creds.json && chmod 600 /tmp/creds.json"
+    )
+    # First boot compiles the standard library; allow several minutes.
+    machine.wait_until_succeeds(
+        "gel --credentials-file /tmp/creds.json --connect-timeout 5s query 'select 1'",
+        timeout=900,
+    )
+    machine.succeed(
+        "test \"$(gel --credentials-file /tmp/creds.json query --output-format json 'select 1 + 1')\" = '[2]'"
+    )
+  '';
+}
