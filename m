From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fleet: init module
Date: Fri, 09 Jan 2026 15:22:14 +0000
Message-ID: <478440.patch.981a4a76d5bd@nixpkgs.nixlore.dev>
In-Reply-To: <478440@nixpkgs.nixlore.dev>
References: <478440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478440/commits/981a4a76d5bd6a0e9bbc3a7c2e1a0f751d8381bc
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/fleet.nix         | 239 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/fleet.nix                         |  22 ++
 pkgs/by-name/fl/fleet/package.nix             |   4 +
 6 files changed, 269 insertions(+)
 create mode 100644 nixos/modules/services/misc/fleet.nix
 create mode 100644 nixos/tests/fleet.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 41a950d6ce0b..dc2ba92e870f 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -38,6 +38,8 @@
 
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
 
+- [Fleet](https://fleetdm.com), open-source device management. Available as [services.fleet](#opt-services.fleet.enable).
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad943c98fc9b..159e7899f653 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -849,6 +849,7 @@
   ./services/misc/evremap.nix
   ./services/misc/felix.nix
   ./services/misc/flaresolverr.nix
+  ./services/misc/fleet.nix
   ./services/misc/forgejo.nix
   ./services/misc/freeswitch.nix
   ./services/misc/fstrim.nix
diff --git a/nixos/modules/services/misc/fleet.nix b/nixos/modules/services/misc/fleet.nix
new file mode 100644
index 000000000000..5168031c48f2
--- /dev/null
+++ b/nixos/modules/services/misc/fleet.nix
@@ -0,0 +1,239 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+
+  cfg = config.services.fleet;
+
+  settingsFormat = pkgs.formats.yaml { };
+
+  configFile = settingsFormat.generate "fleet.yaml" cfg.settings;
+in
+{
+  options.services.fleet = {
+    enable = lib.mkEnableOption "Fleet osquery server";
+
+    package = lib.mkPackageOption pkgs "fleet" { };
+
+    user = lib.mkOption {
+      type = types.str;
+      description = ''
+        The user under which fleet runs.
+      '';
+      default = "fleet";
+    };
+
+    group = lib.mkOption {
+      type = types.str;
+      description = ''
+        The group under which fleet runs.
+      '';
+      default = "fleet";
+    };
+
+    createDatabaseLocally = lib.mkOption {
+      type = types.bool;
+      description = "Whether to create the MySQL database locally.";
+      default = true;
+    };
+
+    createRedisLocally = lib.mkOption {
+      type = types.bool;
+      description = "Whether to create the Redis database locally.";
+      default = true;
+    };
+
+    settings = lib.mkOption {
+      type = types.nullOr (
+        types.submodule {
+          freeformType = settingsFormat.type;
+          options = {
+            mysql = {
+              protocol = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = "Which protocol to use to connect with the MySQL instance.";
+              };
+
+              address = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = "The address of the MySQL server that Fleet should connect to.";
+              };
+
+              database = lib.mkOption {
+                type = types.nullOr types.str;
+                default = "fleet";
+                description = "The name of the MySQL database which Fleet will use.";
+              };
+
+              username = lib.mkOption {
+                type = types.nullOr types.str;
+                default = "fleet";
+                description = "The username to use when connecting to the MySQL instance.";
+              };
+
+              password = lib.mkOption {
+                type = types.nullOr types.str;
+                default = "fleet";
+                description = "The password to use when connecting to the MySQL instance.";
+              };
+            };
+
+            redis = {
+              address = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = "The address of the Redis server that Fleet should connect to.";
+              };
+
+              username = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = "The username to use when connecting to the Redis instance.";
+              };
+
+              password = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = "The password to use when connecting to the Redis instance.";
+              };
+            };
+          };
+        }
+      );
+      default = { };
+      description = ''
+        Fleet configuration. Please refer to
+        <https://fleetdm.com/docs/configuration/fleet-server-configuration> for details.
+      '';
+      example = {
+        mysql = {
+          address = "localhost:3306";
+          database = "fleet";
+          username = "fleet";
+        };
+        redis.address = "localhost:6379";
+        server.tls = false;
+      };
+    };
+
+    environmentFile = lib.mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Environment file to override settings with. Refer to
+        <https://fleetdm.com/docs/configuration/fleet-server-configuration>.
+      '';
+      example = "/var/lib/secrets/fleet-secrets";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users."${cfg.user}" = {
+      isSystemUser = true;
+      group = cfg.group;
+      extraGroups = lib.mkIf cfg.createRedisLocally [ config.services.redis.servers.fleet.group ];
+    };
+
+    users.groups."${cfg.group}" = { };
+
+    services.fleet.settings = {
+      mysql = lib.mkIf cfg.createDatabaseLocally {
+        protocol = "unix";
+        address = "/run/mysqld/mysqld.sock";
+      };
+
+      redis = lib.mkIf cfg.createRedisLocally {
+        address = "localhost:${toString config.services.redis.servers.fleet.port}";
+      };
+    };
+
+    services.mysql = lib.mkIf cfg.createDatabaseLocally {
+      enable = true;
+      package = lib.mkDefault pkgs.mysql80;
+      ensureDatabases = [ cfg.settings.mysql.database ];
+      ensureUsers = [
+        {
+          name = cfg.settings.mysql.username;
+          ensurePermissions."${cfg.settings.mysql.database}.*" = "ALL PRIVILEGES";
+        }
+      ];
+    };
+
+    services.redis.servers.fleet = lib.mkIf cfg.createRedisLocally {
+      enable = true;
+      port = 6381;
+    };
+
+    systemd.services.fleet = {
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network-online.target"
+      ]
+      ++ lib.optionals cfg.createDatabaseLocally [ "mysql.service" ]
+      ++ lib.optionals cfg.createRedisLocally [ "redis-fleet.service" ];
+      wants = [ "network-online.target" ];
+      requires =
+        lib.optionals cfg.createDatabaseLocally [ "mysql.service" ]
+        ++ lib.optionals cfg.createRedisLocally [ "redis-fleet.service" ];
+
+      preStart = ''
+        ${lib.getExe cfg.package} prepare db \
+          --config ${configFile} \
+          --no-prompt
+      '';
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} serve --config ${configFile}";
+        EnvironmentFile = cfg.environmentFile;
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
+        RestartSec = 5;
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "~@clock"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@module"
+          "~@mount"
+          "~@obsolete"
+          "~@privileged"
+          "~@raw-io"
+          "~@reboot"
+          "~@resources"
+          "~@swap"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ bddvlpr ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c1f95c651af9..f2001505f47e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -589,6 +589,7 @@ in
   fish = runTest ./fish.nix;
   flannel = runTestOn [ "x86_64-linux" ] ./flannel.nix;
   flaresolverr = runTest ./flaresolverr.nix;
+  fleet = runTest ./fleet.nix;
   flood = runTest ./flood.nix;
   fluent-bit = runTest ./fluent-bit.nix;
   fluentd = runTest ./fluentd.nix;
diff --git a/nixos/tests/fleet.nix b/nixos/tests/fleet.nix
new file mode 100644
index 000000000000..23ebb8403a92
--- /dev/null
+++ b/nixos/tests/fleet.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+{
+  name = "fleet";
+  meta.maintainers = with lib.maintainers; [ bddvlpr ];
+
+  nodes.machine = {
+    services.fleet = {
+      enable = true;
+
+      createDatabaseLocally = true;
+      createRedisLocally = true;
+
+      settings.server.tls = false;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("fleet.service")
+    machine.wait_for_open_port(8080)
+    machine.succeed("curl --fail http://localhost:8080/")
+  '';
+}
diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 1b3feb13c58c..2d94ecf695d5 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -9,6 +9,7 @@
   buildGoModule,
   go-bindata,
   versionCheckHook,
+  nixosTests,
 }:
 let
   pname = "fleet";
@@ -86,6 +87,9 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     inherit frontend;
+    tests = {
+      inherit (nixosTests) fleet;
+    };
   };
 
   meta = {
