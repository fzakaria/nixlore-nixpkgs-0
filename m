From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] nixos/typedb: service module and server+client integration test
Date: Sat, 19 Sep 2026 23:13:08 +0000
Message-ID: <565068.patch.7682ff766399@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/7682ff7663996936ac796c8d7e64b9e10bf0a639
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Foreground systemd service with DynamicUser, loopback binding and
firewall opt-in, telemetry reporting off by default. Test exercises
schema/insert/query/restart-persistence through typedb-console.
---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/databases/typedb.nix | 133 ++++++++++++++++++++
 nixos/tests/typedb.nix                      |  55 ++++++++
 3 files changed, 189 insertions(+)
 create mode 100644 nixos/modules/services/databases/typedb.nix
 create mode 100644 nixos/tests/typedb.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7f1eb380cd40..3ac124859f58 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -539,6 +539,7 @@
   ./services/databases/rethinkdb.nix
   ./services/databases/surrealdb.nix
   ./services/databases/tigerbeetle.nix
+  ./services/databases/typedb.nix
   ./services/databases/victorialogs.nix
   ./services/databases/victoriametrics.nix
   ./services/desktops/accountsservice.nix
diff --git a/nixos/modules/services/databases/typedb.nix b/nixos/modules/services/databases/typedb.nix
new file mode 100644
index 000000000000..000f1fbdff4a
--- /dev/null
+++ b/nixos/modules/services/databases/typedb.nix
@@ -0,0 +1,133 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.typedb;
+in
+{
+  options = {
+    services.typedb = {
+      enable = lib.mkEnableOption "TypeDB, a strongly-typed database with a rich and logical type system";
+
+      package = lib.mkPackageOption pkgs "typedb" { };
+
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1:1729";
+        example = "127.0.0.1:1729";
+        description = ''
+          Address (host:port) the TypeDB driver protocol listens on.
+          Loopback by default; set a LAN address together with
+          {option}`openFirewall` only on trusted networks (TypeDB has no
+          read-only role; any credential holder can write).
+        '';
+      };
+
+      httpListenAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1:8000";
+        example = "127.0.0.1:8000";
+        description = ''
+          Address (host:port) the TypeDB HTTP endpoint listens on.
+        '';
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open the firewall for the driver and HTTP ports. Off by default;
+          the service binds loopback unless the addresses above say otherwise.
+        '';
+      };
+
+      diagnosticsReporting = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Send metrics and error reports to the vendor. Off by default;
+          enable explicitly if you want to share telemetry with TypeDB.
+        '';
+      };
+
+      diagnosticsMonitoring = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Expose the diagnostics monitoring HTTP endpoint (default port 4104).
+          Off by default.
+        '';
+      };
+
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [
+          "--server.advertise-address"
+          "db.internal:1729"
+        ];
+        description = ''
+          Additional command line flags for typedb-server. Every server
+          config.yml key is also a --dotted.path flag.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [
+        1729
+        8000
+      ];
+    };
+
+    systemd.services.typedb = {
+      description = "TypeDB server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.concatStringsSep " " (
+          [
+            "${cfg.package}/bin/typedb-server"
+            "--storage.data-directory=/var/lib/typedb/data"
+            "--logging.directory=/var/log/typedb"
+            "--server.listen-address=${cfg.listenAddress}"
+            "--server.http.listen-address=${cfg.httpListenAddress}"
+            "--diagnostics.reporting.metrics=${lib.boolToString cfg.diagnosticsReporting}"
+            "--diagnostics.reporting.errors=${lib.boolToString cfg.diagnosticsReporting}"
+            "--diagnostics.monitoring.enabled=${lib.boolToString cfg.diagnosticsMonitoring}"
+          ]
+          ++ cfg.extraFlags
+        );
+        DynamicUser = true;
+        StateDirectory = "typedb";
+        LogsDirectory = "typedb";
+        Restart = "on-failure";
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ caniko ];
+}
diff --git a/nixos/tests/typedb.nix b/nixos/tests/typedb.nix
new file mode 100644
index 000000000000..dd02129f9b1f
--- /dev/null
+++ b/nixos/tests/typedb.nix
@@ -0,0 +1,55 @@
+# Integration test: TypeDB server (services.typedb) with the Console client.
+# Exercises schema/insert/query through typedb-console, then reboots and
+# proves the data survived (restart persistence).
+{
+  lib,
+  pkgs,
+  ...
+}:
+{
+  name = "typedb";
+
+  nodes.server =
+    { pkgs, ... }:
+    {
+      services.typedb.enable = true;
+      environment.systemPackages = [ pkgs.typedb-console ];
+    };
+
+  testScript = ''
+    start_all()
+    server.wait_for_unit("typedb.service")
+    server.wait_for_open_port(1729)
+
+    console = "typedb-console --address 127.0.0.1:1729 --tls-disabled --username admin --password password"
+
+    # Schema + write + read through the Console client.
+    server.succeed(
+        f"{console}"
+        ' --command "database create testdb"'
+        ' --command "transaction testdb schema"'
+        ' --command "define entity person, owns name; attribute name, value string;"'
+        ' --command "commit"'
+        ' --command "transaction testdb write"'
+        " --command 'insert $p isa person, has name \"ada\";'"
+        ' --command "commit"'
+        ' --command "transaction testdb read"'
+        ' --command "match $p isa person, has name $n; select $n;"'
+        " | grep -q ada"
+    )
+
+    # Restart persistence: reboot, same query still answers.
+    server.shutdown()
+    server.start()
+    server.wait_for_unit("typedb.service")
+    server.wait_for_open_port(1729)
+    server.succeed(
+        f"{console}"
+        ' --command "transaction testdb read"'
+        ' --command "match $p isa person, has name $n; select $n;"'
+        " | grep -q ada"
+    )
+  '';
+
+  meta.maintainers = with lib.maintainers; [ caniko ];
+}
