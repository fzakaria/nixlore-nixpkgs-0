From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drupal: add config for private files directory
Date: Mon, 21 Jul 2025 21:49:12 +0000
Message-ID: <427260.patch.711f3730a975@nixpkgs.nixlore.dev>
In-Reply-To: <427260@nixpkgs.nixlore.dev>
References: <427260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427260/commits/711f3730a9758ff0c06382dd39cc38f30eb203b9
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/drupal.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index 38e511cae3a9..8e4751322b24 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -80,6 +80,13 @@ let
           '';
         };
 
+        privateFilesDir = mkOption {
+          type = types.path;
+          default = "/var/lib/drupal/${name}/private";
+          defaultText = "/var/lib/drupal/<name>/private";
+          description = "The location of the Drupal private files directory.";
+        };
+
         stateDir = mkOption {
           type = types.path;
           default = "/var/lib/drupal/${name}";
@@ -299,6 +306,7 @@ in
           "Z '${cfg.modulesDir}' 0750 ${user} ${webserver.group} - -"
           "d '${cfg.themesDir}' 0750 ${user} ${webserver.group} - -"
           "Z '${cfg.themesDir}' 0750 ${user} ${webserver.group} - -"
+          "d '${cfg.privateFilesDir}' 0750 ${user} ${webserver.group} - -"
         ]) eachSite
       );
 
@@ -335,13 +343,17 @@ in
                   chown -R ${user}:${webserver.group} ${cfg.filesDir}
                 fi
 
-                settings="${cfg.stateDir}/sites/default/settings.php"
+                settings_file="${cfg.stateDir}/sites/default/settings.php"
                 defaultSettings="${cfg.package}/share/php/drupal/sites/default/default.settings.php"
 
                 if [ ! -f "$settings" ]; then
                   echo "Preparing settings.php for ${hostName}..."
-                  cp "$defaultSettings" "$settings"
-                  chmod 644 "$settings"
+                  cp "$defaultSettings" "$settings_file"
+                  chmod 644 "$settings_file"
+
+                  # Append settings to settings file
+                  printf "\n\n// NixOS Automatically Generated Settings\n" >> $settings_file
+                  printf "\$settings['file_private_path'] = '${cfg.privateFilesDir}';" >> $settings_file
                 fi
 
                 # Set or reset file permissions so that the web user and webserver owns them.
