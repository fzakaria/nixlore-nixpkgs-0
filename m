From: "Leandro Emmanuel Reina Kiperman" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/memgraph: init module
Date: Mon, 03 Aug 2026 11:15:25 +0000
Message-ID: <548777.patch.b321231e0d0e@nixpkgs.nixlore.dev>
In-Reply-To: <548777@nixpkgs.nixlore.dev>
References: <548777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548777/commits/b321231e0d0ed69a49d20c03a87a48499c83344a
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/databases/memgraph.nix | 176 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/memgraph.nix                      |  68 +++++++
 pkgs/by-name/me/memgraph/package.nix          |   5 +
 6 files changed, 253 insertions(+)
 create mode 100644 nixos/modules/services/databases/memgraph.nix
 create mode 100644 nixos/tests/memgraph.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8c05099cd3f1..db81de958693 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -217,6 +217,8 @@
 
 - [Grimmory](https://grimmory.org/), a self-hosted library for your ebooks, comics, and audiobooks. Available as [services.grimmory](#opt-services.grimmory.enable).
 
+- [Memgraph](https://memgraph.com/), a high performance, in-memory, transactional graph database. Available as [services.memgraph](#opt-services.memgraph.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9c63050bf20a..461c7c1bd127 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -571,6 +571,7 @@
   ./services/databases/kvrocks.nix
   ./services/databases/lldap.nix
   ./services/databases/memcached.nix
+  ./services/databases/memgraph.nix
   ./services/databases/monetdb.nix
   ./services/databases/mongodb.nix
   ./services/databases/mysql.nix
diff --git a/nixos/modules/services/databases/memgraph.nix b/nixos/modules/services/databases/memgraph.nix
new file mode 100644
index 000000000000..3b9240797c4a
--- /dev/null
+++ b/nixos/modules/services/databases/memgraph.nix
@@ -0,0 +1,176 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.memgraph;
+
+in
+{
+  options.services.memgraph = {
+    enable = lib.mkEnableOption "High-performance open-source in-memory graph database";
+    package = lib.mkPackageOption pkgs "memgraph" { };
+    openFirewall = lib.mkOption {
+      default = false;
+      example = true;
+      description = "Whether to open the ports configured in {option}`services.memgraph.settings` on the firewall.";
+      type = lib.types.bool;
+    };
+
+    settings = lib.mkOption {
+      description = ''
+        See <https://memgraph.com/docs/database-management/configuration#list-of-configuration-flags>
+      '';
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (oneOf [
+            str
+            int
+            path
+            bool
+          ]);
+        options = {
+          bolt-address = lib.mkOption {
+            description = "IP address on which the Bolt server should listen";
+            type = lib.types.str;
+            default = "0.0.0.0";
+          };
+          bolt-port = lib.mkOption {
+            description = "Port on which the Bolt server should listen";
+            type = lib.types.port;
+            default = 7687;
+          };
+
+          metrics-address = lib.mkOption {
+            description = "Host for HTTP server for exposing metrics";
+            type = lib.types.str;
+            default = "0.0.0.0";
+          };
+          metrics-port = lib.mkOption {
+            description = "Port for HTTP server for exposing metrics";
+            type = lib.types.port;
+            default = 9091;
+          };
+
+          monitoring-address = lib.mkOption {
+            description = "IP address where the Memgraph's monitoring WebSocket server should listen";
+            type = lib.types.str;
+            default = "0.0.0.0";
+          };
+          monitoring-port = lib.mkOption {
+            description = "Port on which the Memgraph's monitoring WebSocket server should listen";
+            type = lib.types.port;
+            default = 7444;
+          };
+
+          data-directory = lib.mkOption {
+            description = "Path to directory in which to save all permanent data";
+            type = lib.types.path;
+            default = "/var/lib/memgraph";
+            readOnly = true;
+          };
+        };
+      };
+      default = { };
+      example = lib.literalExpression ''
+        {
+          telemetry-enabled = false;
+          init-file = ./create_users.cypherl;
+        }
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      description = ''
+        Path to environment file containing secrets like MEMGRAPH_USER or MEMGRAPH_PASSWORD.
+        {option}`services.memgraph.settings` take precedence over these
+
+        See <https://memgraph.com/docs/database-management/configuration#environment-variables>
+      '';
+      type = lib.types.nullOr lib.types.path;
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [
+      cfg.settings.bolt-port
+      cfg.settings.metrics-port
+      cfg.settings.monitoring-port
+    ];
+    environment.systemPackages = [ cfg.package ];
+    systemd.services.memgraph = {
+      description = "Memgraph: High performance, in-memory, transactional graph database";
+      documentation = [ "https://memgraph.com/docs" ];
+
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe cfg.package} ${
+          lib.escapeShellArgs (
+            builtins.map (
+              { name, value }:
+              "--${name}=${if builtins.isBool value then lib.boolToString value else toString value}"
+            ) (lib.attrsToList cfg.settings)
+          )
+        }";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        DynamicUser = true;
+        StateDirectory = "memgraph";
+        WorkingDirectory = "/var/lib/memgraph";
+        StateDirectoryMode = "1700";
+
+        CapabilityBoundingSet = [ "" ];
+        DeviceAllow = [ "" ];
+        KeyringMode = "private";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "all"; # Required to check on vm.max_map_count
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        ReadWritePaths = [ "/var/lib/memgraph" ];
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        SystemCallErrorNumber = "EPERM";
+      };
+    };
+
+    services.logrotate.settings.memgraph = lib.mkIf cfg.settings.audit-enabled {
+      files = "/var/lib/memgraph/audit/audit.log";
+      frequency = "daily";
+      rotate = 365;
+      postrotate = "${lib.getExe pkgs.killall} -s SIGUSR2 memgraph";
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ kip93 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3fc63c743d63..642f3e9c27d5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1116,6 +1116,7 @@ in
   };
   meilisearch = runTest ./meilisearch.nix;
   memcached = runTest ./memcached.nix;
+  memgraph = runTest ./memgraph.nix;
   merecat = runTest ./merecat.nix;
   meshtasticd = runTest ./networking/meshtasticd.nix;
   metabase = runTest ./metabase.nix;
diff --git a/nixos/tests/memgraph.nix b/nixos/tests/memgraph.nix
new file mode 100644
index 000000000000..996ccdfbd7dd
--- /dev/null
+++ b/nixos/tests/memgraph.nix
@@ -0,0 +1,68 @@
+{ lib, ... }: {
+  name = "memgraph";
+  containers.machine.services.memgraph.enable = true;
+  testScript = { containers, ... }: ''
+    import csv
+    from shlex import quote
+
+    def mgconsole(cmd: str):
+      return list(csv.reader(machine.succeed(f"""
+        printf '%s\\n' {quote(cmd)} | tee /dev/stderr \
+        | mgconsole --output_format=csv | tee /dev/stderr
+      """).splitlines()))
+
+    machine.wait_for_unit("memgraph.service")
+    machine.wait_for_open_port(7687)
+
+    assert mgconsole("""
+      SHOW VERSION;
+    """) == [
+      ["version"],
+      ['"${containers.machine.services.memgraph.package.version}"'],
+    ]
+    assert mgconsole("""
+      CREATE INDEX ON :Person(name);
+    """) == []
+    assert mgconsole("""
+      SHOW INDEX INFO;
+    """) == [
+      ["index type",       "label",    "property", "count"],
+      ['"label+property"', '"Person"', '["name"]', "0"],
+    ]
+    assert mgconsole("""
+      CREATE CONSTRAINT ON (p:Person)
+      ASSERT EXISTS (p.name);
+      CREATE CONSTRAINT ON (p:Person)
+      ASSERT p.name IS TYPED STRING;
+    """) == []
+    assert mgconsole("""
+      SHOW CONSTRAINT INFO;
+    """) == [
+      ["constraint type", "label",    "properties", "data_type"],
+      ['"exists"',        '"Person"', '"name"',     '""'],
+      ['"data_type"',     '"Person"', '"name"',     '"STRING"'],
+    ]
+    assert mgconsole("""
+      CREATE
+        (alice:Person {name: "alice"}),
+        (bob:Person {name: "bob"}),
+        (alice)-[:KNOWS]->(bob),
+        (bob)-[:KNOWS]->(alice);
+    """) == []
+    assert mgconsole("""
+      MATCH (n:Person) RETURN count(n) AS people;
+    """) == [
+      ["people"],
+      ["2"],
+    ]
+    assert mgconsole("""
+      MATCH (:Person)-[r:KNOWS]->(:Person)
+      RETURN count(r) AS knows;
+    """) == [
+      ["knows"],
+      ["2"],
+    ]
+  '';
+
+  meta.maintainers = with lib.maintainers; [ kip93 ];
+}
diff --git a/pkgs/by-name/me/memgraph/package.nix b/pkgs/by-name/me/memgraph/package.nix
index 1914d7843fcc..b52e9f49add4 100644
--- a/pkgs/by-name/me/memgraph/package.nix
+++ b/pkgs/by-name/me/memgraph/package.nix
@@ -8,6 +8,7 @@
   libz,
   openssl,
   python313,
+  nixosTests,
 }:
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
@@ -66,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -sf ../lib/memgraph/memgraph $out/bin
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) memgraph;
+  };
+
   meta = {
     description = "High-performance open-source in-memory graph database";
     homepage = "https://memgraph.com/";
