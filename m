From: "micash" <micash_545@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gitea nixos/forgejo: add dump.skip option
Date: Fri, 29 Aug 2025 17:48:26 +0000
Message-ID: <438333.patch.19bc836570cd@nixpkgs.nixlore.dev>
In-Reply-To: <438333@nixpkgs.nixlore.dev>
References: <438333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438333/commits/19bc836570cda34d13b09744de2e5079728160a5
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.nix | 33 ++++++++++++++++++++++++-
 nixos/modules/services/misc/gitea.nix   | 31 ++++++++++++++++++++++-
 2 files changed, 62 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 0b49cb6d726d..17389cf1e64a 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -33,6 +33,8 @@ let
     lib.flatten (lib.mapAttrsToList mkSecret cfg.secrets);
 
   inherit (lib)
+    concatStringsSep
+    isList
     literalExpression
     mkChangedOptionModule
     mkDefault
@@ -263,6 +265,34 @@ in
           description = "Path to the directory where the dump archives will be stored.";
         };
 
+        skip = mkOption {
+          type =
+            with types;
+            let
+              value = enum [
+                "repository"
+                "log"
+                "custom-dir"
+                "lfs-data"
+                "attachment-data"
+                "package-data"
+                "index"
+                "repo-archives"
+              ];
+            in
+            either value (listOf value);
+          default = [ ];
+          example = [
+            "log"
+            "index"
+          ];
+          apply = x:
+            concatStringsSep " " (map (v: "--skip-${v}") (if isList x then x else [ x ]));
+          description = ''
+            Exclude data from dump.
+          '';
+        };
+
         type = mkOption {
           type = types.enum [
             "zip"
@@ -822,7 +852,8 @@ in
         User = cfg.user;
         ExecStart =
           "${exe} dump --type ${cfg.dump.type}"
-          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}";
+          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}"
+          + optionalString (cfg.dump.skip != []) " ${cfg.dump.skip}";
         WorkingDirectory = cfg.dump.backupDir;
       };
     };
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 7c205022555b..eabbce6b8d27 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -302,6 +302,34 @@ in
           description = "Path to the dump files.";
         };
 
+        skip = mkOption {
+          type =
+            with types;
+            let
+              value = enum [
+                "repository"
+                "log"
+                "custom-dir"
+                "lfs-data"
+                "attachment-data"
+                "package-data"
+                "index"
+                "db"
+              ];
+            in
+            either value (listOf value);
+          default = [ ];
+          example = [
+            "log"
+            "index"
+          ];
+          apply = x:
+            concatStringsSep " " (map (v: "--skip-${v}") (if isList x then x else [ x ]));
+          description = ''
+            Exclude data from dump.
+          '';
+        };
+
         type = mkOption {
           type = types.enum [
             "zip"
@@ -1013,7 +1041,8 @@ in
         User = cfg.user;
         ExecStart =
           "${exe} dump --type ${cfg.dump.type}"
-          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}";
+          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}"
+          + optionalString (cfg.dump.skip != []) " ${cfg.dump.skip}";
         WorkingDirectory = cfg.dump.backupDir;
       };
     };
