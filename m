From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mysql: add galera SST compression
Date: Sat, 07 Nov 2026 00:23:39 +0000
Message-ID: <584215.patch.33646ecc2b0c@nixpkgs.nixlore.dev>
In-Reply-To: <584215@nixpkgs.nixlore.dev>
References: <584215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584215/commits/33646ecc2b0c5031385935d6a8c09b0f336042f0
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index fd29a8c667be..f3aca6d06f6e 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -375,6 +375,21 @@ in
           example = "mariabackup";
         };
 
+        sstCompression = lib.mkOption {
+          type = lib.types.nullOr (
+            lib.types.enum [
+              "gzip"
+              "zstd"
+            ]
+          );
+          default = null;
+          example = "zstd";
+          description = ''
+            Set tool to compress the state snapshot transfer stream. Requires {option}`services.mysql.galeraCluster.sstMethod` to be `mariabackup`.
+            Configure the same algorithm on all cluster nodes. When null, no compression commands are configured.
+          '';
+        };
+
         localName = lib.mkOption {
           type = lib.types.str;
           description = "The unique name that identifies this particular node within the cluster. Each node must have a different name.";
@@ -431,6 +446,11 @@ in
     ]
     # galeraCluster options checks
     ++ lib.optionals cfg.galeraCluster.enable [
+      {
+        assertion =
+          cfg.galeraCluster.sstCompression == null || cfg.galeraCluster.sstMethod == "mariabackup";
+        message = "services.mysql.galeraCluster.sstCompression requires sstMethod = mariabackup.";
+      }
       {
         assertion =
           cfg.galeraCluster.localAddress != ""
@@ -502,6 +522,18 @@ in
       innodb_autoinc_lock_mode = 2;
     };
 
+    services.mysql.settings.sst =
+      lib.mkIf (cfg.galeraCluster.enable && cfg.galeraCluster.sstCompression != null)
+        (
+          let
+            compressor = lib.getExe pkgs.${cfg.galeraCluster.sstCompression};
+          in
+          {
+            compressor = lib.mkDefault "${compressor} -c";
+            decompressor = lib.mkDefault "${compressor} -d -c";
+          }
+        );
+
     users.users = lib.optionalAttrs (cfg.user == "mysql") {
       mysql = {
         description = "MySQL server user";
