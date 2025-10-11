From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/90] nixos/forgejo: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:40 +0000
Message-ID: <450933.patch.b5530a59ca73@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/b5530a59ca73a71965319c990cce7f7fe88f47c7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 0b49cb6d726d..788cc8d15b0c 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -134,14 +134,14 @@ in
 
       stateDir = mkOption {
         default = "/var/lib/forgejo";
-        type = types.str;
+        type = types.path;
         description = "Forgejo data directory.";
       };
 
       customDir = mkOption {
         default = "${cfg.stateDir}/custom";
         defaultText = literalExpression ''"''${config.${opt.stateDir}}/custom"'';
-        type = types.str;
+        type = types.path;
         description = ''
           Base directory for custom templates and other options.
 
@@ -228,7 +228,7 @@ in
         };
 
         path = mkOption {
-          type = types.str;
+          type = types.path;
           default = "${cfg.stateDir}/data/forgejo.db";
           defaultText = literalExpression ''"''${config.${opt.stateDir}}/data/forgejo.db"'';
           description = "Path to the sqlite3 database file.";
@@ -257,7 +257,7 @@ in
         };
 
         backupDir = mkOption {
-          type = types.str;
+          type = types.path;
           default = "${cfg.stateDir}/dump";
           defaultText = literalExpression ''"''${config.${opt.stateDir}}/dump"'';
           description = "Path to the directory where the dump archives will be stored.";
@@ -303,7 +303,7 @@ in
       };
 
       repositoryRoot = mkOption {
-        type = types.str;
+        type = types.path;
         default = "${cfg.stateDir}/repositories";
         defaultText = literalExpression ''"''${config.${opt.stateDir}}/repositories"'';
         description = "Path to the git repositories.";
