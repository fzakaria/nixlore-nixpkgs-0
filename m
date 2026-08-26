From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/selfoss: Port to RFC42-style settings
Date: Wed, 26 Aug 2026 09:27:50 +0000
Message-ID: <556683.patch.9e122a71ee69@nixpkgs.nixlore.dev>
In-Reply-To: <556683@nixpkgs.nixlore.dev>
References: <556683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556683/commits/9e122a71ee69f2c1bb89e5783c9944af33c1aaf5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   9 +
 nixos/modules/services/web-apps/selfoss.nix   | 189 +++++++++++-------
 2 files changed, 124 insertions(+), 74 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index deb30bbdc45c..527a890104aa 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -209,6 +209,15 @@
 
 - The papra NixOS module is now hardening the systemd unit by default. If this breaks any of the configured directories, please reconfigure them through `services.papra.environment` to enable sandbox passthrough.
 
+- `services.selfoss.extraConfig` and `services.selfoss.database` have been removed in favor of the structured [](#opt-services.selfoss.settings) option. When moving the `database` options to `settings`, you should also switch to the upstream naming:
+
+  - `type` → [`db_type`](#opt-services.selfoss.settings.db_type)
+  - `host` → [`db_host`](#opt-services.selfoss.settings.db_host)
+  - `name` → [`db_database`](#opt-services.selfoss.settings.db_database)
+  - `username` → [`db_user`](#opt-services.selfoss.settings.db_user)
+  - `password` → [`db_password`](#opt-services.selfoss.settings.db_password)
+  - `port` → [`db_port`](#opt-services.selfoss.settings.db_port)
+
 - `slskd` has been updated to v0.25.0, which renames the `global` option to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).
 
 - [firefox-syncserver.database.type](#opt-services.firefox-syncserver.database.type) no longer defaults to `"mysql"`. You must now explicitly choose between `"mysql"` and `"postgresql"`. New deployments should prefer PostgreSQL.
diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 38acd58883bf..88e088024c1c 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -21,25 +21,58 @@ let
 
   dataDir = "/var/lib/selfoss";
 
-  selfoss-config =
-    let
-      db_type = cfg.database.type;
-      default_port = if (db_type == "mysql") then 3306 else 5342;
-    in
-    pkgs.writeText "selfoss-config.ini" ''
-      [globals]
-      ${lib.optionalString (db_type != "sqlite") ''
-        db_type=${db_type}
-        db_host=${cfg.database.host}
-        db_database=${cfg.database.name}
-        db_username=${cfg.database.user}
-        db_password=${cfg.database.password}
-        db_port=${toString (if (cfg.database.port != null) then cfg.database.port else default_port)}
-      ''}
-      ${cfg.extraConfig}
-    '';
+  settingsFormat = pkgs.formats.iniWithGlobalSection {
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString =
+        v:
+        if v == null then
+          ""
+        else if v == true then
+          "1"
+        else if v == false then
+          "0"
+        else
+          lib.generators.mkValueStringDefault { } v;
+    } "=";
+  };
+
+  selfoss-config = settingsFormat.generate "config.ini" { globalSection = cfg.settings; };
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "selfoss" "database" "type" ]
+      [ "services" "selfoss" "settings" "db_type" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "selfoss" "database" "host" ]
+      [ "services" "selfoss" "settings" "db_host" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "selfoss" "database" "name" ]
+      [ "services" "selfoss" "settings" "db_database" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "selfoss" "database" "username" ]
+      [ "services" "selfoss" "settings" "db_user" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "selfoss" "database" "password" ]
+      [ "services" "selfoss" "settings" "db_password" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "selfoss" "database" "port" ]
+      [ "services" "selfoss" "settings" "db_port" ]
+    )
+    (lib.mkRemovedOptionModule [ "services" "selfoss" "extraConfig" ] ''
+      Use services.selfoss.settings instead.
+
+      This is part of the general move to use structured settings instead of raw
+      text for config as introduced by RFC0042:
+      https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
+    '')
+  ];
+
   options = {
     services.selfoss = {
       enable = mkEnableOption "selfoss";
@@ -63,67 +96,75 @@ in
         '';
       };
 
-      database = {
-        type = mkOption {
-          type = types.enum [
-            "pgsql"
-            "mysql"
-            "sqlite"
-          ];
-          default = "sqlite";
-          description = ''
-            Database to store feeds. Supported are sqlite, pgsql and mysql.
-          '';
-        };
-
-        host = mkOption {
-          type = types.str;
-          default = "localhost";
-          description = ''
-            Host of the database (has no effect if type is "sqlite").
-          '';
-        };
-
-        name = mkOption {
-          type = types.str;
-          default = "tt_rss";
-          description = ''
-            Name of the existing database (has no effect if type is "sqlite").
-          '';
-        };
-
-        user = mkOption {
-          type = types.str;
-          default = "tt_rss";
-          description = ''
-            The database user. The user must exist and has access to
-            the specified database (has no effect if type is "sqlite").
-          '';
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          # Only single level of config supported
+          freeformType = types.attrsOf settingsFormat.lib.types.atom;
+
+          options = {
+            db_type = mkOption {
+              type = types.enum [
+                "pgsql"
+                "mysql"
+                "sqlite"
+              ];
+              default = "sqlite";
+              description = ''
+                Database to store feeds. Supported are sqlite, pgsql and mysql.
+              '';
+            };
+
+            db_host = mkOption {
+              type = types.str;
+              default = "localhost";
+              description = ''
+                Host of the database (has no effect if type is "sqlite").
+              '';
+            };
+
+            db_database = mkOption {
+              type = types.str;
+              default = "tt_rss";
+              description = ''
+                Name of the existing database (has no effect if type is "sqlite").
+              '';
+            };
+
+            db_user = mkOption {
+              type = types.str;
+              default = "tt_rss";
+              description = ''
+                The database user. The user must exist and has access to
+                the specified database (has no effect if type is "sqlite").
+              '';
+            };
+
+            db_password = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                The database user's password (has no effect if type is "sqlite").
+              '';
+            };
+
+            db_port = mkOption {
+              type = types.nullOr types.port;
+              default = null;
+              description = ''
+                The database's port. If not set, the default ports will be
+                provided (5432 and 3306 for pgsql and mysql respectively)
+                (has no effect if type is "sqlite").
+              '';
+            };
+          };
         };
 
-        password = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-            The database user's password (has no effect if type is "sqlite").
-          '';
-        };
+        default = { };
 
-        port = mkOption {
-          type = types.nullOr types.port;
-          default = null;
-          description = ''
-            The database's port. If not set, the default ports will be
-            provided (5432 and 3306 for pgsql and mysql respectively)
-            (has no effect if type is "sqlite").
-          '';
-        };
-      };
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
         description = ''
-          Extra configuration added to config.ini
+          Configuration for selfoss, see
+          <https://selfoss.aditu.de/docs/administration/options/>
+          for supported values.
         '';
       };
     };
