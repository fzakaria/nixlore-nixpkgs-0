From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/miniflux: add options for all secret files
Date: Thu, 31 Jul 2025 23:54:02 +0000
Message-ID: <429983.patch.0a2fd56bfabd@nixpkgs.nixlore.dev>
In-Reply-To: <429983@nixpkgs.nixlore.dev>
References: <429983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429983/commits/0a2fd56bfabd9dec63cbcee2c9eebbd8d33e1352
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added these new options:

- `services.miniflux.adminUsernameFile`
- `services.miniflux.adminPasswordFile`
- `services.miniflux.oauth2ClientSecret`
- `services.miniflux.pgpassFile`

I deprecated `services.miniflux.adminCredentialsFile` in favor of the
above options.

The new options all use systemd's `LoadCredential` functionality, so
people don't have to futz around with permissions. I learned the hard
way it's particularly annoying to create a `PGPASSFILE` that works: now
that's all abstracted away for people.
---
 nixos/modules/services/web-apps/miniflux.nix | 91 +++++++++++++++++---
 nixos/tests/miniflux.nix                     | 57 ++++++------
 2 files changed, 112 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 8b89c03b24bc..6ea907106344 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -19,14 +19,26 @@ let
 
   defaultAddress = "localhost:8080";
 
+  secretPathType = lib.types.pathWith {
+    inStore = false;
+    absolute = true;
+  };
   pgbin = "${config.services.postgresql.package}/bin";
   preStart = pkgs.writeScript "miniflux-pre-start" ''
     #!${pkgs.runtimeShell}
     ${pgbin}/psql "miniflux" -c "CREATE EXTENSION IF NOT EXISTS hstore"
   '';
+  runtimeDirectory = "miniflux";
 in
 
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "miniflux" "adminCredentialsFile" ] ''
+      Use `services.miniflux.adminUsernameFile` and `services.miniflux.adminPasswordFile` instead.
+      Note that these new options are *not* EnvironmentFiles for systemd.
+    '')
+  ];
+
   options = {
     services.miniflux = {
       enable = mkEnableOption "miniflux";
@@ -66,15 +78,48 @@ in
         '';
       };
 
-      adminCredentialsFile = mkOption {
-        type = types.nullOr types.path;
+      adminUsernameFile = mkOption {
+        type = types.nullOr secretPathType;
+        default = null;
+        example = "/run/secrets/miniflux/admin-username";
+        description = ''
+          File containing the ADMIN_USERNAME.
+        '';
+      };
+
+      adminPasswordFile = mkOption {
+        type = types.nullOr secretPathType;
+        default = null;
+        example = "/run/secrets/miniflux/admin-password";
+        description = ''
+          File containing the ADMIN_PASSWORD (length >= 6).
+        '';
+      };
+
+      oauth2ClientSecretFile = mkOption {
+        type = types.nullOr secretPathType;
+        default = null;
+        example = "/run/secrets/miniflux/oauth2-client-secret";
+        description = ''
+          File containing the OAUTH2_CLIENT_SECRET.
+        '';
+      };
+
+      pgpassFile = mkOption {
+        type = types.nullOr secretPathType;
         default = null;
+        example = "/run/secrets/miniflux/pgpass";
         description = ''
-          File containing the ADMIN_USERNAME and
-          ADMIN_PASSWORD (length >= 6) in the format of
-          an EnvironmentFile=, as described by {manpage}`systemd.exec(5)`.
+          The password to authenticate to PostgreSQL with.
+          Not needed for peer or trust based authentication.
+
+          The file must be a valid `.pgpass` file as described in:
+          <https://www.postgresql.org/docs/current/libpq-pgpass.html>
+
+          In most cases, the following will be enough:
+          ```
+          *:*:*:*:<password>
         '';
-        example = "/etc/nixos/miniflux-admin-credentials";
       };
     };
   };
@@ -82,8 +127,8 @@ in
   config = mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.config.CREATE_ADMIN == 0 || cfg.adminCredentialsFile != null;
-        message = "services.miniflux.adminCredentialsFile must be set if services.miniflux.config.CREATE_ADMIN is 1";
+        assertion = (cfg.config.CREATE_ADMIN == 1) -> (cfg.adminPasswordFile != null);
+        message = "services.miniflux.adminPasswordFile must be set if services.miniflux.config.CREATE_ADMIN is 1";
       }
     ];
     services.miniflux.config = {
@@ -133,16 +178,22 @@ in
 
       serviceConfig = {
         Type = "notify";
-        ExecStart = lib.getExe cfg.package;
         User = "miniflux";
         DynamicUser = true;
-        RuntimeDirectory = "miniflux";
+        RuntimeDirectory = runtimeDirectory;
         RuntimeDirectoryMode = "0750";
-        EnvironmentFile = lib.mkIf (cfg.adminCredentialsFile != null) cfg.adminCredentialsFile;
         WatchdogSec = 60;
         WatchdogSignal = "SIGKILL";
         Restart = "always";
         RestartSec = 5;
+        Environment = lib.optional (cfg.pgpassFile != null) "PGPASSFILE=%t/${runtimeDirectory}/pgpass";
+        LoadCredential =
+          (lib.optional (cfg.adminUsernameFile != null) "adminUsername:${cfg.adminUsernameFile}")
+          ++ (lib.optional (cfg.adminPasswordFile != null) "adminPassword:${cfg.adminPasswordFile}")
+          ++ (lib.optional (
+            cfg.oauth2ClientSecretFile != null
+          ) "oauth2ClientSecret:${cfg.oauth2ClientSecretFile}")
+          ++ (lib.optional (cfg.pgpassFile != null) "pgpass:${cfg.pgpassFile}");
 
         # Hardening
         CapabilityBoundingSet = [ "" ];
@@ -176,6 +227,24 @@ in
         UMask = "0077";
       };
 
+      script = lib.concatStringsSep "\n" (
+        (lib.optional (
+          cfg.adminUsernameFile != null
+        ) ''export ADMIN_USERNAME=$(< "$CREDENTIALS_DIRECTORY/adminUsername")'')
+        ++ (lib.optional (
+          cfg.adminPasswordFile != null
+        ) ''export ADMIN_PASSWORD=$(< "$CREDENTIALS_DIRECTORY/adminPassword")'')
+        ++ (lib.optional (
+          cfg.oauth2ClientSecretFile != null
+        ) ''export OAUTH2_CLIENT_SECRET=$(< "$CREDENTIALS_DIRECTORY/oauth2ClientSecret")'')
+        ++ (lib.optional (cfg.pgpassFile != null)
+          # Copy the pgpass file to different location, to have it report mode 0400.
+          # See: https://github.com/systemd/systemd/issues/29435
+          ''cp -f "$CREDENTIALS_DIRECTORY/pgpass" "$PGPASSFILE"''
+        )
+        ++ [ "exec ${lib.getExe cfg.package}" ]
+      );
+
       environment = lib.mapAttrs (_: toString) cfg.config;
     };
     environment.systemPackages = [ cfg.package ];
diff --git a/nixos/tests/miniflux.nix b/nixos/tests/miniflux.nix
index 87415eeff7c7..53cbc2bccea9 100644
--- a/nixos/tests/miniflux.nix
+++ b/nixos/tests/miniflux.nix
@@ -1,25 +1,28 @@
-{ pkgs, lib, ... }:
+{ ... }:
 
 let
   port = 3142;
-  username = "alice";
-  password = "correcthorsebatterystaple";
   defaultPort = 8080;
+
+  customUsername = "alice";
+  customUsernameFile = "/run/secrets/miniflux/custom-username";
+  customPassword = "correcthorsebatterystaple";
+  customPasswordFile = "/run/secrets/miniflux/custom-password";
   defaultUsername = "admin";
+  defaultUsernameFile = "/run/secrets/miniflux/default-username";
   defaultPassword = "password";
-  adminCredentialsFile = pkgs.writeText "admin-credentials" ''
-    ADMIN_USERNAME=${defaultUsername}
-    ADMIN_PASSWORD=${defaultPassword}
-  '';
-  customAdminCredentialsFile = pkgs.writeText "admin-credentials" ''
-    ADMIN_USERNAME=${username}
-    ADMIN_PASSWORD=${password}
-  '';
+  defaultPasswordFile = "/run/secrets/miniflux/default-password";
   postgresPassword = "correcthorsebatterystaple";
-  postgresPasswordFile = pkgs.writeText "pgpass" ''
-    *:*:*:*:${postgresPassword}
-  '';
-
+  pgpassFile = "/run/secrets/psql/pgpass";
+  secretsModule = {
+    systemd.tmpfiles.settings.secrets = {
+      ${defaultUsernameFile}.f.argument = defaultUsername;
+      ${defaultPasswordFile}.f.argument = defaultPassword;
+      ${customUsernameFile}.f.argument = customUsername;
+      ${customPasswordFile}.f.argument = customPassword;
+      ${pgpassFile}.f.argument = "*:*:*:*:${postgresPassword}";
+    };
+  };
 in
 {
   name = "miniflux";
@@ -29,20 +32,24 @@ in
     default =
       { ... }:
       {
+        imports = [ secretsModule ];
         security.apparmor.enable = true;
         services.miniflux = {
           enable = true;
-          inherit adminCredentialsFile;
+          adminUsernameFile = defaultUsernameFile;
+          adminPasswordFile = defaultPasswordFile;
         };
       };
 
     withoutSudo =
       { ... }:
       {
+        imports = [ secretsModule ];
         security.apparmor.enable = true;
         services.miniflux = {
           enable = true;
-          inherit adminCredentialsFile;
+          adminUsernameFile = defaultUsernameFile;
+          adminPasswordFile = defaultPasswordFile;
         };
         security.sudo.enable = false;
       };
@@ -50,6 +57,7 @@ in
     customized =
       { ... }:
       {
+        imports = [ secretsModule ];
         security.apparmor.enable = true;
         services.miniflux = {
           enable = true;
@@ -57,7 +65,8 @@ in
             CLEANUP_FREQUENCY = "48";
             LISTEN_ADDR = "localhost:${toString port}";
           };
-          adminCredentialsFile = customAdminCredentialsFile;
+          adminUsernameFile = customUsernameFile;
+          adminPasswordFile = customPasswordFile;
         };
       };
 
@@ -88,20 +97,18 @@ in
     externalDb =
       { ... }:
       {
+        imports = [ secretsModule ];
         security.apparmor.enable = true;
         services.miniflux = {
           enable = true;
           createDatabaseLocally = false;
-          inherit adminCredentialsFile;
+          adminUsernameFile = defaultUsernameFile;
+          adminPasswordFile = defaultPasswordFile;
+          pgpassFile = pgpassFile;
           config = {
             DATABASE_URL = "user=miniflux host=postgresTcp dbname=miniflux sslmode=disable";
-            PGPASSFILE = "/run/miniflux/pgpass";
           };
         };
-        systemd.services.miniflux.preStart = ''
-          cp ${postgresPasswordFile} /run/miniflux/pgpass
-          chmod 600 /run/miniflux/pgpass
-        '';
       };
   };
   testScript = ''
@@ -121,7 +128,7 @@ in
 
     runTest(default, ${toString defaultPort}, "${defaultUsername}:${defaultPassword}")
     runTest(withoutSudo, ${toString defaultPort}, "${defaultUsername}:${defaultPassword}")
-    runTest(customized, ${toString port}, "${username}:${password}")
+    runTest(customized, ${toString port}, "${customUsername}:${customPassword}")
 
     postgresTcp.wait_for_unit("postgresql.target")
     externalDb.start()
