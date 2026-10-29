From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oxidized: allow native settings; support user config
Date: Thu, 29 Oct 2026 15:04:11 +0000
Message-ID: <580550.patch.239a72edbc8f@nixpkgs.nixlore.dev>
In-Reply-To: <580550@nixpkgs.nixlore.dev>
References: <580550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580550/commits/239a72edbc8f6d17349b844e648bdcc98dcb2fc4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for native configuration via the settings option and
splits the config into the system-wide configuration and the user config
which gets merged into the final configuration.

This allows for example passing secrets via the user configuration file
and a helper like agenix or sops-nix.

The native configuration generally lacks support for YAML tags. This is
added back in by unquoting Ruby YAML tags in the final YAML configuration
file.
---
 nixos/modules/services/admin/oxidized.nix | 139 +++++++++++++++++-----
 nixos/tests/oxidized.nix                  |  89 +++++++-------
 2 files changed, 156 insertions(+), 72 deletions(-)

diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
index d581f1baa826..35c3e2d3070f 100644
--- a/nixos/modules/services/admin/oxidized.nix
+++ b/nixos/modules/services/admin/oxidized.nix
@@ -6,6 +6,20 @@
 }:
 let
   cfg = config.services.oxidized;
+
+  yaml = pkgs.formats.yaml { };
+  toYamlFile =
+    fn: attrs:
+    pkgs.runCommand fn
+      {
+        preferLocalBuild = true;
+      }
+      ''
+        cp ${yaml.generate fn attrs} $out
+
+        # unquote Ruby YAML tags into YAML scalars
+        sed -i -E "s/'(!ruby\/[^']*)'/\1/g" "$out"
+      '';
 in
 {
   options.services.oxidized = {
@@ -35,39 +49,92 @@ in
       description = "State directory for the oxidized service.";
     };
 
+    settings = lib.mkOption {
+      type = lib.types.nullOr yaml.type;
+      default = null;
+      example = {
+        debug = true;
+        use_syslog = true;
+        input = {
+          default = "ssh";
+          ssh.secure = true;
+        };
+        interval = 3600;
+        retries = 3;
+        model_map = {
+          cisco = "ios";
+          juniper = "junos";
+          dell = "powerconnect";
+          hp = "procurve";
+        };
+        source = {
+          default = "csv";
+          csv = {
+            delimiter = "!ruby/regexp /:/";
+            file = "/var/lib/oxidized/.config/oxidized/router.db";
+            map = {
+              name = 0;
+              model = 1;
+              username = 2;
+              password = 3;
+            };
+          };
+        };
+        pid = "/var/lib/oxidized/.config/oxidized/pid";
+        extensions = {
+          oxidized-web = {
+            load = true;
+            listen = "127.0.0.1";
+            port = 8888;
+            vhosts = [
+              "localhost"
+              "127.0.0.1"
+              "oxidized.example.com"
+            ];
+          };
+        };
+      };
+      description = ''
+        [Oxidized configuration] as a Nix attribute set installed at
+        {file}`/etc/oxidized/config`.
+
+        The resulting configuration file resides in the {file}`/nix/store`. Pass
+        secret values via {option}`services.oxidized.userConfigFile` instead.
+
+        This option is mutually exclusive with {option}`services.oxidied.configFile`.
+
+        ::: {.note}
+        Ruby-specific YAML tags can be passed as a quoted string. The config
+        renderer will unquote tags starting with `!ruby/` in both keys and values.
+        :::
+
+        [Oxidized configuration]: https://github.com/ytti/oxidized/blob/master/docs/Configuration.md
+      '';
+    };
+
     configFile = lib.mkOption {
       type = lib.types.nullOr lib.types.path;
-      example = lib.literalExpression ''
-        pkgs.writeText "oxidized-config.yml" '''
-          ---
-          debug: true
-          use_syslog: true
-          input:
-            default: ssh
-            ssh:
-              secure: true
-          interval: 3600
-          model_map:
-            dell: powerconnect
-            hp: procurve
-          source:
-            default: csv
-            csv:
-              delimiter: !ruby/regexp /:/
-              file: "/var/lib/oxidized/.config/oxidized/router.db"
-              map:
-                name: 0
-                model: 1
-                username: 2
-                password: 3
-          pid: "/var/lib/oxidized/.config/oxidized/pid"
-          rest: 127.0.0.1:8888
-          retries: 3
-          # ... additional config
-        ''';
+      default = null;
+      description = ''
+        Path to the system-wide oxidized configuration file.
+
+        This file will be symlinked to {file}`/etc/oxidized/config`.
+
+        This option is mutually exclusive with {option}`services.oxidized.settings`.
       '';
+    };
+
+    userConfigFile = lib.mkOption {
+      type = lib.types.nullOr (lib.types.pathWith { inStore = false; });
+      default = null;
+      example = "/run/keys/oxidized";
       description = ''
-        Path to the oxidized configuration file.
+        Path to the per-user oxidized configuration file.
+
+        This file will be symlinked to {file}`/var/lib/oxidized/.config/oxidized/config`.
+
+        This config file is merged on top of the system-wide configuration file.
+        which makes it suitable for passing secrets.
       '';
     };
 
@@ -88,6 +155,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = (cfg.settings != null) != (cfg.configFile != null);
+        message = "Oxidized must be configured via exactly one of `settings` or `configFile`.";
+      }
+    ];
+
     users.groups.${cfg.group} = { };
     users.users.${cfg.user} = {
       description = "Oxidized service user";
@@ -97,6 +171,9 @@ in
       isSystemUser = true;
     };
 
+    environment.etc."oxidized/config".source =
+      if cfg.settings != null then toYamlFile "oxidized.yaml" cfg.settings else cfg.configFile;
+
     systemd.tmpfiles.settings."10-oxidized" = {
       "${cfg.dataDir}" = {
         d = {
@@ -123,10 +200,10 @@ in
       };
 
     }
-    // lib.optionalAttrs (cfg.configFile != null) {
+    // lib.optionalAttrs (cfg.userConfigFile != null) {
       "${cfg.dataDir}/.config/oxidized/config" = {
         "L+" = {
-          argument = "${cfg.configFile}";
+          argument = "${cfg.userConfigFile}";
           user = cfg.user;
           group = cfg.group;
         };
diff --git a/nixos/tests/oxidized.nix b/nixos/tests/oxidized.nix
index 88aadce7a8f4..e1f8bcbd8955 100644
--- a/nixos/tests/oxidized.nix
+++ b/nixos/tests/oxidized.nix
@@ -28,46 +28,54 @@ makeTest {
           routerDB = pkgs.writeText "oxidized-router.db" ''
             localhost:linuxgeneric:root
           '';
-          configFile = pkgs.writeText "oxidized-config.yml" ''
-            # vi: ft=yaml
-            ---
-            extensions:
-              oxidized-web:
-                load: true
-                listen: 127.0.0.1
-                port: 8888
-                vhosts:
-                  - localhost
-                  - 127.0.0.1
-                  - oxidized
-                  - oxidized.example.com
-            interval: 3600
-            retries: 3
-            model: linuxgeneric
-            username: root
-            source:
-              default: csv
-              csv:
-                file: "/var/lib/oxidized/.config/oxidized/router.db"
-                delimiter: !ruby/regexp /:/
-                map:
-                  name: 0
-                  model: 1
-                  username: 2
-                  password: 3
-                vars_map:
-                  enable: 4
-            input:
-              default: ssh
-              utf8_encoded: true
-            output:
-              default: git
-              git:
-                single_repo:  true
-                user: oxidized
-                email: oxidized@example.com
-                repo: /var/lib/oxidized/git
-          '';
+          settings = {
+            interval = 3600;
+            retries = 3;
+            model = "linuxgeneric";
+            username = "root";
+            source = {
+              default = "csv";
+              csv = {
+                file = "/var/lib/oxidized/.config/oxidized/router.db";
+                delimiter = "!ruby/regexp /:/";
+                map = {
+                  name = 0;
+                  model = 1;
+                  username = 2;
+                  password = 3;
+                };
+                vars_map = {
+                  enable = 4;
+                };
+              };
+            };
+            input = {
+              default = "ssh";
+              utf8_encoded = true;
+            };
+            output = {
+              default = "git";
+              git = {
+                single_repo = true;
+                user = "oxidized";
+                email = "oxidized@example.com";
+                repo = "/var/lib/oxidized/git";
+              };
+            };
+            extensions = {
+              oxidized-web = {
+                load = true;
+                listen = "127.0.0.1";
+                port = 8888;
+                vhosts = [
+                  "localhost"
+                  "127.0.0.1"
+                  "oxidized"
+                  "oxidized.example.com"
+                ];
+              };
+            };
+          };
         };
       };
       systemd.services.oxidized = {
@@ -84,7 +92,6 @@ makeTest {
 
         path = [ config.programs.ssh.package ];
       };
-
     };
 
   testScript =
