From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/bookstack: Updated to accommodate passwordless login for mysql
Date: Sun, 31 Aug 2025 14:25:26 +0000
Message-ID: <438927.patch.76fa4530afdd@nixpkgs.nixlore.dev>
In-Reply-To: <438927@nixpkgs.nixlore.dev>
References: <438927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438927/commits/76fa4530afdd8b49376d4de3408a0f0ee90f0f6d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cab80254706561a96a9d4625c07a4cccc89c2fac)
---
 nixos/modules/services/web-apps/bookstack.nix | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index fe28e2ac40fc..f03354449b96 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -16,9 +16,13 @@ let
 
   artisan = "${cfg.package}/artisan";
 
-  env-file-values = lib.attrsets.mapAttrs' (
-    n: v: lib.attrsets.nameValuePair (lib.strings.removeSuffix "_FILE" n) v
-  ) (lib.attrsets.filterAttrs (n: v: lib.strings.hasSuffix "_FILE" n) cfg.settings);
+  env-file-values =
+    lib.attrsets.mapAttrs' (n: v: lib.attrsets.nameValuePair (lib.strings.removeSuffix "_FILE" n) v)
+      (
+        lib.attrsets.filterAttrs (n: v: !builtins.isNull v) (
+          lib.attrsets.filterAttrs (n: v: lib.strings.hasSuffix "_FILE" n) cfg.settings
+        )
+      );
   env-nonfile-values = lib.attrsets.filterAttrs (n: v: !lib.strings.hasSuffix "_FILE" n) cfg.settings;
 
   bookstack-maintenance = pkgs.writeShellScript "bookstack-maintenance.sh" ''
@@ -132,12 +136,15 @@ in
       "database"
       "user"
     ] "Use services.bookstack.settings.DB_USERNAME instead.")
-    (lib.mkRemovedOptionModule [
-      "services"
-      "bookstack"
-      "database"
-      "createLocally"
-    ] "This option is deprecated. Please create your database manually.")
+    (lib.mkRemovedOptionModule
+      [
+        "services"
+        "bookstack"
+        "database"
+        "createLocally"
+      ]
+      "This option is deprecated. Please create your database manually or use services.mysql.ensureDatabases and services.mysql.ensureUsers."
+    )
     (lib.mkRemovedOptionModule [
       "services"
       "bookstack"
@@ -281,11 +288,12 @@ in
             '';
           };
           DB_PASSWORD_FILE = lib.mkOption {
-            type = lib.types.path;
+            type = lib.types.nullOr lib.types.path;
             description = ''
               The file containing your mysql/mariadb database password.
             '';
             example = "/var/secrets/bookstack-mysql-pass.txt";
+            default = null;
           };
           APP_KEY_FILE = lib.mkOption {
             type = lib.types.path;
