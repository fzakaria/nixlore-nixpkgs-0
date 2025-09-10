From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/syncthing: add an option to set the API Key using a file
Date: Wed, 10 Sep 2025 16:41:18 +0000
Message-ID: <441818.patch.59732c0bbcfc@nixpkgs.nixlore.dev>
In-Reply-To: <441818@nixpkgs.nixlore.dev>
References: <441818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441818/commits/59732c0bbcfc9b252f74d755545b68ca4c1da618
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syncthing is not able to take its API Key settings from a file (other
than its `config.xml`), which is cumbersome for secrets management.

This changeset updates the syncthing systemd service to use a shell
script that sets `STGUIAPIKEY` using the content of a file prior to
exec'ing syncthing.

Moreover this also fixes (remove) the double shell escaping that was
done on `cfg.extraFlags` by 063267b71192d849cf8300c05afcedd520dabdd5.
---
 .../modules/services/networking/syncthing.nix | 68 +++++++++++++++----
 nixos/tests/syncthing/many-devices.nix        | 16 +----
 2 files changed, 58 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index f1fcaf855e96..17b86a41fdf7 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -80,14 +80,31 @@ let
       umask 0077
 
       curl() {
-          # get the api key by parsing the config.xml
-          while
-              ! ${pkgs.libxml2}/bin/xmllint \
-                  --xpath 'string(configuration/gui/apikey)' \
-                  ${cfg.configDir}/config.xml \
-                  >"$RUNTIME_DIRECTORY/api_key"
-          do sleep 1; done
-          (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
+          ${
+            if (cfg.apiKeyFile != null) then
+              ''
+                if [ ! -f "$RUNTIME_DIRECTORY/headers" ]
+                then
+                    (printf "X-API-Key: "; cat "${cfg.apiKeyFile}") >"$RUNTIME_DIRECTORY/headers"
+                fi
+              ''
+            else
+              ''
+                # Get the api key by parsing config.xml, we do not cache the result
+                # since apiKeyFile was not set in the (NixOS) config, and if we
+                # update the gui settings (without `apikey` set) then syncthing will
+                # generate a new api key.
+                while
+                    ! ${pkgs.libxml2}/bin/xmllint \
+                        --xpath 'string(configuration/gui/apikey)' \
+                        ${cfg.configDir}/config.xml \
+                        >"$RUNTIME_DIRECTORY/api_key"
+                do
+                    sleep 1
+                done
+                (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
+              ''
+          }
           ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
               --retry 1000 --retry-delay 1 --retry-all-errors \
               "$@"
@@ -728,6 +745,22 @@ in
         '';
       };
 
+      apiKeyFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          The API key used by the REST API. You must set this option if you
+          plan to use the REST API, and have anything configured under
+          `settings.gui`, since the API key will be reset every time gui
+          settings are updated when syncthing is restarted.
+
+          If this option is set it takes precedence over anything set in
+          `settings.gui.apikey`. You can use `settings.gui.apikey` instead of
+          this option if having your API key in plain text in your NixOS
+          configuration does not bother you.
+        '';
+      };
+
       systemService = mkOption {
         type = types.bool;
         default = true;
@@ -946,17 +979,26 @@ in
               ''}";
           ExecStart =
             let
-              args = lib.escapeShellArgs (
-                (lib.cli.toCommandLineGNU { } {
+              args =
+                (lib.cli.toGNUCommandLine { } {
                   "no-browser" = true;
                   "gui-address" = (if isUnixGui then "unix://" else "") + cfg.guiAddress;
                   "config" = cfg.configDir;
                   "data" = cfg.databaseDir;
                 })
-                ++ cfg.extraFlags
-              );
+                ++ (map lib.escapeShellArg cfg.extraFlags);
             in
-            "${lib.getExe cfg.package} ${args}";
+            pkgs.writeShellScript "syncthing-start" ''
+              ${optionalString (cfg.apiKeyFile != null) ''
+                if [ ! -r "${cfg.apiKeyFile}" ]; then
+                  printf >&2 "Cannot set STGUIAPIKEY: \"${cfg.apiKeyFile}\" could not be found\n"
+                  exit 1
+                fi
+                export STGUIAPIKEY="$(cat ${cfg.apiKeyFile})"
+              ''}
+              exec ${lib.getExe cfg.package} \
+                ${builtins.concatStringsSep " \\\n  " args}
+            '';
           MemoryDenyWriteExecute = true;
           NoNewPrivileges = true;
           PrivateDevices = true;
diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 0c704b3d4048..23958205c4ce 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -124,20 +124,8 @@ let
   addDeviceToDeleteScript = pkgs.writers.writeBash "syncthing-add-device-to-delete.sh" ''
     set -euo pipefail
 
-    export RUNTIME_DIRECTORY=/tmp
-
     curl() {
-        # get the api key by parsing the config.xml
-        while
-            ! ${pkgs.libxml2}/bin/xmllint \
-                --xpath 'string(configuration/gui/apikey)' \
-                ${configPath} \
-                >"$RUNTIME_DIRECTORY/api_key"
-        do sleep 1; done
-
-        (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
-
-        ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
+        ${pkgs.curl}/bin/curl -sSLk -H "X-Api-Key: ${guiApiKey}" \
             --retry 1000 --retry-delay 1 --retry-all-errors \
             "$@"
     }
@@ -146,6 +134,7 @@ let
     curl -d ${lib.escapeShellArg (builtins.toJSON { id = IDsToDelete.folder; })} \
         -X POST 127.0.0.1:8384/rest/config/folders
   '';
+  guiApiKey = "very_secret_key";
 in
 {
   name = "syncthing-many-devices";
@@ -156,6 +145,7 @@ in
       enable = true;
       overrideDevices = true;
       overrideFolders = true;
+      apiKeyFile = pkgs.writeText "syncthing-api-key" guiApiKey;
       settings = settingsWithoutId // settingsWithId;
     };
   };
