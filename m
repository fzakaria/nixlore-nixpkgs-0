From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/55] nixos/postgresql: add `upgrade.*` options
Date: Tue, 22 Jul 2025 00:26:20 +0000
Message-ID: <427277.patch.28c9872e60f6@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/28c9872e60f65814613a8443849001fc3b3f9f0a
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 191 +++++++++++++++++-
 1 file changed, 183 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 99f36d85a943..93d63ed683db 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -80,6 +80,43 @@ let
 
   extensionNames = map getName postgresql.installedExtensions;
   extensionInstalled = extension: elem extension extensionNames;
+
+  upgradeScript = let
+    args = {
+      old-bindir = "${cfg.databaseDir}/current/nix-postgresql-bin";
+      old-datadir = "${cfg.databaseDir}/current";
+      new-datadir = cfg.dataDir;
+    };
+  in pkgs.writeShellApplication {
+    name = "upgrade.sh";
+    text = ''
+      if ! [[ -e "${cfg.databaseDir}/current" ]]; then
+        echo "No old data found, assuming fresh deployment"
+        exit 0
+      fi
+
+      if [[ "$(tr --delete '[:space:]' <"${cfg.databaseDir}/current/PG_VERSION")" == "${postgresql.psqlSchema}" ]]; then
+        echo "Previous major version matches the current one. No upgrade necessary"
+        exit 0
+      fi
+
+      while true; do
+        echo "Extending systemd timeout to 2 minutes from now while upgrade is running"
+        ${lib.getExe' pkgs.systemd "systemd-notify"} --status="Running major version upgrade" EXTEND_TIMEOUT_USEC=120000000
+        sleep 60
+      done &
+      timer_pid="$!"
+
+      pushd "${cfg.dataDir}"
+      ${postgresql}/bin/pg_upgrade ${lib.cli.toGNUCommandLineShell { } args} ${lib.escapeShellArgs cfg.upgrade.extraArgs}
+      touch .post_upgrade
+
+      # Restore timeout consumed by upgrade
+      kill $timer_pid
+      ${lib.getExe' pkgs.systemd "systemd-notify"} --status="" EXTEND_TIMEOUT_USEC=120000000
+    '';
+  };
+
 in
 
 {
@@ -229,9 +266,18 @@ in
         description = "Check the syntax of the configuration file at compile time";
       };
 
+      databaseDir = mkOption {
+        type = types.path;
+        description = ''
+          Version-independent location of the database data directories.
+          Unlike `dataDir`, this value must not contain the postgresql version.
+        '';
+        default = "/var/lib/postgresql";
+      };
+
       dataDir = mkOption {
         type = types.path;
-        defaultText = literalExpression ''"/var/lib/postgresql/''${config.services.postgresql.package.psqlSchema}"'';
+        defaultText = literalExpression ''"''${config.services.postgresql.databaseDir}/''${config.services.postgresql.package.psqlSchema}"'';
         example = "/var/lib/postgresql/15";
         description = ''
           The data directory for PostgreSQL. If left as the default value
@@ -606,6 +652,47 @@ in
           this value would lead to breakage while setting up databases.
         '';
       };
+
+      upgrade = mkOption {
+        type = types.submodule {
+          options = {
+            enable = mkEnableOption "Major version automatic upgrades";
+
+            enablePreviousInstallationAutodetection = lib.mkOption {
+              type = types.bool;
+              default = true; # Can be disabled by default in newer stateVersion
+              description = ''
+                Adds an activation script that tries to detect dataDir and binDir from previous installation using systemctl Environment.
+                The activation script has no effect if "''${cfg.databaseDir}/current" symlink already exists.
+
+                If this option is disabled, you must ensure that the "''${cfg.databaseDir}/current" symlink already exists (e.g. by starting the database at least once without upgrading),
+                otherwise setting newer major release of postgresql will start with empty dataDir.
+                Not setting the option is ok for fresh deployments.
+              '';
+            };
+
+            runAnalyze = mkOption {
+              type = types.bool;
+              default = true;
+              description = ''
+                Whether to run `vacuumdb --all --analyze-in-stages` after an successful upgrade as pg_upgrade suggests.
+              '';
+            };
+
+            extraArgs = mkOption {
+              type = types.listOf types.str;
+              description = ''
+                Additional arguments passed to pg_upgrade.
+                See [pg_upgrade docs]<https://www.postgresql.org/docs/current/pgupgrade.html> for available options.
+              '';
+              default = [];
+              example = [ "--link" "--jobs=16" ];
+            };
+          };
+        };
+        default = {};
+        description = "Settings related to automatically upgrading major versions";
+      };
     };
 
   };
@@ -614,7 +701,7 @@ in
 
   config = mkIf cfg.enable {
 
-    assertions = map (
+    assertions = (map (
       { name, ensureDBOwnership, ... }:
       {
         assertion = ensureDBOwnership -> elem name cfg.ensureDatabases;
@@ -626,7 +713,28 @@ in
           Offender: ${name} has not been found among databases.
         '';
       }
-    ) cfg.ensureUsers;
+    ) cfg.ensureUsers) ++ [
+      {
+        # Note: We don't really need to be versioned _under databaseDir_ can probably we could make this less strict.
+        # However, the requirement for versioned dataDir is necessary.
+        assertion = cfg.upgrade.enable -> cfg.dataDir == "${cfg.databaseDir}/${cfg.package.psqlSchema}";
+        message = ''
+          Automatic postgresql upgrades require dataDir to be versioned under databaseDir.
+
+          Example:
+          ```
+          databaseDir = "/var/lib/postgresql"
+          dataDir     = "/var/lib/postgresql/15"
+          ```
+
+          Current:
+          ```
+          databaseDir = "${cfg.databaseDir}"
+          dataDir     = "${cfg.dataDir}"
+          ```
+        '';
+      }
+    ];
 
     services.postgresql.settings = {
       hba_file = "${pkgs.writeText "pg_hba.conf" cfg.authentication}";
@@ -670,7 +778,7 @@ in
       # systems!
       mkDefault (if cfg.enableJIT then base.withJIT else base);
 
-    services.postgresql.dataDir = mkDefault "/var/lib/postgresql/${cfg.package.psqlSchema}";
+    services.postgresql.dataDir = mkDefault "${cfg.databaseDir}/${cfg.package.psqlSchema}";
 
     services.postgresql.authentication = mkMerge [
       (mkBefore "# Generated file; do not edit!")
@@ -736,8 +844,12 @@ in
           # Initialise the database.
           initdb -U ${cfg.superUser} ${escapeShellArgs cfg.initdbArgs}
 
-          # See postStart!
-          touch "${cfg.dataDir}/.first_startup"
+          ${optionalString cfg.upgrade.enable (lib.getExe upgradeScript)}
+
+          if ! test -e "${cfg.dataDir}/.post_upgrade"; then
+            # See postStart!
+            touch "${cfg.dataDir}/.first_startup"
+          fi
         fi
 
         ln -sfn "${configFile}/postgresql.conf" "${cfg.dataDir}/postgresql.conf"
@@ -745,6 +857,11 @@ in
           ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
             "${cfg.dataDir}/recovery.conf"
         ''}
+
+        ln -sfn "${postgresql}/bin" "${cfg.dataDir}/nix-postgresql-bin"
+        if [[ -d "${cfg.databaseDir}" ]]; then
+          ln -sfn "${cfg.dataDir}" "${cfg.databaseDir}/current"
+        fi
       '';
 
       # Wait for PostgreSQL to be ready to accept connections.
@@ -764,6 +881,21 @@ in
             rm -f "${cfg.dataDir}/.first_startup"
           fi
         ''
+        + optionalString cfg.upgrade.enable ''
+          if test -e "${cfg.dataDir}/.post_upgrade"; then
+            ${optionalString cfg.upgrade.runAnalyze ''
+              while true; do
+                echo "Extending systemd timeout to 2 minutes from now while post-upgarde vacuum/analyze is running"
+                ${lib.getExe' pkgs.systemd "systemd-notify"} --status="Running post-upgrade vacuum/analyze" EXTEND_TIMEOUT_USEC=120000000
+                sleep 60
+              done &
+              timer_pid="$!"
+              vacuumdb --port=${toString cfg.settings.port} --all --analyze-in-stages
+              kill $timer_pid
+            ''}
+            rm -f "${cfg.dataDir}/.post_upgrade"
+          fi
+        ''
         + optionalString (cfg.ensureDatabases != [ ]) ''
           ${concatMapStrings (database: ''
             $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${database}"'
@@ -797,6 +929,7 @@ in
           Group = "postgres";
           RuntimeDirectory = "postgresql";
           Type = if versionAtLeast cfg.package.version "9.6" then "notify" else "simple";
+          NotifyAccess = "all";
 
           # Shut down Postgres using SIGINT ("Fast Shutdown mode").  See
           # https://www.postgresql.org/docs/current/server-shutdown.html
@@ -849,9 +982,9 @@ in
           ];
           UMask = if groupAccessAvailable then "0027" else "0077";
         }
-        (mkIf (cfg.dataDir != "/var/lib/postgresql/${cfg.package.psqlSchema}") {
+        (mkIf (cfg.databaseDir != "/var/lib/postgresql/${cfg.package.psqlSchema}") {
           # The user provides their own data directory
-          ReadWritePaths = [ cfg.dataDir ];
+          ReadWritePaths = [ cfg.databaseDir ];
         })
         (mkIf (cfg.dataDir == "/var/lib/postgresql/${cfg.package.psqlSchema}") {
           # Provision the default data directory
@@ -862,6 +995,48 @@ in
 
       unitConfig.RequiresMountsFor = "${cfg.dataDir}";
     };
+
+    system.activationScripts.detect-previous-postgresql-installation = lib.mkIf (cfg.upgrade.enable && cfg.upgrade.enablePreviousInstallationAutodetection) {
+      deps = [ "etc" ];
+      text = ''
+        previousPgDetect() {
+          echo "Trying to detect prevoius PostgreSQL installation, because 'current' symlink does not exist in 'config.services.postgresql.databaseDir'."
+
+          if [[ ! -x /run/current-system/sw/bin/systemctl ]]; then
+            echo "systemctl binary is missing or is not executable. This is ok on fresh deployments. Not running previous PostgreSQL installation detection."
+            return
+          fi
+
+          prev_postgresql_env="$(/run/current-system/sw/bin/systemctl show postgresql.service --property=Environment --value || true)"
+          if [[ -z "$prev_postgresql_env" ]]; then
+            echo "Cannot load old PostgreSQL Environment from systemctl."
+            return
+          fi
+          old_data_dir="$(export $prev_postgresql_env; echo "''${PGDATA:-}")"
+          if [[ -z "$old_data_dir" ]]; then
+            echo "Cannot detect old PostgreSQL data dir!"
+            return
+          fi
+          old_bin=$(export $prev_postgresql_env; command -v postgres)
+          if [[ -z "$old_bin" ]]; then
+            echo "Cannot detect old PostgreSQL binary!"
+            return
+          fi
+          old_bin_dir=$(dirname "$old_bin")
+
+          echo "Detected old PostgreSQL installation!"
+          echo "Setting old dataDir to '$old_data_dir'"
+          echo "Setting old binDir to '$old_bin_dir'"
+
+          ln -sn "$old_data_dir" "${cfg.databaseDir}/current"
+          ln -sn "$old_bin_dir" "${cfg.databaseDir}/current/nix-postgresql-bin"
+        }
+
+        if [[ ! -e "${cfg.databaseDir}/current" ]]; then
+          previousPgDetect
+        fi
+      '';
+    };
   };
 
   meta.doc = ./postgresql.md;
