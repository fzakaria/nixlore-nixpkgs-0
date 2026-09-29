From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kanidm: add entry management See https://kanidm.github.io/kanidm/stable/entry_management.html
Date: Tue, 29 Sep 2026 08:44:10 +0000
Message-ID: <568179.patch.feb3f3191572@nixpkgs.nixlore.dev>
In-Reply-To: <568179@nixpkgs.nixlore.dev>
References: <568179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568179/commits/feb3f3191572150548e967431744a23af31fbefa
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/security/kanidm.nix    | 58 ++++++++++++++++++-
 2 files changed, 57 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 61904296d91f..01a6fca7eee8 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -331,6 +331,8 @@
 
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
+- `services.kanidm` supports declarative entry management via [`services.kanidm.server.entryManagement.migrations`](#opt-services.kanidm.server.entryManagement.migrations) to import `person` and `group` records natively on server startup as a lightweight alternative to `services.kanidm.provision`.
+
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
   notes](https://docs.temporal.io/self-hosted-guide/upgrade-server) before upgrading between versions.
 
diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 19c72cd87d10..0e0236bf18cb 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -44,11 +44,21 @@ let
 
   cfg = config.services.kanidm;
   settingsFormat = pkgs.formats.toml { };
+  jsonFormat = pkgs.formats.json { };
+
   # Remove null values, so we can document optional values that don't end up in the generated TOML file.
   filterConfig = converge (filterAttrsRecursive (_: v: v != null));
   serverConfigFile = settingsFormat.generate "server.toml" (filterConfig cfg.server.settings);
   clientConfigFile = settingsFormat.generate "kanidm-config.toml" (filterConfig cfg.client.settings);
   unixConfigFile = settingsFormat.generate "kanidm-unixd.toml" (filterConfig cfg.unix.settings);
+
+  entryManagementDir = pkgs.linkFarm "kanidm-entry-management" (
+    mapAttrsToList (name: value: {
+      name = "${name}.json";
+      path = jsonFormat.generate "${name}.json" value;
+    }) cfg.server.entryManagement.migrations
+  );
+
   provisionSecretFiles = filter (x: x != null) (
     [
       cfg.provision.idmAdminPasswordFile
@@ -293,6 +303,37 @@ in
     };
 
     server.enable = mkEnableOption "the Kanidm server";
+
+    server.entryManagement.migrations = mkOption {
+      description = ''
+        Entry management (migrations) to apply to the Kanidm database.
+        These are JSON formatted person and group records that are imported to the server on startup.
+        Keys of this attribute set should follow the pattern `xx-name` (e.g. `00-base`, `99-accounts`),
+        and values are the JSON representation of the migration.
+        See [the documentation](https://kanidm.github.io/kanidm/stable/entry_management.html)
+        for details on the record syntax.
+      '';
+      default = { };
+      type = types.attrsOf jsonFormat.type;
+      example = {
+        "00-base" = {
+          id = "a2b58e97-0aaf-4b04-a4e4-7984616fe1df";
+          assertions = [
+            {
+              state = "present";
+              id = "0ee875bd-408d-4ff9-85ca-c162f262493d";
+              class = [
+                "person"
+                "account"
+              ];
+              name = "tobias";
+              displayname = "Tobias";
+            }
+          ];
+        };
+      };
+    };
+
     server.settings = mkOption {
       type = types.submodule {
         freeformType = settingsFormat.type;
@@ -732,6 +773,7 @@ in
     services.kanidm = {
       unix.settings.version = "2";
       server.settings.version = "2";
+      server.settings.migration_path = entryManagementDir;
     };
 
     assertions =
@@ -768,6 +810,10 @@ in
             assertion = (cfg.server.enable && cfg.provision.enable) -> unknownEntities == [ ];
             message = "${opt} refers to unknown entities: ${toString unknownEntities}";
           };
+
+        invalidEntryManagementNames = filter (name: builtins.match "[0-9]{2}-.+" name == null) (
+          attrNames cfg.server.entryManagement.migrations
+        );
       in
       [
         {
@@ -848,6 +894,14 @@ in
             You may want to set `services.kanidm.package = pkgs.kanidm.withSecretProvisioning;`.
           '';
         }
+        # Entry Management file name validation
+        {
+          assertion = invalidEntryManagementNames == [ ];
+          message = ''
+            The keys in <option>services.kanidm.server.entryManagement.migrations</option> must follow the pattern `XX-<name>` where `XX` is a two-digit number (e.g., "00-base", "99-accounts").
+            Invalid keys found: ${toString invalidEntryManagementNames}
+          '';
+        }
         # Entity names must be globally unique:
         (
           let
@@ -858,9 +912,7 @@ in
             assertion = cfg.provision.enable -> duplicateNames == { };
             message = ''
               services.kanidm.provision requires all entity names (group, person, oauth2, ...) to be unique!
-              ${concatLines (
-                mapAttrsToList (name: xs: "  - '${name}' used as: ${toString xs}") duplicateNames
-              )}'';
+              ${concatLines (mapAttrsToList (name: xs: "  - '${name}' used as:${toString xs}") duplicateNames)}'';
           }
         )
       ]
