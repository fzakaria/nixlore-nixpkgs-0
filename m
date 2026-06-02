From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/seerr: use database.createLocally pattern
Date: Tue, 02 Jun 2026 14:33:55 +0000
Message-ID: <527158.patch.3e775e665582@nixpkgs.nixlore.dev>
In-Reply-To: <527158@nixpkgs.nixlore.dev>
References: <527158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527158/commits/3e775e665582ca698c1091d7d97493172bd27024
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/seerr.nix | 42 ++++++++++++++++++++++-----
 nixos/tests/seerr.nix                 | 17 +----------
 2 files changed, 36 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
index 4efc75c6ed9d..f960368902e8 100644
--- a/nixos/modules/services/misc/seerr.nix
+++ b/nixos/modules/services/misc/seerr.nix
@@ -11,6 +11,7 @@ let
   # avoid breaking users.
   useNewConfigLocation = cfg.stateRevision >= 1;
   usePostgresql = cfg.database.type == "postgres";
+  localPostgresql = usePostgresql && cfg.database.createLocally;
 in
 {
   imports = [
@@ -73,6 +74,14 @@ in
     };
 
     database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to automatically create a local PostgreSQL database and user.
+        '';
+      };
+
       type = lib.mkOption {
         type = lib.types.enum [
           "sqlite"
@@ -105,7 +114,10 @@ in
 
       socketPath = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
-        default = null;
+        default = if cfg.database.createLocally then "/run/postgresql" else null;
+        defaultText = lib.literalExpression ''
+          if config.services.seerr.database.createLocally then "/run/postgresql" else null
+        '';
         example = "/run/postgresql";
         description = ''
           Directory of the PostgreSQL Unix-domain socket to connect through. When
@@ -121,10 +133,10 @@ in
       };
 
       user = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = null;
+        type = lib.types.str;
+        default = "seerr";
         example = "seerr";
-        description = "PostgreSQL user name. Required when {option}`services.seerr.database.type` is `postgres`.";
+        description = "PostgreSQL user name.";
       };
     };
   };
@@ -132,18 +144,34 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = usePostgresql -> cfg.database.user != null;
-        message = "services.seerr.database.user must be set when services.seerr.database.type is \"postgres\".";
+        assertion = cfg.database.createLocally -> usePostgresql;
+        message = "services.seerr.database.createLocally requires services.seerr.database.type to be \"postgres\".";
       }
       {
         assertion = usePostgresql -> (cfg.database.socketPath != null || cfg.database.host != null);
         message = "services.seerr.database: set either socketPath (peer authentication) or host when type is \"postgres\".";
       }
+      {
+        assertion = localPostgresql -> cfg.database.user == "seerr";
+        message = "services.seerr.database.user must be \"seerr\" when services.seerr.database.createLocally is true.";
+      }
     ];
 
+    services.postgresql = lib.mkIf localPostgresql {
+      enable = true;
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
     systemd.services.seerr = {
       description = "Seerr, a requests manager for Jellyfin";
-      after = [ "network.target" ];
+      after = [ "network.target" ] ++ lib.optional localPostgresql "postgresql.target";
+      requires = lib.optional localPostgresql "postgresql.target";
       wantedBy = [ "multi-user.target" ];
       environment = {
         PORT = toString cfg.port;
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
index d44feafc478c..6f2576ef7b9f 100644
--- a/nixos/tests/seerr.nix
+++ b/nixos/tests/seerr.nix
@@ -16,28 +16,13 @@
     postgres =
       { ... }:
       {
-        services.postgresql = {
-          enable = true;
-          ensureDatabases = [ "seerr" ];
-          ensureUsers = [
-            {
-              name = "seerr";
-              ensureDBOwnership = true;
-            }
-          ];
-        };
-
         services.seerr = {
           enable = true;
           database = {
             type = "postgres";
-            socketPath = "/run/postgresql";
-            user = "seerr";
-            name = "seerr";
+            createLocally = true;
           };
         };
-
-        systemd.services.seerr.after = [ "postgresql.service" ];
       };
   };
 
