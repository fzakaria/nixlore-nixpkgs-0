From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql-backup: add backupAllExcept option
Date: Tue, 26 Aug 2025 16:08:18 +0000
Message-ID: <437170.patch.628be02a27e2@nixpkgs.nixlore.dev>
In-Reply-To: <437170@nixpkgs.nixlore.dev>
References: <437170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437170/commits/628be02a27e237e2e9c5a09cecb180f0dd47a0e2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/backup/postgresql-backup.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
index b05435b4db36..242886b6d613 100644
--- a/nixos/modules/services/backup/postgresql-backup.nix
+++ b/nixos/modules/services/backup/postgresql-backup.nix
@@ -104,6 +104,13 @@ in
         '';
       };
 
+      backupAllExcept = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ ];
+        example = [ "lossy" ];
+        description = "Whether to backup all databases defined in `services.postgresqlBackup.databases` except the ones listed here.";
+      };
+
       databases = lib.mkOption {
         default = [ ];
         type = lib.types.listOf lib.types.str;
@@ -160,6 +167,10 @@ in
             assertion = cfg.backupAll -> cfg.databases == [ ];
             message = "config.services.postgresqlBackup.backupAll cannot be used together with config.services.postgresqlBackup.databases";
           }
+          {
+            assertion = cfg.backupAllExcept != [ ] -> !cfg.backupAll;
+            message = "services.postgresqlBackup.backupAllExcept cannot be used together with services.postgresqlBackup.backupAll";
+          }
           {
             assertion =
               cfg.compression == "none"
@@ -169,6 +180,10 @@ in
           }
         ];
 
+        services.postgresqlBackup.databases = lib.mkIf (cfg.backupAllExcept != [ ]) (
+          lib.filter (db: lib.any (x: db != x) cfg.backupAllExcept) config.services.postgresql.databases
+        );
+
         systemd.tmpfiles.rules = [
           "d '${cfg.location}' 0700 postgres - - -"
         ];
