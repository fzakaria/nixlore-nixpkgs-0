From: "oeilvert" <96994538+oeilvert1997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librechat: add localDB.enable/localDB.name options
Date: Thu, 17 Sep 2026 18:39:05 +0000
Message-ID: <564312.patch.d54e59a5de69@nixpkgs.nixlore.dev>
In-Reply-To: <564312@nixpkgs.nixlore.dev>
References: <564312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564312/commits/d54e59a5de6975085819db36d434ce14b929e348
X-GitHub-Login: oeilvert1997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecates enableLocalDB in favor of services.librechat.localDB.enable,
and adds services.librechat.localDB.name to let users choose the
database name used by LibreChat's local MongoDB instance.

localDB.name defaults to "test", matching MongoDB's previous implicit
fallback when no database name is given, so this is not a breaking
change: existing deployments are unaffected by default.

Users who want a properly named database instead (e.g. "LibreChat")
can opt in by setting localDB.name; the 26.11 release notes document a
manual migration procedure using mongodump/mongorestore for that case.

Closes #563577

Assisted-by: Claude (claude-sonnet-5)
---
 .../manual/release-notes/rl-2611.section.md   |  7 +++
 nixos/modules/services/web-apps/librechat.nix | 60 +++++++++++++++++--
 2 files changed, 63 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0d70a142390c..64e011873f0e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -291,6 +291,13 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
+- `services.librechat.enableLocalDB` is deprecated in favor of {option}`services.librechat.localDB.enable`, and will be removed in a future release. A new {option}`services.librechat.localDB.name` option also lets you choose the database name LibreChat's local MongoDB instance uses. It defaults to `test`, matching MongoDB's previous implicit behavior, so existing deployments are unaffected and require no action. If you'd like to move to a properly named database instead (e.g. `LibreChat`), set {option}`services.librechat.localDB.name` to `"LibreChat"`. MongoDB does not rename an existing database automatically, so migrate your existing data first:
+
+  ```
+  mongodump --db=test --out=/tmp/backup
+  mongorestore --db=LibreChat /tmp/backup/test
+  ```
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
index 2612a68cb0fa..426eb3b1cafa 100644
--- a/nixos/modules/services/web-apps/librechat.nix
+++ b/nixos/modules/services/web-apps/librechat.nix
@@ -167,7 +167,55 @@ in
       '';
     };
 
-    enableLocalDB = lib.mkEnableOption "a local mongodb instance";
+    enableLocalDB = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Whether to enable and configure a local MongoDB instance for LibreChat.
+
+        ::: {.warning}
+        This option is deprecated in favor of {option}`services.librechat.localDB.enable`
+        and will be removed in a future release.
+        :::
+      '';
+    };
+
+    localDB = lib.mkOption {
+      type = lib.types.submodule {
+        options = {
+          enable = lib.mkOption {
+            type = lib.types.bool;
+            default = cfg.enableLocalDB;
+            defaultText = lib.literalExpression "config.services.librechat.enableLocalDB";
+            example = true;
+            description = ''
+              Whether to enable and configure a local MongoDB instance for LibreChat.
+            '';
+          };
+
+          name = lib.mkOption {
+            type = lib.types.str;
+            default = "test";
+            example = "LibreChat";
+            description = ''
+              Name of the database LibreChat's local MongoDB instance will use.
+
+              This defaults to `test` to match MongoDB's historical fallback behavior when no
+              database name is given in the connection string, so upgrading does not silently
+              move existing installations to a different database. Set this to `LibreChat` (or
+              any other name) if you'd like a properly named database instead; note that MongoDB
+              will not migrate existing data automatically when you change this, see the release
+              notes for a manual migration procedure.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Options for the local MongoDB instance used by LibreChat.
+      '';
+    };
 
     meilisearch = lib.mkOption {
       type = lib.types.submodule {
@@ -191,10 +239,14 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings = lib.optional cfg.enableLocalDB ''
+      `services.librechat.enableLocalDB` is deprecated and will be removed in a future release.
+      Use `services.librechat.localDB.enable` instead.
+    '';
     assertions = [
       {
         assertion = cfg.env ? MONGO_URI || cfg.credentials ? MONGO_URI;
-        message = "MongoDB is not configured, either set `services.librechat.enableLocalDB = true` or provide your own MongoDB instance by setting `services.librechat.env.MONGO_URI` or `services.credentials.MONGO_URI`.";
+        message = "MongoDB is not configured, either set `services.librechat.localDB.enable = true` or provide your own MongoDB instance by setting `services.librechat.env.MONGO_URI` or `services.credentials.MONGO_URI`.";
       }
       {
         assertion =
@@ -287,8 +339,8 @@ in
 
     users.groups.librechat = lib.mkIf (cfg.user == "librechat") { };
 
-    services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017";
-    services.mongodb.enable = lib.mkIf cfg.enableLocalDB true;
+    services.librechat.env.MONGO_URI = lib.mkIf cfg.localDB.enable "mongodb://localhost:27017/${cfg.localDB.name}";
+    services.mongodb.enable = lib.mkIf cfg.localDB.enable true;
 
     services.meilisearch.enable = lib.mkIf cfg.meilisearch.enable true;
     services.librechat.env.SEARCH = lib.mkIf cfg.meilisearch.enable true;
