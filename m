From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/sonarr: add local PostgreSQL provisioning
Date: Fri, 17 Jul 2026 13:26:47 +0000
Message-ID: <542948.patch.21c43d1a93b9@nixpkgs.nixlore.dev>
In-Reply-To: <542948@nixpkgs.nixlore.dev>
References: <542948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542948/commits/21c43d1a93b95440b086a11964ddb2b147ed255a
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the shared Servarr helper to provision Sonarr's peer-authenticated main and log PostgreSQL databases. Extend the NixOS test with database ownership, migration, and restart coverage.

Assisted-by: OpenAI Codex (GPT-5)
---
 .../modules/services/misc/servarr/sonarr.nix  | 146 ++++++++++--------
 nixos/tests/sonarr.nix                        |  35 ++++-
 2 files changed, 109 insertions(+), 72 deletions(-)

diff --git a/nixos/modules/services/misc/servarr/sonarr.nix b/nixos/modules/services/misc/servarr/sonarr.nix
index a54d00097dd8..5002423515f4 100644
--- a/nixos/modules/services/misc/servarr/sonarr.nix
+++ b/nixos/modules/services/misc/servarr/sonarr.nix
@@ -35,6 +35,8 @@ in
 
       environmentFiles = servarr.mkServarrEnvironmentFiles "sonarr";
 
+      database.createLocally = servarr.mkServarrPostgresqlOption "Sonarr";
+
       settings = servarr.mkServarrSettingsOptions "sonarr" 8989;
 
       user = lib.mkOption {
@@ -69,78 +71,86 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    systemd.services.sonarr = {
-      description = "Sonarr";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "SONARR" cfg.settings;
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = utils.escapeSystemdExecArgs [
-          (lib.getExe cfg.package)
-          "-nobrowser"
-          "-data=${cfg.dataDir}"
-        ];
-        Restart = "on-failure";
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      systemd.services.sonarr = {
+        description = "Sonarr";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = servarr.mkServarrSettingsEnvVars "SONARR" cfg.settings;
+        serviceConfig = {
+          Type = "simple";
+          User = cfg.user;
+          Group = cfg.group;
+          EnvironmentFile = cfg.environmentFiles;
+          ExecStart = utils.escapeSystemdExecArgs [
+            (lib.getExe cfg.package)
+            "-nobrowser"
+            "-data=${cfg.dataDir}"
+          ];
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
-      }
-      // lib.optionalAttrs (cfg.dataDir == "/var/lib/sonarr/.config/NzbDrone") {
-        StateDirectory = "sonarr";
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
+        }
+        // lib.optionalAttrs (cfg.dataDir == "/var/lib/sonarr/.config/NzbDrone") {
+          StateDirectory = "sonarr";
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
 
-    users.users = lib.mkIf (cfg.user == "sonarr") {
-      sonarr = {
-        group = cfg.group;
-        home = cfg.dataDir;
-        uid = config.ids.uids.sonarr;
+      users.users = lib.mkIf (cfg.user == "sonarr") {
+        sonarr = {
+          group = cfg.group;
+          home = cfg.dataDir;
+          uid = config.ids.uids.sonarr;
+        };
       };
-    };
 
-    users.groups = lib.mkIf (cfg.group == "sonarr") {
-      sonarr.gid = config.ids.gids.sonarr;
-    };
-  };
+      users.groups = lib.mkIf (cfg.group == "sonarr") {
+        sonarr.gid = config.ids.gids.sonarr;
+      };
+    })
+    (servarr.mkServarrPostgresqlConfig {
+      inherit cfg;
+      name = "sonarr";
+      postgresqlPort = config.services.postgresql.settings.port;
+      user = cfg.user;
+    })
+  ];
 }
diff --git a/nixos/tests/sonarr.nix b/nixos/tests/sonarr.nix
index 2c6237f51c54..1c908c9212d8 100644
--- a/nixos/tests/sonarr.nix
+++ b/nixos/tests/sonarr.nix
@@ -4,15 +4,42 @@
   name = "sonarr";
   meta.maintainers = [ ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.sonarr.enable = true;
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        services.sonarr.enable = true;
+      };
+
+    postgres = {
+      services.sonarr = {
+        enable = true;
+        database.createLocally = true;
+      };
     };
+  };
 
   testScript = ''
     machine.wait_for_unit("sonarr.service")
     machine.wait_for_open_port(8989)
     machine.succeed("curl --fail http://localhost:8989/")
+
+    with subtest("PostgreSQL databases survive a restart"):
+        postgres.wait_for_unit("postgresql.target")
+        postgres.wait_for_unit("sonarr.service")
+        postgres.wait_for_open_port(8989)
+        postgres.succeed(
+            "test \"$(sudo -u postgres psql -tAc \"select datdba::regrole::text from pg_database where datname = 'sonarr-main'\")\" = sonarr",
+            "test \"$(sudo -u postgres psql -tAc \"select datdba::regrole::text from pg_database where datname = 'sonarr-log'\")\" = sonarr",
+            "test \"$(sudo -u postgres psql -tAc \"select count(*) from pg_tables where schemaname = 'public'\" sonarr-main)\" -gt 0",
+            "test \"$(sudo -u postgres psql -tAc \"select count(*) from pg_tables where schemaname = 'public'\" sonarr-log)\" -gt 0",
+            "test ! -e /var/lib/sonarr/.config/NzbDrone/sonarr.db",
+            "test ! -e /var/lib/sonarr/.config/NzbDrone/logs.db",
+            "curl --fail http://localhost:8989/",
+        )
+        postgres.succeed("systemctl restart sonarr.service")
+        postgres.wait_for_unit("sonarr.service")
+        postgres.wait_for_open_port(8989)
+        postgres.succeed("curl --fail http://localhost:8989/")
   '';
 }
