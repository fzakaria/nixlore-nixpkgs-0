From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] nixos/bulwark: rw admin config dir to be able to generate plugin signatures
Date: Fri, 16 Oct 2026 17:47:24 +0000
Message-ID: <574920.patch.841650e4d78b@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/841650e4d78bef805b14cc4f6a05e72e92a11fea
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 235 ++++++++++++--------
 nixos/tests/bulwark.nix                     |  12 +-
 2 files changed, 151 insertions(+), 96 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index b17ba4d4bd0b..45f6ae27fefd 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -48,6 +48,9 @@ let
 
   format = pkgs.formats.json { };
 
+  # Remove null values
+  filterConfig = lib.converge (filterAttrsRecursive (k: v: v != null));
+
   flattenAttrSet =
     key: keyName: value:
     nameValuePair key (map (it: { "${keyName}" = it.name; } // it.value) (attrsToList value));
@@ -57,8 +60,6 @@ let
       name: value: nameValuePair (lib.strings.toCamelCase "${parent}_${name}") value
     ) cfg.settings."${parent}";
 
-  filterSecrets = filterAttrsRecursive (k: v: !(hasSuffix "File" k));
-
   loadCredentials = credentials: mapAttrsToList (n: path: "${n}:${path}") credentials;
 
   merge_level =
@@ -119,6 +120,13 @@ in
       default = "/var/lib/bulwark/plugin-secrets";
       description = "Directory for credentials users save for plugins, encrypted.";
     };
+    admin_config_dir = mkOption {
+      type = str;
+      default = "/var/lib/bulwark/admin";
+      description = ''
+        Admin config dir. Everything inside is replaced when the service starts.
+      '';
+    };
     admin_state_dir = mkOption {
       type = str;
       default = "/var/lib/bulwark/admin-state";
@@ -764,6 +772,135 @@ in
       wants = [
         "network-online.target"
       ];
+
+      preStart =
+        let
+          config-json = format.generate "config.json" (
+            recursiveUpdate (filterConfig (
+              lib.mapAttrs'
+                (
+                  n: v:
+                  if n == "jmapServers" then
+                    flattenAttrSet n "id" v
+                  else if n == "domainBranding" then
+                    flattenAttrSet n "host" v
+                  else
+                    nameValuePair n v
+                )
+                (
+                  removeAttrs
+                    (
+                      cfg.settings
+                      // cfg.settings.branding
+                      // optionalAttrs cfg.settings.oauth.enabled (renameOptions "oauth")
+                    )
+                    [
+                      "branding"
+                      "oauth"
+                    ]
+                )
+              // {
+                setupComplete = true;
+              }
+            )) credentials_systemd.settings
+          );
+          policy-json = format.generate "policy.json" (
+            recursiveUpdate cfg.policies {
+              features.pluginsEnabled = length cfg.plugins != 0;
+              features.pluginsUploadEnabled = false;
+              features.requirePluginApproval = true;
+              features.userThemesEnabled = false;
+            }
+          );
+          plugins = toString (
+            pkgs.linkFarm "bulwark-plugins" (
+              [
+                {
+                  name = "registry.json";
+                  path = format.generate "registry.json" {
+                    plugins = map (
+                      plugin:
+                      (trivial.importJSON "${plugin.package.outPath}/manifest.json")
+                      // {
+                        enabled = true;
+                        forceEnabled = plugin.forceEnabled;
+                      }
+                    ) cfg.plugins;
+                  };
+                }
+              ]
+              ++ (map (plugin: {
+                name = "${plugin.package.pluginName}.js";
+                path = "${plugin.package.outPath}/index.js";
+              }) cfg.plugins)
+            )
+          );
+          plugin-config = toString (
+            pkgs.linkFarm "bulwark-plugin-config" (
+              map (plugin: {
+                name = "${plugin.package.pluginName}.json";
+                path = format.generate "${plugin.package.pluginName}.json" plugin.config;
+              }) (filter (plugin: plugin.config != { }) cfg.plugins)
+            )
+          );
+          themes = toString (
+            pkgs.linkFarm "bulwark-themes" (
+              [
+                {
+                  name = "registry.json";
+                  path = format.generate "registry.json" {
+                    themes = map (
+                      theme:
+                      (trivial.importJSON "${theme.package.outPath}/manifest.json")
+                      // {
+                        enabled = true;
+                        forceEnabled = theme.forceEnabled;
+                      }
+                    ) cfg.themes;
+                  };
+                }
+              ]
+              ++ lib.lists.flatten (
+                map (
+                  theme:
+                  [
+                    {
+                      name = "${theme.package.themeName}.css";
+                      path = "${theme.package.outPath}/theme.css";
+                    }
+                  ]
+                  ++ (optional (pathIsRegularFile "${theme.package.outPath}/skin.css") {
+                    name = "${theme.package.themeName}.skin.css";
+                    path = "${theme.package.outPath}/skin.css";
+                  })
+                ) cfg.themes
+              )
+            )
+          );
+          admin-json = format.generate "admin.json" (recursiveUpdate cfg.admin credentials_systemd.admin);
+        in
+        ''
+          rm -rf ${cfg.admin_config_dir}
+          mkdir ${cfg.admin_config_dir}
+          cd ${cfg.admin_config_dir}
+
+          ln -sf ${config-json} config.json
+          ln -sf ${policy-json} policy.json
+          ln -sf ${plugin-config} plugin-config
+          ln -sf ${themes} themes
+          cp --no-preserve=mode -r ${plugins} plugins
+          ${if (cfg.admin != null) then "ln -sf ${admin-json} admin.json" else ""}
+
+          # Create plugin signatures
+          cd plugins
+          ${concatStringsSep "\n" (
+            map (
+              plugin:
+              "${pkgs.openssl}/bin/openssl pkeyutl -sign -inkey ${cfg.settings.pluginSigningKeyFile} -out - -rawin -in ${plugin.package.pluginName}.js | ${pkgs.openssl}/bin/openssl enc -base64 > ${plugin.package.pluginName}.sig"
+            ) cfg.plugins
+          )}
+        '';
+
       serviceConfig = {
         ExecStart = lib.getExe cfg.package;
         DynamicUser = true;
@@ -808,99 +945,7 @@ in
       };
 
       environment = {
-        ADMIN_CONFIG_DIR = toString (
-          pkgs.linkFarm "bulwark-admin-config-dir" (
-            [
-              {
-                name = "config.json";
-                path = format.generate "config.json" filterSecrets (
-                  recursiveUpdate (
-                    lib.mapAttrs'
-                      (
-                        name: value:
-                        if name == "jmapServers" then
-                          flattenAttrSet name "id" value
-                        else if name == "domainBranding" then
-                          flattenAttrSet name "host" value
-                        else
-                          nameValuePair name value
-                      )
-                      (
-                        removeAttrs
-                          (
-                            cfg.settings
-                            // cfg.settings.branding
-                            // optionalAttrs cfg.settings.oauth.enabled (renameOptions "oauth")
-                          )
-                          [
-                            "branding"
-                            "oauth"
-                          ]
-                      )
-
-                    // {
-                      setupComplete = true;
-                    }
-                  ) credentials_systemd
-                );
-              }
-              {
-                name = "policy.json";
-                path = format.generate "policy.json" (
-                  recursiveUpdate cfg.policies {
-                    features.pluginsEnabled = length cfg.plugins != 0;
-                    features.pluginsUploadEnabled = false;
-                    features.requirePluginApproval = true;
-                    features.userThemesEnabled = false;
-                  }
-                );
-              }
-              {
-                name = "plugins";
-                path = toString (
-                  pkgs.linkFarm "bulwark-plugins" (
-                    [
-                      {
-                        name = "registry.json";
-                        path = format.generate "registry.json" {
-                          plugins = map (
-                            plugin:
-                            (trivial.importJSON "${plugin.package.outPath}/manifest.json")
-                            // {
-                              enabled = true;
-                              forceEnabled = plugin.forceEnabled;
-                            }
-                          ) cfg.plugins;
-                        };
-                      }
-                    ]
-                    ++ (map (plugin: {
-                      name = "${plugin.package.pluginName}.js";
-                      path = "${plugin.package.outPath}/index.js";
-                    }) cfg.plugins)
-                  )
-                );
-              }
-              {
-                name = "plugin-config";
-                path = toString (
-                  pkgs.linkFarm "bulwark-plugin-config" (
-                    map (plugin: {
-                      name = "${plugin.package.pluginName}.json";
-                      path = format.generate "${plugin.package.pluginName}.json" plugin.config;
-                    }) (filter (plugin: plugin.config != { }) cfg.plugins)
-                  )
-                );
-              }
-            ]
-            ++ lib.optionals (cfg.admin != null) [
-              {
-                name = "admin.json";
-                path = format.generate "admin.json" cfg.admin;
-              }
-            ]
-          )
-        );
+        ADMIN_CONFIG_DIR = cfg.admin_config_dir;
         ADMIN_CONFIG_READONLY = "true";
 
         HOSTNAME = cfg.hostname;
diff --git a/nixos/tests/bulwark.nix b/nixos/tests/bulwark.nix
index e78fa3203d04..e47e1bb5443e 100644
--- a/nixos/tests/bulwark.nix
+++ b/nixos/tests/bulwark.nix
@@ -10,7 +10,17 @@
   nodes.machine = {
     services.bulwark = {
       enable = true;
-      settings.allowCustomJmapEndpoint = true;
+      settings = {
+        allowCustomJmapEndpoint = true;
+        pluginSigningKeyFile = toString (
+          pkgs.writeText "plugin-signing-key" ''
+            # This key is not in real usage
+            -----BEGIN PRIVATE KEY-----
+            MC4CAQAwBQYDK2VwBCIEIADUMKAlwfzqFzRz9aguN16j1qguCIvUPY7dsoXX8ork
+            -----END PRIVATE KEY-----
+          ''
+        );
+      };
     };
   };
 
