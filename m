From: "Jean-Baptiste Giraudeau" <jean-baptiste.giraudeau@ubicast.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: importApply nginx/vhost-options.nix and use special arg for options overrides
Date: Tue, 30 Jun 2026 10:12:09 +0000
Message-ID: <536986.patch.2d3ca10cd5e5@nixpkgs.nixlore.dev>
In-Reply-To: <536986@nixpkgs.nixlore.dev>
References: <536986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536986/commits/2d3ca10cd5e59df7b9b7d88be56c8a731f5bf923
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/radicle.nix            | 11 +++++++----
 nixos/modules/services/monitoring/librenms.nix     |  2 +-
 nixos/modules/services/networking/fedimintd.nix    |  4 +---
 nixos/modules/services/web-apps/agorakit.nix       |  4 +---
 nixos/modules/services/web-apps/akkoma.nix         |  4 +++-
 .../services/web-apps/anuko-time-tracker.nix       |  2 +-
 nixos/modules/services/web-apps/bentopdf.nix       |  4 +++-
 nixos/modules/services/web-apps/bookstack.nix      |  2 +-
 nixos/modules/services/web-apps/davis.nix          |  3 +--
 nixos/modules/services/web-apps/dolibarr.nix       | 13 ++++++++-----
 nixos/modules/services/web-apps/fediwall.nix       |  2 +-
 nixos/modules/services/web-apps/fluidd.nix         |  4 +++-
 nixos/modules/services/web-apps/gancio.nix         | 13 ++++++++-----
 nixos/modules/services/web-apps/jirafeau.nix       |  4 +++-
 nixos/modules/services/web-apps/kanboard.nix       |  4 +++-
 nixos/modules/services/web-apps/limesurvey.nix     |  2 +-
 nixos/modules/services/web-apps/mainsail.nix       |  4 +++-
 nixos/modules/services/web-apps/matomo.nix         | 13 ++++++++-----
 nixos/modules/services/web-apps/misskey.nix        |  4 +++-
 nixos/modules/services/web-apps/monica.nix         |  2 +-
 nixos/modules/services/web-apps/movim.nix          |  4 +++-
 nixos/modules/services/web-apps/pixelfed.nix       |  4 +---
 nixos/modules/services/web-apps/slskd.nix          |  4 +++-
 nixos/modules/services/web-apps/snipe-it.nix       |  2 +-
 nixos/modules/services/web-apps/strichliste.nix    |  4 +---
 nixos/modules/services/web-apps/zabbix.nix         |  4 +++-
 .../modules/services/web-servers/nginx/default.nix |  4 ++--
 .../web-servers/nginx/location-options.nix         | 13 +++++--------
 .../services/web-servers/nginx/vhost-options.nix   | 14 ++++++++------
 29 files changed, 88 insertions(+), 66 deletions(-)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index 3456faeabd0e..8c272fc7c5d9 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -267,10 +267,13 @@ in
           # Type of a single virtual host, or null.
           type = lib.types.nullOr (
             lib.types.submodule (
-              lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
-                options.serverName = {
-                  default = "radicle-${config.networking.hostName}.${config.networking.domain}";
-                  defaultText = "radicle-\${config.networking.hostName}.\${config.networking.domain}";
+              lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
+                nixosConfig = config;
+                overrideFn = lib.flip lib.recursiveUpdate {
+                  options.serverName = {
+                    default = "radicle-${config.networking.hostName}.${config.networking.domain}";
+                    defaultText = "radicle-\${config.networking.hostName}.\${config.networking.domain}";
+                  };
                 };
               }
             )
diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 1c8f2e76818b..053277838f26 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -285,7 +285,7 @@ in
 
     nginx = mkOption {
       type = types.submodule (
-        recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+        modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
       );
       default = { };
       example = literalExpression ''
diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
index 6b617cbe72e9..7597ddae45d0 100644
--- a/nixos/modules/services/networking/fedimintd.nix
+++ b/nixos/modules/services/networking/fedimintd.nix
@@ -207,9 +207,7 @@ let
           };
           config = mkOption {
             type = types.submodule (
-              recursiveUpdate (import ../web-servers/nginx/vhost-options.nix {
-                inherit config lib;
-              }) { }
+              lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
             );
             default = { };
             description = "Overrides to the nginx vhost section for api";
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 24bce060da33..2338d45dbce3 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -208,9 +208,7 @@ in
 
     nginx = mkOption {
       type = types.submodule (
-        recursiveUpdate (import ../web-servers/nginx/vhost-options.nix {
-          inherit config lib;
-        }) { }
+        modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
       );
       default = { };
       example = ''
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index c351c87e72a8..4f5d897380a8 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -1155,7 +1155,9 @@ in
       nginx = mkOption {
         type =
           with types;
-          nullOr (submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
+          nullOr (
+            submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; })
+          );
         default = null;
         description = ''
           Extra configuration for the nginx virtual host of Akkoma.
diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
index 4a07c54865cb..8563dfa4bcc9 100644
--- a/nixos/modules/services/web-apps/anuko-time-tracker.nix
+++ b/nixos/modules/services/web-apps/anuko-time-tracker.nix
@@ -135,7 +135,7 @@ in
 
     nginx = lib.mkOption {
       type = lib.types.submodule (
-        lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
       );
       default = { };
       example = lib.literalExpression ''
diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
index bf03beccc938..64cf41ebaf7d 100644
--- a/nixos/modules/services/web-apps/bentopdf.nix
+++ b/nixos/modules/services/web-apps/bentopdf.nix
@@ -27,7 +27,9 @@ in
       enable = lib.mkEnableOption "a virtualhost to serve bentopdf through nginx";
 
       virtualHost = lib.mkOption {
-        type = lib.types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+        type = lib.types.submodule (
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+        );
         default = { };
         example = lib.literalExpression ''
           {
diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index ff913c306640..c0c2257517e0 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -347,7 +347,7 @@ in
     nginx = lib.mkOption {
       type = lib.types.nullOr (
         lib.types.submodule (
-          lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
         )
       );
       default = null;
diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 6a596f56d1b5..dd42d1d8e6b6 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -222,8 +222,7 @@ in
     nginx = lib.mkOption {
       type = lib.types.nullOr (
         lib.types.submodule (
-          lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
-          }
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
         )
       );
       default = { };
diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 2ed5bbccd6e2..000263dca0fc 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -248,11 +248,14 @@ in
     nginx = mkOption {
       type = types.nullOr (
         types.submodule (
-          lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
-            # enable encryption by default,
-            # as sensitive login and Dolibarr (ERP) data should not be transmitted in clear text.
-            options.forceSSL.default = true;
-            options.enableACME.default = true;
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
+            nixosConfig = config;
+            overrideFn = lib.flip lib.recursiveUpdate {
+              # enable encryption by default,
+              # as sensitive login and Dolibarr (ERP) data should not be transmitted in clear text.
+              options.forceSSL.default = true;
+              options.enableACME.default = true;
+            };
           }
         )
       );
diff --git a/nixos/modules/services/web-apps/fediwall.nix b/nixos/modules/services/web-apps/fediwall.nix
index 1c223324b6c2..2c2be2b8d0b9 100644
--- a/nixos/modules/services/web-apps/fediwall.nix
+++ b/nixos/modules/services/web-apps/fediwall.nix
@@ -92,7 +92,7 @@ in
     };
     nginx = lib.mkOption {
       type = lib.types.submodule (
-        lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
       );
       default = { };
       example = lib.literalExpression ''
diff --git a/nixos/modules/services/web-apps/fluidd.nix b/nixos/modules/services/web-apps/fluidd.nix
index ca418af63fca..b8ca9922e75c 100644
--- a/nixos/modules/services/web-apps/fluidd.nix
+++ b/nixos/modules/services/web-apps/fluidd.nix
@@ -22,7 +22,9 @@ in
     };
 
     nginx = mkOption {
-      type = types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+      type = types.submodule (
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+      );
       default = { };
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index ec54b98cdf0e..7b10e0bf9e76 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -147,11 +147,14 @@ in
 
     nginx = mkOption {
       type = types.submodule (
-        lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
-          # enable encryption by default,
-          # as sensitive login credentials should not be transmitted in clear text.
-          options.forceSSL.default = true;
-          options.enableACME.default = true;
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
+          nixosConfig = config;
+          overrideFn = lib.flip lib.recursiveUpdate {
+            # enable encryption by default,
+            # as sensitive login credentials should not be transmitted in clear text.
+            options.forceSSL.default = true;
+            options.enableACME.default = true;
+          };
         }
       );
       default = { };
diff --git a/nixos/modules/services/web-apps/jirafeau.nix b/nixos/modules/services/web-apps/jirafeau.nix
index c1accf047c10..37671dfb5d93 100644
--- a/nixos/modules/services/web-apps/jirafeau.nix
+++ b/nixos/modules/services/web-apps/jirafeau.nix
@@ -87,7 +87,9 @@ in
     };
 
     nginxConfig = mkOption {
-      type = types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+      type = types.submodule (
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+      );
       default = { };
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
index 8318282ecdd2..92fdec8385cc 100644
--- a/nixos/modules/services/web-apps/kanboard.nix
+++ b/nixos/modules/services/web-apps/kanboard.nix
@@ -63,7 +63,9 @@ in
     };
     nginx = lib.mkOption {
       type = lib.types.nullOr (
-        lib.types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
+        lib.types.submodule (
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+        )
       );
       default = { };
       description = ''
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 926c44894b17..b0336134fc73 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -230,7 +230,7 @@ in
 
     nginx.virtualHost = mkOption {
       type = types.submodule (
-        recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
       );
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/mainsail.nix b/nixos/modules/services/web-apps/mainsail.nix
index f37d4b73a084..f38419656868 100644
--- a/nixos/modules/services/web-apps/mainsail.nix
+++ b/nixos/modules/services/web-apps/mainsail.nix
@@ -22,7 +22,9 @@ in
     };
 
     nginx = mkOption {
-      type = types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+      type = types.submodule (
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+      );
       default = { };
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 29f73ab5458d..9c101343aad7 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -101,11 +101,14 @@ in
       nginx = mkOption {
         type = types.nullOr (
           types.submodule (
-            recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
-              # enable encryption by default,
-              # as sensitive login and Matomo data should not be transmitted in clear text.
-              options.forceSSL.default = true;
-              options.enableACME.default = true;
+            lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
+              nixosConfig = config;
+              overrideFn = lib.flip lib.recursiveUpdate {
+                # enable encryption by default,
+                # as sensitive login and Matomo data should not be transmitted in clear text.
+                options.forceSSL.default = true;
+                options.enableACME.default = true;
+              };
             }
           )
         );
diff --git a/nixos/modules/services/web-apps/misskey.nix b/nixos/modules/services/web-apps/misskey.nix
index e02e4106a5ad..aa0e737a8449 100644
--- a/nixos/modules/services/web-apps/misskey.nix
+++ b/nixos/modules/services/web-apps/misskey.nix
@@ -231,7 +231,9 @@ in
         webserver = lib.mkOption {
           type = lib.types.attrTag {
             nginx = lib.mkOption {
-              type = lib.types.submodule (import ../web-servers/nginx/vhost-options.nix);
+              type = lib.types.submodule (
+                lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+              );
               default = { };
               description = ''
                 Extra configuration for the nginx virtual host of Misskey.
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 43bc381176db..2703e1bdab23 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -211,7 +211,7 @@ in
 
     nginx = mkOption {
       type = types.submodule (
-        recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
       );
       default = { };
       example = ''
diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index ad2f1977ad81..c2def1dcd2d7 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -530,7 +530,9 @@ in
 
       nginx = mkOption {
         type = types.nullOr (
-          types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
+          types.submodule (
+            lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+          )
         );
         default = null;
         example =
diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 23a63607b8ec..e20fe6ec438b 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -128,9 +128,7 @@ in
       nginx = mkOption {
         type = types.nullOr (
           types.submodule (
-            import ../web-servers/nginx/vhost-options.nix {
-              inherit config lib;
-            }
+            lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
           )
         );
         default = null;
diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 3b99fe8a6adf..4adacf92cba3 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -40,7 +40,9 @@ in
       };
 
       nginx = mkOption {
-        type = types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+        type = types.submodule (
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+        );
         default = { };
         example = lib.literalExpression ''
           {
diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index 818aea70a039..cd742f4f0d7b 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -240,7 +240,7 @@ in
 
     nginx = mkOption {
       type = types.submodule (
-        recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
       );
       default = { };
       example = literalExpression ''
diff --git a/nixos/modules/services/web-apps/strichliste.nix b/nixos/modules/services/web-apps/strichliste.nix
index 8aa78f62bcd0..39c00ed8dd92 100644
--- a/nixos/modules/services/web-apps/strichliste.nix
+++ b/nixos/modules/services/web-apps/strichliste.nix
@@ -396,9 +396,7 @@ in
 
       virtualHost = mkOption {
         type = types.submodule (
-          import ../web-servers/nginx/vhost-options.nix {
-            inherit config lib;
-          }
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
         );
         example = lib.literalExpression ''
           {
diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
index 8076361440d7..f7c8cf5b5786 100644
--- a/nixos/modules/services/web-apps/zabbix.nix
+++ b/nixos/modules/services/web-apps/zabbix.nix
@@ -208,7 +208,9 @@ in
       };
 
       nginx.virtualHost = mkOption {
-        type = types.submodule (import ../web-servers/nginx/vhost-options.nix);
+        type = types.submodule (
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix { nixosConfig = config; }
+        );
         example = literalExpression ''
           {
             forceSSL = true;
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index c213aaf652ea..e6ae0d95ad3f 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1323,8 +1323,8 @@ in
       virtualHosts = mkOption {
         type = types.attrsOf (
           types.submodule (
-            import ./vhost-options.nix {
-              inherit config lib;
+            modules.importApply ./vhost-options.nix {
+              nixosConfig = config;
             }
           )
         );
diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index 3a13291addd1..5ffc66114d57 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -3,12 +3,9 @@
 # has additional options that affect the web server as a whole, like
 # the user/group to run under.)
 
-{ lib, config }:
-
-with lib;
-
-{
-  options = {
+{ nixosConfig }:
+{ lib, ... }: {
+  options = with lib; {
     basicAuth = mkOption {
       type = types.attrsOf types.str;
       default = { };
@@ -143,7 +140,7 @@ with lib;
 
     recommendedProxySettings = mkOption {
       type = types.bool;
-      default = config.services.nginx.recommendedProxySettings;
+      default = nixosConfig.services.nginx.recommendedProxySettings;
       defaultText = literalExpression "config.services.nginx.recommendedProxySettings";
       description = ''
         Enable recommended proxy settings.
@@ -152,7 +149,7 @@ with lib;
 
     recommendedUwsgiSettings = mkOption {
       type = types.bool;
-      default = config.services.nginx.recommendedUwsgiSettings;
+      default = nixosConfig.services.nginx.recommendedUwsgiSettings;
       defaultText = literalExpression "config.services.nginx.recommendedUwsgiSettings";
       description = ''
         Enable recommended uwsgi settings.
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index c197e2d42838..48691a98d847 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -3,11 +3,13 @@
 # has additional options that affect the web server as a whole, like
 # the user/group to run under.)
 
-{ config, lib, ... }:
-
-with lib;
 {
-  options = {
+  nixosConfig,
+  overrideFn ? x: x,
+}:
+{ config, lib, ... }:
+overrideFn {
+  options = with lib; {
     serverName = mkOption {
       type = types.nullOr types.str;
       default = null;
@@ -358,8 +360,8 @@ with lib;
     locations = mkOption {
       type = types.attrsOf (
         types.submodule (
-          import ./location-options.nix {
-            inherit lib config;
+          lib.modules.importApply ./location-options.nix {
+            inherit nixosConfig;
           }
         )
       );
