From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/paperless: use services.paperless.group option
Date: Tue, 06 Oct 2026 00:27:10 +0000
Message-ID: <570679.patch.8a1c02e14877@nixpkgs.nixlore.dev>
In-Reply-To: <570679@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679/commits/8a1c02e1487703364437fecc86337fdac0d82794
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implements some changes which were mistakenly missed in a previous PR.
The `cfg.group` attribute is now used correctly in all relevant locations, and the `defaultUser` attribute has been clarified to `defaultUsername`.
The `User`, `Group`, and `SupplementaryGroups` fields are now part of the `defaultServiceConfig` to simplify the module further.
The `paperless-manage` script now explicitly sets the group to `cfg.group`.
---
 nixos/modules/services/misc/paperless.nix | 38 ++++++++++++-----------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 6a62807276f6..3d1b4b228a01 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -9,7 +9,7 @@ let
   cfg = config.services.paperless;
   opt = options.services.paperless;
   pythonPkgs = cfg.package.python.pkgs;
-  defaultUser = "paperless";
+  defaultUsername = "paperless";
   defaultFont = "${pkgs.liberation_ttf}/share/fonts/truetype/LiberationSerif-Regular.ttf";
 
   # Don't start a redis instance if the user sets a custom redis connection
@@ -122,6 +122,10 @@ let
     RestrictNamespaces = true;
     RestrictRealtime = true;
     RestrictSUIDSGID = true;
+    User = cfg.user;
+    Group = cfg.group;
+    # Fallback for when `cfg.user != defaultUsername`
+    SupplementaryGroups = lib.optional enableRedis redisServer.group;
     SystemCallArchitectures = "native";
     SystemCallFilter = [
       "@system-service"
@@ -269,7 +273,7 @@ in
 
     user = lib.mkOption {
       type = lib.types.str;
-      default = defaultUser;
+      default = defaultUsername;
       description = ''
         User under which Paperless runs
 
@@ -283,7 +287,7 @@ in
 
     group = lib.mkOption {
       type = lib.types.str;
-      default = defaultUser;
+      default = defaultUsername;
       description = ''
         Primary group under which Paperless runs
 
@@ -509,8 +513,7 @@ in
         systemd.tmpfiles.settings."10-paperless" =
           let
             defaultRule = {
-              inherit (cfg) user;
-              inherit (config.users.users.${cfg.user}) group;
+              inherit (cfg) user group;
             };
           in
           {
@@ -544,7 +547,7 @@ in
             Type = "oneshot";
             RemainAfterExit = true;
             User = cfg.user;
-            Group = config.users.users.${cfg.user}.group;
+            Group = cfg.group;
             UMask = "0077";
             Slice = "system-paperless.slice";
             EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
@@ -578,7 +581,6 @@ in
             "paperless-task-queue.service"
           ];
           serviceConfig = defaultServiceConfig // {
-            User = cfg.user;
             ExecStart = "${cfg.package}/bin/celery --app paperless beat --loglevel INFO";
             Restart = "on-failure";
             LoadCredential = lib.optionalString (
@@ -637,7 +639,6 @@ in
           ]
           ++ lib.optional cfg.database.createLocally "postgresql.target";
           serviceConfig = defaultServiceConfig // {
-            User = cfg.user;
             ExecStart = "${cfg.package}/bin/celery --app paperless worker --loglevel INFO";
             Restart = "on-failure";
             # The `mbind` syscall is needed for running the classifier.
@@ -659,7 +660,6 @@ in
           ]
           ++ lib.optional cfg.database.createLocally "postgresql.target";
           serviceConfig = defaultServiceConfig // {
-            User = cfg.user;
             ExecStart = "${lib.getExe cfg.package} document_consumer";
             Restart = "on-failure";
             PrivateNetwork = cfg.database.createLocally; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
@@ -681,8 +681,7 @@ in
           ]
           ++ lib.optional cfg.database.createLocally "postgresql.target";
           serviceConfig = defaultServiceConfig // {
-            User = cfg.user;
-            ExecStart = "${lib.getExe pythonPkgs.granian} --interface asginl --ws paperless.asgi:application";
+            ExecStart = "${lib.getExe cfg.package.python.pkgs.granian} --interface asginl --ws paperless.asgi:application";
             Restart = "on-failure";
 
             LimitNOFILE = 65536;
@@ -704,16 +703,18 @@ in
           unitConfig.JoinsNamespaceOf = "paperless-task-queue.service";
         };
 
-        users = lib.optionalAttrs (cfg.user == defaultUser) {
-          users.${defaultUser} = {
-            extraGroups = [ config.services.redis.servers.paperless.group ];
-            group = defaultUser;
+        users = lib.optionalAttrs (cfg.user == defaultUsername) {
+          users.${cfg.user} = {
+            extraGroups = lib.optional enableRedis redisServer.group;
+            group = cfg.group;
             home = cfg.dataDir;
             uid = config.ids.uids.paperless;
           };
 
-          groups.${defaultUser} = {
-            gid = config.ids.gids.paperless;
+          groups = lib.optionalAttrs (cfg.group == defaultUsername) {
+            ${cfg.group} = {
+              gid = config.ids.gids.paperless;
+            };
           };
         };
 
@@ -732,7 +733,7 @@ in
 
       (lib.mkIf cfg.exporter.enable {
         systemd.tmpfiles.rules = [
-          "d '${cfg.exporter.directory}' - ${cfg.user} ${config.users.users.${cfg.user}.group} - -"
+          "d '${cfg.exporter.directory}' - ${cfg.user} ${cfg.group} - -"
         ];
 
         services.paperless.exporter.settings = lib.mapAttrs (
@@ -743,6 +744,7 @@ in
           startAt = lib.defaultTo [ ] cfg.exporter.onCalendar;
           serviceConfig = {
             User = cfg.user;
+            Group = cfg.group;
             WorkingDirectory = cfg.dataDir;
           };
           unitConfig =
