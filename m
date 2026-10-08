From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: Remove admin user creation during installation
Date: Thu, 08 Oct 2026 15:55:11 +0000
Message-ID: <571775.patch.ab1d29b65f8f@nixpkgs.nixlore.dev>
In-Reply-To: <571775@nixpkgs.nixlore.dev>
References: <571775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571775/commits/ab1d29b65f8f1023c89adced5f7786b188a6d8e3
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The adminuser and adminpassFile options are only used upon installation, so changing them later will have no effect, because users are part of the state and not the configuration.

Since Nextcloud 32 it is possible to skip the initial admin user creation and this module already supported it, so we always do that from now on instead of only when explicitly requested.

To create an admin user after the installation, use `nextcloud-occ user:add <username>` and `nextcloud-occ group:adduser admin <username>`.
---
 nixos/modules/services/web-apps/nextcloud.nix | 68 +++----------------
 nixos/tests/nextcloud/default.nix             | 32 ++++-----
 .../with-declarative-redis-and-secrets.nix    |  2 +-
 nixos/tests/nextcloud/without-admin-user.nix  | 48 -------------
 4 files changed, 25 insertions(+), 125 deletions(-)
 delete mode 100644 nixos/tests/nextcloud/without-admin-user.nix

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 4d37641eccbe..81384a9b1b13 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -107,8 +107,7 @@ let
     ]
   );
 
-  # NOTE: The credentials required by all services at runtime, not including things like the
-  #       admin password which is only needed by the setup service.
+  # NOTE: The credentials required by all services at runtime.
   runtimeSystemdCredentials =
     [ ]
     ++ (lib.optional (cfg.config.dbpassFile != null) "dbpass:${cfg.config.dbpassFile}")
@@ -370,6 +369,12 @@ in
       [ "services" "nextcloud" "config" "objectstore" "s3" "autocreate" ]
       [ "services" "nextcloud" "config" "objectstore" "s3" "verify_bucket_exists" ]
     )
+    (lib.mkRemovedOptionModule [ "services" "nextcloud" "config" "adminuser" ] ''
+      To create an admin user after the installation, use nextcloud-occ user:add <username> and nextcloud-occ group:adduser admin <username>.
+    '')
+    (lib.mkRemovedOptionModule [ "services" "nextcloud" "config" "adminpassFile" ] ''
+      To create an admin user after the installation, use nextcloud-occ user:add <username> and nextcloud-occ group:adduser admin <username>.
+    '')
   ];
 
   options.services.nextcloud = {
@@ -670,22 +675,6 @@ in
           with installations that were originally provisioned with Nextcloud <20.
         '';
       };
-      adminuser = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = "root";
-        description = ''
-          Username for the admin account. The username is only set during the
-          initial setup of Nextcloud! Since the username also acts as unique
-          ID internally, it cannot be changed later!
-        '';
-      };
-      adminpassFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        description = ''
-          The full path to a file that contains the admin's password. The password is
-          set only in the initial setup of Nextcloud by the systemd service `nextcloud-setup.service`.
-        '';
-      };
       objectstore = {
         s3 = {
           enable = lib.mkEnableOption ''
@@ -1293,26 +1282,6 @@ in
               https://docs.nextcloud.com/server/latest/admin_manual/configuration_database/db_conversion.html
             '';
           }
-          {
-            assertion =
-              lib.versionAtLeast cfg.package.version "32.0.0"
-              || (cfg.config.adminuser != null && cfg.config.adminpassFile != null);
-            message = ''
-              Disabling initial admin user creation is only available on Nextcloud >= 32.0.0.
-            '';
-          }
-          {
-            assertion = cfg.config.adminuser == null -> cfg.config.adminpassFile == null;
-            message = ''
-              If `services.nextcloud.config.adminuser` is null, `services.nextcloud.config.adminpassFile` must be null as well in order to disable initial admin user creation.
-            '';
-          }
-          {
-            assertion = cfg.config.adminpassFile == null -> cfg.config.adminuser == null;
-            message = ''
-              If `services.nextcloud.config.adminpassFile` is null, `services.nextcloud.config.adminuser` must be null as well in order to disable initial admin user creation.
-            '';
-          }
           {
             assertion = !(cfg.settings ? mail_smtppassword);
             message = ''
@@ -1363,14 +1332,6 @@ in
                     arg = "DBPASS";
                     value = if c.dbpassFile != null then ''"$(<"$CREDENTIALS_DIRECTORY/dbpass")"'' else ''""'';
                   };
-                  adminpass =
-                    if c.adminpassFile != null then
-                      {
-                        arg = "ADMINPASS";
-                        value = ''"$(<"$CREDENTIALS_DIRECTORY/adminpass")"'';
-                      }
-                    else
-                      null;
                   installFlags = lib.concatStringsSep " \\\n    " (
                     lib.mapAttrsToList (k: v: "${k} ${toString v}") {
                       "--database" = ''"${c.dbtype}"'';
@@ -1381,16 +1342,13 @@ in
                       ${if c.dbhost != null then "--database-host" else null} = ''"${c.dbhost}"'';
                       ${if c.dbuser != null then "--database-user" else null} = ''"${c.dbuser}"'';
                       "--database-pass" = "\"\$${dbpass.arg}\"";
-                      ${if c.adminuser != null then "--admin-user" else null} = ''"${c.adminuser}"'';
-                      ${if adminpass != null then "--admin-pass" else null} = "\"\$${adminpass.arg}\"";
-                      ${if c.adminuser == null && adminpass == null then "--disable-admin-user" else null} = "";
+                      "--disable-admin-user" = "";
                       "--data-dir" = ''"${datadir}/data"'';
                     }
                   );
                 in
                 ''
                   ${mkExport dbpass}
-                  ${lib.optionalString (adminpass != null) (mkExport adminpass)}
                   ${lib.getExe occ} maintenance:install \
                       ${installFlags}
                 '';
@@ -1419,12 +1377,6 @@ in
                     exit 1
                   fi
                 ''}
-                ${lib.optionalString (c.adminpassFile != null) ''
-                  if [ -z "$(<"$CREDENTIALS_DIRECTORY/adminpass")" ]; then
-                    echo "adminpassFile ${c.adminpassFile} is empty!"
-                    exit 1
-                  fi
-                ''}
 
                 # Check if systemd-tmpfiles setup worked correctly
                 if [[ ! -O "${datadir}/config" ]]; then
@@ -1466,9 +1418,7 @@ in
               '';
               serviceConfig.Type = "oneshot";
               serviceConfig.User = "nextcloud";
-              serviceConfig.LoadCredential =
-                lib.optional (cfg.config.adminpassFile != null) "adminpass:${cfg.config.adminpassFile}"
-                ++ runtimeSystemdCredentials;
+              serviceConfig.LoadCredential = runtimeSystemdCredentials;
               # On Nextcloud ≥ 26, it is not necessary to patch the database files to prevent
               # an automatic creation of the database user.
               environment.NC_setup_create_db_user = "false";
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 9f8e29859fe3..293b8e221dab 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -35,7 +35,8 @@ let
       ];
 
       adminuser = pkgs.lib.mkDefault "root";
-      adminpass = pkgs.lib.mkDefault "hunter2";
+      # This needs to be a "secure" password, since the password_policy app is enabled after installation and will forbid "simple" passwords.
+      adminpass = pkgs.lib.mkDefault "+CVpTwaOEktxsFc6";
 
       test-helpers.rclone = "${pkgs.writeShellScript "rclone" ''
         set -euo pipefail
@@ -66,9 +67,6 @@ let
               hostName = "nextcloud";
               https = false;
               database.createLocally = lib.mkDefault true;
-              config = {
-                adminpassFile = "${pkgs.writeText "adminpass" config.adminpass}"; # Don't try this at home!
-              };
             };
           };
       };
@@ -83,6 +81,9 @@ let
           start_all()
           nextcloud.wait_for_unit("multi-user.target")
 
+          nextcloud.succeed("NC_PASS=${config.adminpass} nextcloud-occ user:add ${config.adminuser} --password-from-env")
+          nextcloud.succeed("nextcloud-occ group:adduser admin ${config.adminuser}")
+
           ${test-helpers.init}
 
           with subtest("Ensure nextcloud-occ is working"):
@@ -133,19 +134,16 @@ let
           }
         );
     in
-    map callNextcloudTest (
-      [
-        ./basic.nix
-        ./home-bindmount.nix
-        ./home-mount.nix
-        ./with-declarative-redis-and-secrets.nix
-        ./with-mysql-and-memcached.nix
-        ./with-postgresql-and-redis.nix
-        ./with-objectstore.nix
-        ./with-mail.nix
-      ]
-      ++ (pkgs.lib.optional (version >= 32) ./without-admin-user.nix)
-    );
+    map callNextcloudTest [
+      ./basic.nix
+      ./home-bindmount.nix
+      ./home-mount.nix
+      ./with-declarative-redis-and-secrets.nix
+      ./with-mysql-and-memcached.nix
+      ./with-postgresql-and-redis.nix
+      ./with-objectstore.nix
+      ./with-mail.nix
+    ];
 in
 listToAttrs (
   concatMap genTests [
diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
index 336cdbc3db84..40e82a269623 100644
--- a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
+++ b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
@@ -41,7 +41,7 @@ runTest (
               dbtype = "pgsql";
               dbname = "nextcloud";
               dbuser = adminuser;
-              dbpassFile = config.services.nextcloud.config.adminpassFile;
+              dbpassFile = "${pkgs.writeText "dbpass" "database-password"}"; # Don't try this at home!
             };
 
             secretFile = "/etc/nextcloud-secrets.json";
diff --git a/nixos/tests/nextcloud/without-admin-user.nix b/nixos/tests/nextcloud/without-admin-user.nix
deleted file mode 100644
index 260d3dfc6fea..000000000000
--- a/nixos/tests/nextcloud/without-admin-user.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  name,
-  pkgs,
-  testBase,
-  system,
-  ...
-}:
-
-with import ../../lib/testing-python.nix { inherit system pkgs; };
-runTest (
-  {
-    config,
-    lib,
-    ...
-  }:
-  rec {
-    inherit name;
-
-    meta.maintainers = lib.teams.nextcloud.members;
-
-    imports = [ testBase ];
-
-    nodes = {
-      nextcloud =
-        { config, pkgs, ... }:
-        {
-          services.nextcloud = {
-            config = {
-              dbtype = "sqlite";
-              adminuser = null;
-              adminpassFile = lib.mkForce null;
-            };
-          };
-        };
-    };
-
-    adminuser = "root";
-    # This needs to be a "secure" password, since the password_policy app is enabled after installation and will forbid "simple" passwords.
-    adminpass = "+CVpTwaOEktxsFc6";
-
-    # Manually create the adminuser to make the default set of tests pass.
-    # If adminuser was already created during the installation this command would not succeed.
-    # This user name must always match the default value in services.nextcloud.config.adminuser!
-    test-helpers.init = ''
-      nextcloud.succeed("OC_PASS=${adminpass} nextcloud-occ user:add ${adminuser} --password-from-env")
-    '';
-  }
-)
