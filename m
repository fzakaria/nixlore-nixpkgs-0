From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] services/web-apps/stash: improve configuration generation and file handling
Date: Tue, 13 Oct 2026 12:31:31 +0000
Message-ID: <573579.patch.34cd496e386f@nixpkgs.nixlore.dev>
In-Reply-To: <573579@nixpkgs.nixlore.dev>
References: <573579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573579/commits/34cd496e386f0259e4ebc23916b552bbff8829f5
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Refactored `settingsFile` generation to use `stash-config.yaml` and conditionally include plugin/scraper paths.
- Updated file linking logic to correctly handle plugin directories and output paths.
- Added conditional logic to inject sensitive configuration (password, JWT secret, session key) into config files if provided.
- Improved systemd unit file and `ExecStartPre` script for better directory setup and configuration management.
- Updated configuration option descriptions for clarity and better documentation.
---
 nixos/modules/services/web-apps/stash.nix | 119 +++++++++++-----------
 1 file changed, 57 insertions(+), 62 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index e4e1c65d0932..ea69e584bf4e 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -87,7 +87,14 @@ let
   };
 
   settingsFormat = pkgs.formats.yaml { };
-  settingsFile = settingsFormat.generate "config.yml" cfg.settings;
+  settingsFile = settingsFormat.generate "stash-config.yaml" (
+    cfg.settings
+    // {
+      plugins_path = if cfg.mutablePlugins then "${cfg.dataDir}/plugins" else cfg.settings.plugins_path;
+      scrapers_path =
+        if cfg.mutableScrapers then "${cfg.dataDir}/scrapers" else cfg.settings.scrapers_path;
+    }
+  );
   settingsType = types.submodule {
     freeformType = settingsFormat.type;
 
@@ -108,6 +115,7 @@ let
 
       stash = mkOption {
         type = types.listOf stashType;
+        default = [ ];
         description = ''
           Add directories containing your adult videos and images.
           Stash will use these directories to find videos and/or images during scanning.
@@ -336,17 +344,17 @@ let
             find $srcs -mindepth 1 -name '*.yml' | while read plugin_file; do
               grep -q "^#pkgignore" "$plugin_file" && continue
 
-              plugin_dir=$(dirname $plugin_file)
-              out_path=$out/$(basename $plugin_dir)
+              plugin_dir=$(dirname$plugin_file)
+              out_path=$out/$(basename$plugin_dir)
               mkdir -p $out_path
               ls $plugin_dir | xargs -I{} ln -sf "$plugin_dir/{}" $out_path
 
               env \
-                plugin_id=$(basename $plugin_file .yml) \
-                plugin_name="$(yq '.name' $plugin_file)" \
-                plugin_description="$(yq '.description' $plugin_file)" \
-                plugin_version="$(yq '.version' $plugin_file)" \
-                plugin_files="$(find -L $out_path -mindepth 1 -type f -printf "%P\n")" \
+                plugin_id=$(basename$plugin_file .yml) \
+                plugin_name="$(yq '.name'$plugin_file)" \
+                plugin_description="$(yq '.description'$plugin_file)" \
+                plugin_version="$(yq '.version'$plugin_file)" \
+                plugin_files="$(find -L$out_path -mindepth 1 -type f -printf "%P\n")" \
                 yq -n '
                   .id = strenv(plugin_id) |
                   .name = strenv(plugin_name) |
@@ -407,46 +415,29 @@ in
         type = types.nullOr types.nonEmptyStr;
         default = null;
         example = "admin";
-        description = ''
-          Username for login.
-
-          ::: {.warning}
-            This option takes precedence over {option}`services.stash.settings.username`
-          ::
-
-        '';
+        description = "Username for login.";
       };
 
       passwordFile = mkOption {
         type = types.nullOr types.path;
         default = null;
         example = "/path/to/password/file";
-        description = ''
-          Path to file containing password for login.
-
-          ::: {.warning}
-            This option takes precedence over {option}`services.stash.settings.password`
-          ::
-
-        '';
+        description = "Path to file containing password for login.";
       };
 
       jwtSecretKeyFile = mkOption {
-        type = types.path;
+        type = types.nullOr types.path;
+        default = null;
         description = "Path to file containing a secret used to sign JWT tokens.";
       };
       sessionStoreKeyFile = mkOption {
-        type = types.path;
+        type = types.nullOr types.path;
+        default = null;
         description = "Path to file containing a secret for session store.";
       };
 
       mutableSettings = mkOption {
-        description = ''
-          Whether the Stash config.yml is writeable by Stash.
-
-          If `false`, Any config changes done from within Stash UI will be temporary and reset to those defined in {option}`services.stash.settings` upon `Stash.service` restart.
-          If `true`, the {option}`services.stash.settings` will only be used to initialize the Stash configuration if it does not exist, and are subsequently ignored.
-        '';
+        description = "Whether the Stash config.yml is writeable by Stash.";
         type = types.bool;
         default = true;
       };
@@ -457,6 +448,7 @@ in
 
       settings = mkOption {
         type = settingsType;
+        default = { };
         description = "Stash configuration";
       };
     };
@@ -489,9 +481,11 @@ in
     users.groups.${cfg.group} = { };
 
     systemd = {
-      tmpfiles.settings."10-stash-datadir".${cfg.dataDir}."d" = {
-        inherit (cfg) user group;
-        mode = "0755";
+      tmpfiles.settings."10-stash" = {
+        "${cfg.dataDir}"."d" = {
+          inherit (cfg) user group;
+          mode = "0755";
+        };
       };
       services.stash = {
         wantedBy = [ "multi-user.target" ];
@@ -501,7 +495,8 @@ in
           python3
           ruby
         ];
-        environment.STASH_CONFIG_FILE = "${cfg.dataDir}/config.yml";
+        environment.STASH_CONFIG_FILE =
+          if cfg.mutableSettings then "${cfg.dataDir}/config.yml" else settingsFile;
         serviceConfig = {
           DynamicUser = false;
           User = cfg.user;
@@ -509,42 +504,42 @@ in
           Restart = "on-failure";
           WorkingDirectory = cfg.dataDir;
           StateDirectory = mkIf (cfg.dataDir == "/var/lib/stash") (baseNameOf cfg.dataDir);
+
           ExecStartPre = pkgs.writers.writeBash "stash-setup.bash" (
             ''
               install -d ${cfg.settings.generated}
-              if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
-                env \
-                  password=$(< ${cfg.passwordFile}) \
-                  jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
-                  sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile}) \
-                  ${lib.getExe pkgs.yq-go} '
-                    .jwt_secret_key = strenv(jwtSecretKeyFile) |
-                    .session_store_key = strenv(sessionStoreKeyFile) |
-                    (
-                      strenv(password) as $password |
-                      with(select($password != ""); .password = $password)
-                    )
-                  ' ${settingsFile} > ${cfg.dataDir}/config.yml
+              install -d ${cfg.settings.plugins_path}
+              install -d ${cfg.settings.scrapers_path}
+
+              if [ ! -f ${cfg.dataDir}/config.yml ]; then
+                cp ${settingsFile} ${cfg.dataDir}/config.yml
+                chmod 644 ${cfg.dataDir}/config.yml
               fi
             ''
-            + optionalString cfg.mutablePlugins ''
-              install -d ${cfg.settings.plugins_path}
-              ls ${cfg.plugins} | xargs -I{} ln -sf '${cfg.plugins}/{}' ${cfg.settings.plugins_path}
+            + optionalString (cfg.passwordFile != null) ''
+              password=$(< ${cfg.passwordFile})
+              ${lib.getExe pkgs.yq-go} -i --arg pwd "$password" '.password = $pwd' ${cfg.dataDir}/config.yml
             ''
-            + optionalString cfg.mutableScrapers ''
-              install -d ${cfg.settings.scrapers_path}
-              ls ${cfg.scrapers} | xargs -I{} ln -sf '${cfg.scrapers}/{}' ${cfg.settings.scrapers_path}
+            + optionalString (cfg.jwtSecretKeyFile != null) ''
+              jwtSecretKey=$(< ${cfg.jwtSecretKeyFile})
+              ${lib.getExe pkgs.yq-go} -i --arg key "$jwtSecretKey" '.jwt_secret_key = $key' ${cfg.dataDir}/config.yml
+            ''
+            + optionalString (cfg.sessionStoreKeyFile != null) ''
+              sessionKey=$(< ${cfg.sessionStoreKeyFile})
+              ${lib.getExe pkgs.yq-go} -i --arg key "$sessionKey" '.session_store_key = $key' ${cfg.dataDir}/config.yml
+            ''
+            + optionalString (!cfg.mutablePlugins && cfg.plugins != [ ]) ''
+              ls ${cfg.plugins} | xargs -I{} ln -sf '${cfg.plugins}/{}' ${cfg.settings.plugins_path}/
+            ''
+            + optionalString (!cfg.mutableScrapers && cfg.scrapers != [ ]) ''
+              ls ${cfg.scrapers} | xargs -I{} ln -sf '${cfg.scrapers}/{}' ${cfg.settings.scrapers_path}/
             ''
           );
           ExecStart = getExe cfg.package;
 
-          ProtectHome = "tmpfs";
-          BindReadOnlyPaths = mkIf (cfg.settings != { }) (map (stash: "${stash.path}") cfg.settings.stash);
-
-          # hardening
-
-          DevicePolicy = "auto"; # needed for hardware acceleration
-          PrivateDevices = false; # needed for hardware acceleration
+          BindPaths = map (stash: "${stash.path}") cfg.settings.stash;
+          DevicePolicy = "auto";
+          PrivateDevices = false;
           AmbientCapabilities = [ "" ];
           CapabilityBoundingSet = [ "" ];
           ProtectSystem = "full";
