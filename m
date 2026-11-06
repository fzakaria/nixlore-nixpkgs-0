From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vaultwarden: default to `dbBackend = "sqlite_system"`
Date: Fri, 06 Nov 2026 15:30:52 +0000
Message-ID: <584055.patch.4578487868ad@nixpkgs.nixlore.dev>
In-Reply-To: <584055@nixpkgs.nixlore.dev>
References: <584055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584055/commits/4578487868ada441bec185ee47bb999bb98f8072
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/vaultwarden/default.nix | 6 ++++--
 nixos/tests/vaultwarden.nix                             | 9 ++++++++-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index fae7abd5426b..34a577f54b47 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -81,8 +81,9 @@ in
         "sqlite"
         "mysql"
         "postgresql"
+        "sqlite_system"
       ];
-      default = "sqlite";
+      default = "sqlite_system";
       description = ''
         Which database backend vaultwarden will be using.
       '';
@@ -209,7 +210,8 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.backupDir != null -> cfg.dbBackend == "sqlite";
+        assertion =
+          cfg.backupDir != null -> (cfg.dbBackend == "sqlite" || cfg.dbBackend == "sqlite_system");
         message = "Backups for database backends other than sqlite will need customization";
       }
       {
diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index 4a2e33c4d0b9..939678a6548d 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -160,6 +160,12 @@ let
 
                   environment.systemPackages = [ pkgs.sqlite ];
                 };
+
+                sqlite_system = {
+                  services.vaultwarden.backupDir = "/srv/backups/vaultwarden";
+
+                  environment.systemPackages = [ pkgs.sqlite ];
+                };
               }
               .${backend}
 
@@ -257,8 +263,9 @@ builtins.mapAttrs (k: v: makeVaultwardenTest k v) {
   mysql = { };
   postgresql = { };
   sqlite = { };
+  sqlite_system = { };
   sqlite-backup = {
-    backend = "sqlite";
+    backend = "sqlite_system";
     withClient = false;
 
     testScript = ''
