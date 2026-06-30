From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/nominatim: add import/update functionality
Date: Tue, 30 Jun 2026 07:52:28 +0000
Message-ID: <536923.patch.ea2f2a57e507@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/ea2f2a57e507b7f7f1c845f6ef8e91a132932f28
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds options to import and update map data as well as wikimedia
importance data.

Also adds services.nominatim.cliPackage to override the pkgs.nominatim
if needed
---
 nixos/modules/services/search/nominatim.nix | 237 ++++++++++++++++++--
 1 file changed, 220 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index 42c6d3d5441b..464263e41ea7 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -26,6 +26,7 @@ in
     };
 
     package = lib.mkPackageOption pkgs.python3Packages "nominatim-api" { };
+    cliPackage = lib.mkPackageOption pkgs "nominatim" { };
 
     hostName = lib.mkOption {
       type = lib.types.str;
@@ -72,6 +73,89 @@ in
       };
     };
 
+    maps = lib.mkOption {
+      description = ''
+        An attrset of maps to be imported into the nominatim database.
+      '';
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options = {
+            enable =
+              lib.mkEnableOption ''
+                downloading this map into nominatim.
+
+                Note that disabling or removing a map from your config will not
+                remove it from nominatim once it has been downloaded.
+              ''
+              // {
+                default = true;
+              };
+            mapUrl = lib.mkOption {
+              type = lib.types.str;
+              description = ''
+                The url at which to download the main map
+              '';
+              example = "https://planet.openstreetmap.org/pbf/planet-latest.osm.pbf";
+            };
+            replicationUrl = lib.mkOption {
+              type = lib.types.str;
+              description = ''
+                The url under which the diffs and the `state.txt` file can be found
+              '';
+              example = "https://planet.openstreetmap.org/replication/hour";
+            };
+          };
+        }
+      );
+    };
+
+    updates = {
+      enable = lib.mkEnableOption "Regular updates of nominatim maps";
+      startAt = lib.mkOption {
+        type = lib.types.either lib.types.str (lib.types.listOf lib.types.str);
+        default = "hourly";
+        description = ''
+          How often and when to update nominatim maps
+
+          The format is described in
+          {manpage}`systemd.time(7)`.
+        '';
+      };
+    };
+
+    importanceData = {
+      enable = lib.mkEnableOption ''
+        wikimedia importance data for nominatim
+
+        See [upstream documentation on importance data]<https://nominatim.org/release-docs/latest/admin/Import/#downloading-additional-data>
+        for more information.
+      '';
+      url = lib.mkOption {
+        type = lib.types.str;
+        default = "https://nominatim.org/data/wikimedia-importance.sql.gz";
+        description = ''
+          Url for the importance data.
+        '';
+      };
+      secondaryUrl = lib.mkOption {
+        type = lib.types.str;
+        default = "https://nominatim.org/data/wikimedia-secondary-importance.sql.gz";
+        description = ''
+          Url for the secondary importance data.
+        '';
+      };
+      startAt = lib.mkOption {
+        type = lib.types.either lib.types.str (lib.types.listOf lib.types.str);
+        default = "yearly";
+        description = ''
+          How often and when to update importance data
+
+          The format is described in
+          {manpage}`systemd.time(7)`.
+        '';
+      };
+    };
+
     database = {
       host = lib.mkOption {
         type = lib.types.str;
@@ -165,10 +249,23 @@ in
         + lib.optionalString (cfg.database.extraConnectionParams != null) (
           ";" + cfg.database.extraConnectionParams
         );
+      serviceEnvironment = {
+        PYTHONPATH =
+          with pkgs.python3Packages;
+          pkgs.python3Packages.makePythonPath [
+            cfg.package
+            falcon
+            uvicorn
+            nominatim-api
+          ];
+        NOMINATIM_DATABASE_DSN = nominatimApiDsn;
+        NOMINATIM_DATABASE_WEBUSER = cfg.database.apiUser;
+      }
+      // cfg.settings;
     in
     lib.mkIf cfg.enable {
       # CLI package
-      environment.systemPackages = [ pkgs.nominatim ];
+      environment.systemPackages = [ cfg.cliPackage ];
 
       # Database
       users.users.${cfg.database.superUser} = lib.mkIf localDb {
@@ -192,8 +289,6 @@ in
         ];
       };
 
-      # TODO: add nominatim-update service
-
       systemd.services.nominatim-init = lib.mkIf localDb {
         after = [ "postgresql-setup.service" ];
         requires = [ "postgresql-setup.service" ];
@@ -209,7 +304,7 @@ in
           db_exists=$(${pkgs.postgresql}/bin/psql --dbname postgres -tAc "$sql")
 
           if [ "$db_exists" == "0" ]; then
-            ${lib.getExe pkgs.nominatim} import --prepare-database
+            ${lib.getExe cfg.cliPackage} import --prepare-database
           else
             echo "Database ${cfg.database.dbname} already exists. Skipping ..."
           fi
@@ -254,19 +349,7 @@ in
           KillMode = "mixed";
           TimeoutStopSec = 5;
         };
-        environment = {
-          PYTHONPATH =
-            with pkgs.python3Packages;
-            pkgs.python3Packages.makePythonPath [
-              cfg.package
-              falcon
-              uvicorn
-              nominatim-api
-            ];
-          NOMINATIM_DATABASE_DSN = nominatimApiDsn;
-          NOMINATIM_DATABASE_WEBUSER = cfg.database.apiUser;
-        }
-        // cfg.settings;
+        environment = serviceEnvironment;
       };
 
       systemd.sockets.nominatim = {
@@ -279,6 +362,126 @@ in
         };
       };
 
+      systemd.services.nominatim-import-map-data = lib.mkIf (cfg.maps != { }) {
+        description = "Import nominatim map data";
+        serviceConfig = {
+          User = cfg.database.superUser;
+          StateDirectory = "nominatim";
+          Type = "oneshot";
+        };
+        script =
+          let
+            importOneMap =
+              mapName:
+              {
+                enable,
+                mapUrl,
+                replicationUrl,
+              }:
+              lib.optionalString enable ''
+                cd "$STATE_DIRECTORY"
+                mkdir -p "${mapName}"
+                cd "${mapName}"
+                export NOMINATIM_REPLICATION_URL="${replicationUrl}"
+
+                if [[ ! -f ./initial-setup-done ]]; then
+                  echo ">>> ${mapName}: No existing data found. Importing fresh map."
+
+                  echo ">>> ${mapName}: Downloading the initial map (this can take some time)"
+                  curl --silent --show-error -L -o map.osm.pbf "${mapUrl}"
+
+                  echo ">>> ${mapName}: Importing the initial map (this can take a lot of time!)"
+                  nominatim import --continue import-from-file --project-dir "$STATE_DIRECTORY" --osm-file map.osm.pbf
+                  rm map.osm.pbf
+                  nominatim replication --verbose --project-dir "$STATE_DIRECTORY" --init
+
+                  touch ./initial-setup-done
+
+                else
+                ${
+                  if cfg.updates.enable then
+                    ''
+                      echo ">>> Refreshing functions"
+                      nominatim refresh --functions --project-dir "$STATE_DIRECTORY"
+
+                      echo ">>> Migrating DB if needed"
+                      nominatim admin --migrate --project-dir "$STATE_DIRECTORY"
+
+                      echo ">>> Checking replication URL is reachable ($NOMINATIM_REPLICATION_URL)"
+                      curl --location --head --fail-with-body "$NOMINATIM_REPLICATION_URL" &> /dev/null
+
+                      echo ">>> ${mapName}: Updating and indexing..."
+                      nominatim replication --verbose --project-dir "$STATE_DIRECTORY" --catch-up
+                    ''
+                  else
+                    ''
+                      echo ">>> ${mapName}: Existing data found, and updates are disabled. leaving as-is.
+                    ''
+                }
+                fi
+                echo ">>> ${mapName}: Checking database"
+                nominatim admin --project-dir "$STATE_DIRECTORY" --check-database
+              '';
+          in
+          ''
+            set -euo pipefail
+
+            nominatim --version
+
+            (flock -n 9 || ( echo "failed to acquire lock" && exit 1 ) # Don't try to update map data and importance files at the same time
+
+              ${lib.concatStringsSep "\n" (lib.mapAttrsToList importOneMap cfg.maps)}
+
+            ) 9>"$STATE_DIRECTORY/update-lock"
+          '';
+        path = [
+          cfg.cliPackage
+          pkgs.curl
+          config.services.postgresql.package
+          pkgs.flock
+        ];
+        after = [ "nominatim.service" ];
+        requires = [ "nominatim.service" ];
+        wantedBy = [ "multi-user.target" ];
+        startAt = cfg.updates.startAt;
+        environment = serviceEnvironment;
+      };
+
+      systemd.services.nominatim-import-importance-data = lib.mkIf cfg.importanceData.enable {
+        description = "Import nominatim wikimedia importance data";
+        serviceConfig = {
+          User = cfg.database.superUser;
+          StateDirectory = "nominatim";
+          Type = "oneshot";
+        };
+        script = ''
+          set -euo pipefail
+
+          (flock -n 9 || ( echo "failed to acquire lock" && exit 1 ) # Don't try to update map data and importance files at the same time
+
+            echo ">>> downloading wikimedia importance files"
+            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.url} -o "$STATE_DIRECTORY/wikimedia-importance.sql.gz"
+            curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.secondaryUrl} -o "$STATE_DIRECTORY/secondary_importance.sql.gz"
+
+            echo ">>> Refresh data"
+            nominatim refresh --wiki-data --secondary-importance --importance --project-dir "$STATE_DIRECTORY"
+
+            rm "$STATE_DIRECTORY/wikimedia-importance.sql.gz"
+            rm "$STATE_DIRECTORY/secondary_importance.sql.gz"
+
+          ) 9>"$STATE_DIRECTORY/update-lock"
+        '';
+        path = [
+          cfg.cliPackage
+          pkgs.curl
+          config.services.postgresql.package
+          pkgs.flock
+        ];
+        after = [ "nominatim-import-map-data.service" ];
+        wantedBy = [ "multi-user.target" ];
+        startAt = cfg.importanceData.startAt;
+      };
+
       services.nginx = {
         enable = true;
         appendHttpConfig = lib.mkIf cfg.ui.enable ''
