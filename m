From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gopodder: init gopodder
Date: Fri, 14 Aug 2026 02:47:45 +0000
Message-ID: <552505.patch.d3ccf2ac01eb@nixpkgs.nixlore.dev>
In-Reply-To: <552505@nixpkgs.nixlore.dev>
References: <552505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552505/commits/d3ccf2ac01eb71270bf7d915546ef945a1cad135
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/gopodder.nix      | 206 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/gopodder.nix                      |  39 ++++
 5 files changed, 249 insertions(+)
 create mode 100644 nixos/modules/services/misc/gopodder.nix
 create mode 100644 nixos/tests/gopodder.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 61904296d91f..77c01b0fd3d9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -100,6 +100,8 @@
 
 - [gophernicus](https://github.com/gophernicus/gophernicus), a modern gopher daemon. Available at [services.gophernicus](#opt-services.gophernicus.enable).
 
+- [gopodder](https://github.com/cbrgm/gopodder), a self-hostable podcast synchronization server compatible with the gPodder API. Available as [services.gopodder](#opt-services.gopodder.enable).
+
 - [Unpackerr](https://unpackerr.zip), extracts downloads for Radarr, Sonarr, Lidarr, Readarr, and/or a Watch folder. Available as [services.unpackerr](#opt-services.unpackerr.enable).
 
 - [ioquake3](https://ioquake3.org), a open-source port of the 3D action shooter Quake 3 Arena. Available as [programs.ioquake3](#opt-programs.ioquake3.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fef459fe7e89..d68de71d0936 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -913,6 +913,7 @@
   ./services/misc/gitweb.nix
   ./services/misc/gollum.nix
   ./services/misc/gophernicus.nix
+  ./services/misc/gopodder.nix
   ./services/misc/gotenberg.nix
   ./services/misc/gpsd.nix
   ./services/misc/graphical-desktop.nix
diff --git a/nixos/modules/services/misc/gopodder.nix b/nixos/modules/services/misc/gopodder.nix
new file mode 100644
index 000000000000..36e87cc52a05
--- /dev/null
+++ b/nixos/modules/services/misc/gopodder.nix
@@ -0,0 +1,206 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+with lib;
+let
+  cfg = config.services.gopodder;
+
+  usePostgres = cfg.database.type == "postgres";
+in
+{
+  options.services.gopodder = {
+    enable = mkEnableOption "Gopodder, podcast synchronization server";
+
+    package = mkPackageOption pkgs "gopodder" { };
+
+    host = mkOption {
+      type = types.str;
+      default = "0.0.0.0";
+      example = "127.0.0.1";
+      description = "Host address Gopodder binds to.";
+    };
+
+    debugHost = mkOption {
+      type = types.str;
+      default = "";
+      example = "";
+      description = "Listen address for debug/metrics (disabled if empty).";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8080;
+      example = 4242;
+      description = "TCP port Gopodder host will listen on.";
+    };
+
+    logLevel = mkOption {
+      type = types.enum [
+        "debug"
+        "info"
+        "warn"
+        "error"
+      ];
+      default = "info";
+      example = "debug";
+      description = "Log level (debug, info, warn, error)";
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = "Path to file containing runtime secrets, such as `GOPODDER_DB_PASSWORD`";
+      example = "/run/secrets/gopodder.env";
+    };
+
+    database = {
+      type = mkOption {
+        type = types.enum [
+          "sqlite"
+          "postgres"
+        ];
+        default = "sqlite";
+        description = "Database type to use";
+      };
+
+      host = mkOption {
+        type = types.str;
+        default = "";
+        description = "PostgreSQL host";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 5432;
+        description = "PostgreSQL port";
+      };
+
+      name = mkOption {
+        type = types.str;
+        default = "gopodder";
+        description = "PostgreSQL database name";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "gopodder";
+        description = "PostgreSQL user";
+      };
+
+      createLocally = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to create a local PostgreSQL database automatically";
+      };
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "gopodder";
+      description = "User account under which Gopodder runs";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "gopodder";
+      description = "Group under which Gopodder runs";
+    };
+
+    openFirewall = mkOption {
+      description = "Open ports in the firewall for the Gopodder web interface.";
+      default = false;
+      type = types.bool;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.database.createLocally -> usePostgres;
+        message = "services.gopodder.database.createLocally is enabled but not database.type is not postgres";
+      }
+      {
+        assertion = cfg.database.createLocally -> cfg.database.host == "";
+        message = "services.gopodder.database.host must be empty when services.gopodder.database.createLocally is enabled";
+      }
+      {
+        assertion =
+          cfg.database.createLocally
+          -> cfg.database.user == cfg.user && cfg.database.user == cfg.database.name;
+        message = "specifying services.gopodder.database.user should be the same as services.gopodder.user as well as services.gopodder.database.name when running a local db setup";
+      }
+      {
+        assertion = (usePostgres && !cfg.database.createLocally) -> cfg.environmentFile != null;
+        message = "specifying services.gopodder.environmentFile is not supported when used along with a local db setup";
+      }
+    ];
+
+    services.postgresql = mkIf (cfg.database.createLocally) {
+      enable = true;
+      ensureUsers = [
+        {
+          name = "${cfg.database.user}";
+          ensureDBOwnership = true;
+        }
+      ];
+      ensureDatabases = [ cfg.database.name ];
+    };
+
+    systemd.services.gopodder = {
+      description = "Gopodder podcast synchronization server";
+      wantedBy = [ "multi-user.target" ];
+      requires = optionals cfg.database.createLocally [
+        "postgresql.target"
+      ];
+      after = [
+        "network.target"
+      ]
+      ++ optionals cfg.database.createLocally [
+        "postgresql.target"
+      ];
+      environment = {
+        GOPODDER_LISTEN_ADDRESS = cfg.host + ":" + toString cfg.port;
+        GOPODDER_DEBUG_ADDRESS = cfg.debugHost;
+        GOPODDER_DB_BACKEND = cfg.database.type;
+        GOPODDER_LOG_LEVEL = cfg.logLevel;
+        GOPODDER_DB_PATH = mkIf (!usePostgres) "gopodder.db";
+      }
+      // optionalAttrs (cfg.database.createLocally) {
+        GOPODDER_DB_POSTGRES =
+          if cfg.database.host == "" then
+            "host=/run/postgresql dbname=${cfg.database.name} user=${cfg.database.user}"
+          else
+            "host=${cfg.database.host} port=${toString cfg.database.port} dbname=${cfg.database.name} user=${cfg.database.user}";
+      };
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = "${cfg.package}/bin/gopodder serve";
+        WorkingDirectory = "/var/lib/gopodder";
+        StateDirectory = "gopodder";
+        StateDirectoryMode = "0700";
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHome = true;
+        Restart = "on-failure";
+        RestartSec = "5s";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      group = cfg.group;
+    };
+
+    users.groups.${cfg.group} = { };
+  };
+
+  meta.maintainers = with maintainers; [ nielmin ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a446bad2b517..56b0aefaa2b1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -774,6 +774,7 @@ in
   gonic = runTest ./gonic.nix;
   google-oslogin = runTest ./google-oslogin;
   gophernicus = runTest ./gophernicus.nix;
+  gopodder = runTest ./gopodder.nix;
   gopro-tool = runTest ./gopro-tool.nix;
   goss = runTest ./goss.nix;
   gotenberg = runTest ./gotenberg.nix;
diff --git a/nixos/tests/gopodder.nix b/nixos/tests/gopodder.nix
new file mode 100644
index 000000000000..e4d7a9d1fce3
--- /dev/null
+++ b/nixos/tests/gopodder.nix
@@ -0,0 +1,39 @@
+{ lib, ... }: {
+  name = "gopodder";
+
+  nodes = {
+    vm1 = { pkgs, ... }: {
+      services.gopodder = {
+        enable = true;
+        port = 1234;
+        logLevel = "debug";
+      };
+    };
+    vm2 = { pkgs, ... }: {
+      services.gopodder = {
+        enable = true;
+        port = 8080;
+        database = {
+          type = "postgres";
+          createLocally = true;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("SQLite backend on custom port"):
+        vm1.wait_for_unit("gopodder.service")
+        vm1.wait_for_open_port(1234)
+        vm1.succeed("curl --fail http://localhost:1234/")
+        vm1.succeed("test -d /var/lib/gopodder")
+
+    with subtest("PostgreSQL local database backend"):
+        vm2.wait_for_unit("postgresql.service")
+        vm2.wait_for_unit("gopodder.service")
+        vm2.wait_for_open_port(8080)
+        vm2.succeed("curl --fail http://localhost:8080/")
+  '';
+}
