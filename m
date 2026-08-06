From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/redmine: replace `/run/redmine/config` setup with bindmounts
Date: Thu, 06 Aug 2026 17:55:18 +0000
Message-ID: <549944.patch.7d598af1bd9f@nixpkgs.nixlore.dev>
In-Reply-To: <549944@nixpkgs.nixlore.dev>
References: <549944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549944/commits/7d598af1bd9fcd9de4d32317e9d59da0a2cb2190
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redmine.nix | 62 ++++++++++++++-----------
 1 file changed, 34 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 2185b34488ad..c0428f652905 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -351,16 +351,13 @@ in
       "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}/cache' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}/config' 0750 ${cfg.user} ${cfg.group} - -"
+      "d '${cfg.stateDir}/config/initializers' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}/files' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}/log' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/plugins' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}/public' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}/public/assets' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}/public/plugin_assets' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/themes' 0750 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.stateDir}/tmp' 0750 ${cfg.user} ${cfg.group} - -"
-      "L+ '${cfg.stateDir}/config/configuration.yml' 0640 ${cfg.user} ${cfg.group} - '${configurationYml}'"
-      "L+ '${cfg.stateDir}/config/additional_environment.rb' 0640 ${cfg.user} ${cfg.group} - '${additionalEnvironment}'"
     ];
 
     systemd.services.redmine = {
@@ -399,29 +396,22 @@ in
         TimeoutSec = "300";
         WorkingDirectory = "${cfg.package}/share/redmine";
 
-        ExecStartPre = [
-          # start with a fresh config directory
-          # the config directory is copied instead of linked as some mutable data is stored in there
-          "${lib.getExe' pkgs.findutils "find"} '${cfg.stateDir}/config' ! -name 'secret_token.rb' -type f -exec ${lib.getExe' pkgs.coreutils "rm"} -f {} +"
-          "${lib.getExe' pkgs.findutils "find"} '${cfg.package}/share/redmine/config.dist' -mindepth 1 -maxdepth 1 -exec ${lib.getExe' pkgs.coreutils "cp"} -rt '${cfg.stateDir}/config/' {} +"
-          "${lib.getExe' pkgs.coreutils "chmod"} -R u+w '${cfg.stateDir}/config'"
-
-          # handle database.passwordFile & permissions
-          "${lib.getExe' pkgs.coreutils "install"} -Dm640 ${databaseYml} '${cfg.stateDir}/config/database.yml'"
-        ]
-        ++ lib.optionals ((cfg.database.type != "sqlite3") && (cfg.database.passwordFile != null)) [
-          "${lib.getExe pkgs.replace-secret} '#dbpass#' '${cfg.database.passwordFile}' ${cfg.stateDir}/config/database.yml"
-        ]
-        ++ [
-          # This step only has an effect if the token is not already present
-          "${bundle} exec rake generate_secret_token"
-
-          # execute redmine required commands prior to starting the application
-          "${bundle} exec rake db:migrate"
-          "${bundle} exec rake redmine:plugins:migrate"
-          "${bundle} exec rake redmine:load_default_data"
-          "${bundle} exec rake assets:precompile"
-        ];
+        ExecStartPre =
+          lib.optionals ((cfg.database.type != "sqlite3") && (cfg.database.passwordFile != null)) [
+            # handle database.passwordFile & permissions
+            "${lib.getExe' pkgs.coreutils "install"} -Dm640 ${databaseYml} '/run/redmine/database.yml'"
+            "${lib.getExe pkgs.replace-secret} '#dbpass#' '${cfg.database.passwordFile}' /run/redmine/database.yml"
+          ]
+          ++ [
+            # This step only has an effect if the token is not already present
+            "${bundle} exec rake generate_secret_token"
+
+            # execute redmine required commands prior to starting the application
+            "${bundle} exec rake db:migrate"
+            "${bundle} exec rake redmine:plugins:migrate"
+            "${bundle} exec rake redmine:load_default_data"
+            "${bundle} exec rake assets:precompile"
+          ];
 
         ExecStart = "${bundle} exec rails server -u webrick -e production -b ${toString cfg.address} -p ${toString cfg.port}";
 
@@ -439,6 +429,23 @@ in
           "redmine/tmp"
         ];
         BindReadOnlyPaths = [
+          "${
+            pkgs.symlinkJoin {
+              name = "redmine-config";
+              paths = [ "${cfg.package}/share/redmine/config.dist" ];
+              postBuild = ''
+                ln -s ${configurationYml} "$out/configuration.yml"
+                ln -s ${additionalEnvironment} "$out/additional_environment.rb"
+                ln -s ${
+                  if ((cfg.database.type != "sqlite3") && (cfg.database.passwordFile != null)) then
+                    "/run/redmine/database.yml"
+                  else
+                    lib.escapeShellArg databaseYml
+                } "$out/database.yml"
+                ln -s "${cfg.stateDir}/config/initializers/secret_token.rb" "$out/initializers/secret_token.rb"
+              '';
+            }
+          }:/run/redmine/config"
           "${
             pkgs.symlinkJoin {
               name = "redmine-combined-themes";
@@ -458,7 +465,6 @@ in
           }:/run/redmine/plugins"
         ];
         BindPaths = [
-          "${cfg.stateDir}/config:/run/redmine/config"
           "${cfg.stateDir}/files:/run/redmine/files"
           "${cfg.stateDir}/log:/run/redmine/log"
           "${cfg.stateDir}/public/assets:/run/redmine/public/assets"
