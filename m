From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/prowlarr: add local PostgreSQL provisioning
Date: Fri, 17 Jul 2026 13:28:58 +0000
Message-ID: <542950.patch.2a7064dba611@nixpkgs.nixlore.dev>
In-Reply-To: <542950@nixpkgs.nixlore.dev>
References: <542950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542950/commits/2a7064dba611a9e711af255c9e767a7b640dfac4
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the shared Servarr helper to provision Prowlarr's peer-authenticated main and log PostgreSQL databases. Extend the existing data-directory test with database ownership, migration, and restart coverage.

Assisted-by: OpenAI Codex (GPT-5)
---
 .../services/misc/servarr/prowlarr.nix        | 74 +++++++++++--------
 nixos/tests/prowlarr.nix                      | 41 ++++++++--
 2 files changed, 76 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
index 2ab36b5a881e..09c73d9c482a 100644
--- a/nixos/modules/services/misc/servarr/prowlarr.nix
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -36,46 +36,56 @@ in
       settings = servarr.mkServarrSettingsOptions "prowlarr" 9696;
 
       environmentFiles = servarr.mkServarrEnvironmentFiles "prowlarr";
+
+      database.createLocally = servarr.mkServarrPostgresqlOption "Prowlarr";
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    systemd = {
-      services.prowlarr = {
-        description = "Prowlarr";
-        after = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-        environment = servarr.mkServarrSettingsEnvVars "PROWLARR" cfg.settings // {
-          HOME = "/var/empty";
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      systemd = {
+        services.prowlarr = {
+          description = "Prowlarr";
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+          environment = servarr.mkServarrSettingsEnvVars "PROWLARR" cfg.settings // {
+            HOME = "/var/empty";
+          };
+
+          serviceConfig = {
+            Type = "simple";
+            DynamicUser = true;
+            StateDirectory = "prowlarr";
+            EnvironmentFile = cfg.environmentFiles;
+            ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
+            Restart = "on-failure";
+          };
+          unitConfig.RequiresMountsFor = [ cfg.dataDir ];
         };
 
-        serviceConfig = {
-          Type = "simple";
-          DynamicUser = true;
-          StateDirectory = "prowlarr";
-          EnvironmentFile = cfg.environmentFiles;
-          ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
-          Restart = "on-failure";
+        tmpfiles.settings."10-prowlarr".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
+          user = "root";
+          group = "root";
+          mode = "0700";
         };
-        unitConfig.RequiresMountsFor = [ cfg.dataDir ];
-      };
 
-      tmpfiles.settings."10-prowlarr".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
-        user = "root";
-        group = "root";
-        mode = "0700";
+        mounts = lib.optional isCustomDataDir {
+          what = cfg.dataDir;
+          where = "/var/lib/private/prowlarr";
+          options = "bind";
+          wantedBy = [ "local-fs.target" ];
+        };
       };
 
-      mounts = lib.optional isCustomDataDir {
-        what = cfg.dataDir;
-        where = "/var/lib/private/prowlarr";
-        options = "bind";
-        wantedBy = [ "local-fs.target" ];
+      networking.firewall = lib.mkIf cfg.openFirewall {
+        allowedTCPPorts = [ cfg.settings.server.port ];
       };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.settings.server.port ];
-    };
-  };
+    })
+    (servarr.mkServarrPostgresqlConfig {
+      inherit cfg;
+      name = "prowlarr";
+      postgresqlPort = config.services.postgresql.settings.port;
+      user = "prowlarr";
+    })
+  ];
 }
diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 555706873dd4..4c2e74e60050 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -4,15 +4,24 @@
   name = "prowlarr";
   meta.maintainers = [ ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.prowlarr.enable = true;
-      specialisation.customDataDir = {
-        inheritParentConfig = true;
-        configuration.services.prowlarr.dataDir = "/srv/prowlarr";
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        services.prowlarr.enable = true;
+        specialisation.customDataDir = {
+          inheritParentConfig = true;
+          configuration.services.prowlarr.dataDir = "/srv/prowlarr";
+        };
+      };
+
+    postgres = {
+      services.prowlarr = {
+        enable = true;
+        database.createLocally = true;
       };
     };
+  };
 
   testScript = ''
     def verify_prowlarr_works():
@@ -36,5 +45,23 @@
       # Check that we're using a bind mount when using a non-default dataDir
       machine.succeed("findmnt /var/lib/private/prowlarr | grep /srv/prowlarr")
       verify_prowlarr_works()
+
+    with subtest("PostgreSQL databases survive a restart"):
+      postgres.wait_for_unit("postgresql.target")
+      postgres.wait_for_unit("prowlarr.service")
+      postgres.wait_for_open_port(9696)
+      postgres.succeed(
+          "test \"$(sudo -u postgres psql -tAc \"select datdba::regrole::text from pg_database where datname = 'prowlarr-main'\")\" = prowlarr",
+          "test \"$(sudo -u postgres psql -tAc \"select datdba::regrole::text from pg_database where datname = 'prowlarr-log'\")\" = prowlarr",
+          "test \"$(sudo -u postgres psql -tAc \"select count(*) from pg_tables where schemaname = 'public'\" prowlarr-main)\" -gt 0",
+          "test \"$(sudo -u postgres psql -tAc \"select count(*) from pg_tables where schemaname = 'public'\" prowlarr-log)\" -gt 0",
+          "test ! -e /var/lib/private/prowlarr/prowlarr.db",
+          "test ! -e /var/lib/private/prowlarr/logs.db",
+          "curl --fail http://localhost:9696/",
+      )
+      postgres.succeed("systemctl restart prowlarr.service")
+      postgres.wait_for_unit("prowlarr.service")
+      postgres.wait_for_open_port(9696)
+      postgres.succeed("curl --fail http://localhost:9696/")
   '';
 }
