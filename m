From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ncps: add options for cdc
Date: Tue, 24 Feb 2026 19:44:41 +0000
Message-ID: <493761.patch.1a19827b4ad3@nixpkgs.nixlore.dev>
In-Reply-To: <493761@nixpkgs.nixlore.dev>
References: <493761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493761/commits/1a19827b4ad380b36aece289f4b3b4b762778f96
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ncps.nix | 38 ++++++++++++++++++++++
 nixos/tests/all-tests.nix                  |  4 +++
 pkgs/by-name/nc/ncps/package.nix           |  1 +
 3 files changed, 43 insertions(+)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index 589d115a5632..2d31dc92fae9 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -66,6 +66,14 @@ let
         max-open-conns = cfg.cache.database.pool.maxOpenConns;
         max-idle-conns = cfg.cache.database.pool.maxIdleConns;
       };
+      cdc = {
+        inherit (cfg.cache.cdc)
+          enabled
+          min
+          avg
+          max
+          ;
+      };
       max-size = cfg.cache.maxSize;
       lru = {
         schedule = cfg.cache.lru.schedule;
@@ -215,6 +223,36 @@ in
           to the cache.
         '';
 
+        cdc = {
+          enabled = lib.mkEnableOption ''
+            Whether to enable Content-Defined Chunking (CDC) for deduplication (experimental).
+          '';
+
+          min = lib.mkOption {
+            type = lib.types.ints.u32;
+            default = 16384;
+            description = ''
+              The minimum chunk size for CDC in bytes.
+            '';
+          };
+
+          avg = lib.mkOption {
+            type = lib.types.ints.u32;
+            default = 65536;
+            description = ''
+              The average chunk size for CDC in bytes.
+            '';
+          };
+
+          max = lib.mkOption {
+            type = lib.types.ints.u32;
+            default = 262144;
+            description = ''
+              The maximum chunk size for CDC in bytes.
+            '';
+          };
+        };
+
         hostName = lib.mkOption {
           type = lib.types.str;
           description = ''
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 89c15211cf8b..7892274095aa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1050,6 +1050,10 @@ in
     defaults.services.ncps.cache.storage.local = "/path/to/ncps";
   };
   ncps-ha-pg-redis = runTest ./ncps-ha-pg-redis.nix;
+  ncps-ha-pg-redis-cdc = runTest {
+    imports = [ ./ncps-ha-pg-redis.nix ];
+    defaults.services.ncps.cache.cdc.enabled = true;
+  };
   ndppd = runTest ./ndppd.nix;
   nebula-lighthouse-service = runTest ./nebula-lighthouse-service.nix;
   nebula.connectivity = runTest ./nebula/connectivity.nix;
diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 72787241b11e..53e5602d51ca 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -121,6 +121,7 @@ buildGoModule (finalAttrs: {
         ncps-custom-sqlite-directory
         ncps-custom-storage-local
         ncps-ha-pg-redis
+        ncps-ha-pg-redis-cdc
         ;
     };
 
