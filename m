From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/radarr: add local PostgreSQL provisioning
Date: Fri, 17 Jul 2026 13:26:46 +0000
Message-ID: <542948.patch.00a4c5673ffc@nixpkgs.nixlore.dev>
In-Reply-To: <542948@nixpkgs.nixlore.dev>
References: <542948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542948/commits/00a4c5673ffc8ca225fd6b1cfcc410e3ff253ef9
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a reusable Servarr helper for peer-authenticated local PostgreSQL databases and use it for Radarr's main and log databases. Extend the NixOS test with PostgreSQL migration and restart coverage.

Assisted-by: OpenAI Codex (GPT-5)
---
 .../modules/services/misc/servarr/radarr.nix  | 140 ++++++++++--------
 .../misc/servarr/settings-options.nix         |  60 ++++++++
 nixos/tests/radarr.nix                        |  35 ++++-
 3 files changed, 166 insertions(+), 69 deletions(-)

diff --git a/nixos/modules/services/misc/servarr/radarr.nix b/nixos/modules/services/misc/servarr/radarr.nix
index a394dacc5e31..30924886889a 100644
--- a/nixos/modules/services/misc/servarr/radarr.nix
+++ b/nixos/modules/services/misc/servarr/radarr.nix
@@ -31,6 +31,8 @@ in
 
       environmentFiles = servarr.mkServarrEnvironmentFiles "radarr";
 
+      database.createLocally = servarr.mkServarrPostgresqlOption "Radarr";
+
       user = lib.mkOption {
         type = lib.types.str;
         default = "radarr";
@@ -45,77 +47,85 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.settings."10-radarr".${cfg.dataDir}.d = {
-      inherit (cfg) user group;
-      mode = "0700";
-    };
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      systemd.tmpfiles.settings."10-radarr".${cfg.dataDir}.d = {
+        inherit (cfg) user group;
+        mode = "0700";
+      };
 
-    systemd.services.radarr = {
-      description = "Radarr";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "RADARR" cfg.settings;
+      systemd.services.radarr = {
+        description = "Radarr";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = servarr.mkServarrSettingsEnvVars "RADARR" cfg.settings;
 
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = "${cfg.package}/bin/Radarr -nobrowser -data='${cfg.dataDir}'";
-        Restart = "on-failure";
+        serviceConfig = {
+          Type = "simple";
+          User = cfg.user;
+          Group = cfg.group;
+          EnvironmentFile = cfg.environmentFiles;
+          ExecStart = "${cfg.package}/bin/Radarr -nobrowser -data='${cfg.dataDir}'";
+          Restart = "on-failure";
 
-        # Hardening
-        CapabilityBoundingSet = "";
-        NoNewPrivileges = true;
-        ProtectHome = true;
-        ProtectClock = true;
-        ProtectKernelLogs = true;
-        PrivateTmp = true;
-        PrivateDevices = true;
-        PrivateUsers = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-        RestrictSUIDSGID = true;
-        RemoveIPC = true;
-        UMask = "0022";
-        ProtectHostname = true;
-        ProtectProc = "invisible";
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        LockPersonality = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-          "~@debug"
-          "~@mount"
-          "@chown"
-        ];
+          # Hardening
+          CapabilityBoundingSet = "";
+          NoNewPrivileges = true;
+          ProtectHome = true;
+          ProtectClock = true;
+          ProtectKernelLogs = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectControlGroups = true;
+          RestrictSUIDSGID = true;
+          RemoveIPC = true;
+          UMask = "0022";
+          ProtectHostname = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          LockPersonality = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@debug"
+            "~@mount"
+            "@chown"
+          ];
+        };
+        unitConfig.RequiresMountsFor = [ cfg.dataDir ];
       };
-      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
-    };
 
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.settings.server.port ];
-    };
+      networking.firewall = lib.mkIf cfg.openFirewall {
+        allowedTCPPorts = [ cfg.settings.server.port ];
+      };
 
-    users.users = lib.mkIf (cfg.user == "radarr") {
-      radarr = {
-        group = cfg.group;
-        home = cfg.dataDir;
-        uid = config.ids.uids.radarr;
+      users.users = lib.mkIf (cfg.user == "radarr") {
+        radarr = {
+          group = cfg.group;
+          home = cfg.dataDir;
+          uid = config.ids.uids.radarr;
+        };
       };
-    };
 
-    users.groups = lib.mkIf (cfg.group == "radarr") {
-      radarr.gid = config.ids.gids.radarr;
-    };
-  };
+      users.groups = lib.mkIf (cfg.group == "radarr") {
+        radarr.gid = config.ids.gids.radarr;
+      };
+    })
+    (servarr.mkServarrPostgresqlConfig {
+      inherit cfg;
+      name = "radarr";
+      postgresqlPort = config.services.postgresql.settings.port;
+      user = cfg.user;
+    })
+  ];
 }
diff --git a/nixos/modules/services/misc/servarr/settings-options.nix b/nixos/modules/services/misc/servarr/settings-options.nix
index 0dc39b9d4c06..eb3c2c2e2316 100644
--- a/nixos/modules/services/misc/servarr/settings-options.nix
+++ b/nixos/modules/services/misc/servarr/settings-options.nix
@@ -72,6 +72,66 @@
       '';
     };
 
+  mkServarrPostgresqlOption =
+    name:
+    lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to automatically create local PostgreSQL databases for ${name}.
+        The service connects through the local Unix socket using peer
+        authentication.
+      '';
+    };
+
+  mkServarrPostgresqlConfig =
+    {
+      cfg,
+      name,
+      postgresqlPort,
+      user,
+    }:
+    let
+      mainDb = "${name}-main";
+      logDb = "${name}-log";
+      localPostgresql = cfg.enable && cfg.database.createLocally;
+    in
+    lib.mkIf localPostgresql {
+      assertions = [
+        {
+          assertion = builtins.match "[a-zA-Z_][a-zA-Z0-9_-]*" user != null;
+          message = "services.${name}.user must be a valid PostgreSQL role name when database.createLocally is true.";
+        }
+      ];
+
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [
+          mainDb
+          logDb
+        ];
+        ensureUsers = [ { name = user; } ];
+      };
+
+      services.${name}.settings.postgres = {
+        host = "/run/postgresql";
+        port = postgresqlPort;
+        inherit user mainDb logDb;
+      };
+
+      systemd.services = {
+        postgresql-setup.postStart = lib.mkAfter ''
+          psql -tAc 'ALTER DATABASE "${mainDb}" OWNER TO "${user}";'
+          psql -tAc 'ALTER DATABASE "${logDb}" OWNER TO "${user}";'
+        '';
+
+        ${name} = {
+          after = [ "postgresql.target" ];
+          requires = [ "postgresql.target" ];
+        };
+      };
+    };
+
   mkServarrSettingsEnvVars =
     name: settings:
     lib.pipe settings [
diff --git a/nixos/tests/radarr.nix b/nixos/tests/radarr.nix
index 49737485826e..2033272711f4 100644
--- a/nixos/tests/radarr.nix
+++ b/nixos/tests/radarr.nix
@@ -4,15 +4,42 @@
   name = "radarr";
   meta.maintainers = [ ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.radarr.enable = true;
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        services.radarr.enable = true;
+      };
+
+    postgres = {
+      services.radarr = {
+        enable = true;
+        database.createLocally = true;
+      };
     };
+  };
 
   testScript = ''
     machine.wait_for_unit("radarr.service")
     machine.wait_for_open_port(7878)
     machine.succeed("curl --fail http://localhost:7878/")
+
+    with subtest("PostgreSQL databases survive a restart"):
+        postgres.wait_for_unit("postgresql.target")
+        postgres.wait_for_unit("radarr.service")
+        postgres.wait_for_open_port(7878)
+        postgres.succeed(
+            "test \"$(sudo -u postgres psql -tAc \"select datdba::regrole::text from pg_database where datname = 'radarr-main'\")\" = radarr",
+            "test \"$(sudo -u postgres psql -tAc \"select datdba::regrole::text from pg_database where datname = 'radarr-log'\")\" = radarr",
+            "test \"$(sudo -u postgres psql -tAc \"select count(*) from pg_tables where schemaname = 'public'\" radarr-main)\" -gt 0",
+            "test \"$(sudo -u postgres psql -tAc \"select count(*) from pg_tables where schemaname = 'public'\" radarr-log)\" -gt 0",
+            "test ! -e /var/lib/radarr/.config/Radarr/radarr.db",
+            "test ! -e /var/lib/radarr/.config/Radarr/logs.db",
+            "curl --fail http://localhost:7878/",
+        )
+        postgres.succeed("systemctl restart radarr.service")
+        postgres.wait_for_unit("radarr.service")
+        postgres.wait_for_open_port(7878)
+        postgres.succeed("curl --fail http://localhost:7878/")
   '';
 }
