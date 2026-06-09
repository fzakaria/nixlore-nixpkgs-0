From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ncps: adapt to ncps 0.10 migration tooling and new options
Date: Tue, 09 Jun 2026 04:26:36 +0000
Message-ID: <529765.patch.c490946c2a09@nixpkgs.nixlore.dev>
In-Reply-To: <529765@nixpkgs.nixlore.dev>
References: <529765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529765/commits/c490946c2a098299ed93b9e588d0e9740ee227bb
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ncps 0.10 replaces dbmate with a built-in `ncps migrate up` command and
embeds the SQL migrations in the binary. Run that from preStart via the
CACHE_DATABASE_URL environment variable instead of the removed
dbmate-ncps wrapper.

Also expose the new configuration surface: CDC tuning (chunk-wait-timeout,
lazy chunking, background workers, recovery/cleanup schedules), in-flight
NAR staging, the storage presence-probe timeout (cache.storage.statTimeout),
the GET/HEAD bearer token (cache.getTokenFile), and trusted PUT upload
signatures (cache.requireTrustedSignature and cache.trustedUploadKeys).

Swap the MinIO node in the HA test for Garage, as MinIO is being dropped
from nixpkgs, and make the test actually exercise the shared S3 storage:
substitute a path through ncps0, stop the upstream, then substitute it
again through ncps1. This needs nix enabled on the harmonia and client
nodes, which the test previously lacked (harmonia was failing to start).

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 nixos/modules/services/networking/ncps.nix | 200 +++++++++++++++++++--
 nixos/tests/ncps-ha-pg-redis.nix           |  83 ++++++---
 2 files changed, 239 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index a2ee2230613b..97948f27ab5c 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -40,6 +40,10 @@ let
       export CACHE_DATABASE_URL="$(cat "$CREDENTIALS_DIRECTORY/databaseURL")"
     ''}
 
+    ${lib.optionalString (cfg.cache.getTokenFile != null) ''
+      export CACHE_GET_TOKEN="$(cat "$CREDENTIALS_DIRECTORY/getToken")"
+    ''}
+
     exec ${lib.getExe cfg.package} --config "${configFile}" "$@"
   '';
 
@@ -60,6 +64,8 @@ let
     cache = {
       allow-delete-verb = cfg.cache.allowDeleteVerb;
       allow-put-verb = cfg.cache.allowPutVerb;
+      require-trusted-signature = cfg.cache.requireTrustedSignature;
+      trusted-upload-keys = cfg.cache.trustedUploadKeys;
       hostname = cfg.cache.hostName;
       database-url = cfg.cache.databaseURL;
       database.pool = {
@@ -73,6 +79,18 @@ let
           avg
           max
           ;
+        chunk-wait-timeout = cfg.cache.cdc.chunkWaitTimeout;
+        lazy-chunking-enabled = cfg.cache.cdc.lazyChunking;
+        background-workers = cfg.cache.cdc.backgroundWorkers;
+        delete-delay = cfg.cache.cdc.deleteDelay;
+        lazy-recovery-schedule = cfg.cache.cdc.lazyRecoverySchedule;
+        lazy-recovery-batch-size = cfg.cache.cdc.lazyRecoveryBatchSize;
+        lazy-cleanup-schedule = cfg.cache.cdc.lazyCleanupSchedule;
+      };
+      inflight-staging = {
+        enabled = cfg.cache.inflightStaging.enable;
+        retention = cfg.cache.inflightStaging.retention;
+        part-size = cfg.cache.inflightStaging.partSize;
       };
       max-size = cfg.cache.maxSize;
       lru = {
@@ -81,19 +99,24 @@ let
       };
       sign-narinfo = cfg.cache.signNarinfo;
       storage =
-        if cfg.cache.storage.s3 != null then
-          {
-            s3 = {
-              bucket = cfg.cache.storage.s3.bucket;
-              endpoint = cfg.cache.storage.s3.endpoint;
-              region = cfg.cache.storage.s3.region;
-              force-path-style = cfg.cache.storage.s3.forcePathStyle;
-            };
-          }
-        else
-          {
-            local = cfg.cache.storage.local;
-          };
+        (
+          if cfg.cache.storage.s3 != null then
+            {
+              s3 = {
+                bucket = cfg.cache.storage.s3.bucket;
+                endpoint = cfg.cache.storage.s3.endpoint;
+                region = cfg.cache.storage.s3.region;
+                force-path-style = cfg.cache.storage.s3.forcePathStyle;
+              };
+            }
+          else
+            {
+              local = cfg.cache.storage.local;
+            }
+        )
+        // {
+          stat-timeout = cfg.cache.storage.statTimeout;
+        };
       temp-path = cfg.cache.tempPath;
       netrc-file = cfg.netrcFile;
       upstream = {
@@ -157,7 +180,7 @@ in
       "services"
       "ncps"
       "dbmatePackage"
-    ] "dbmate is now wrapped within ncps package, you need to override ncps to change dbmate package")
+    ] "dbmate has been removed; ncps now runs database migrations itself via `ncps migrate up`")
 
     (lib.mkRemovedOptionModule [
       "services"
@@ -223,6 +246,34 @@ in
           to the cache.
         '';
 
+        requireTrustedSignature = lib.mkEnableOption ''
+          rejecting narinfos uploaded via PUT that do not carry a signature
+          trusted by config.ncps.cache.trustedUploadKeys (fail-closed). Only
+          relevant when config.ncps.cache.allowPutVerb is enabled
+        '';
+
+        trustedUploadKeys = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ ];
+          example = [ "cache.example.com-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
+          description = ''
+            A list of `name:base64` public keys, in nix format, authorizing PUT
+            uploads when config.ncps.cache.requireTrustedSignature is enabled.
+            This is independent of config.ncps.cache.upstream.publicKeys.
+          '';
+        };
+
+        getTokenFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = ''
+            File containing a bearer token required to access the GET and HEAD
+            routes. When set, requests without a matching
+            `Authorization: Bearer <token>` header are rejected with 401
+            Unauthorized. The /healthz and /metrics routes are always exempt.
+          '';
+        };
+
         cdc = {
           enabled = lib.mkEnableOption ''
             Whether to enable Content-Defined Chunking (CDC) for deduplication (experimental).
@@ -251,6 +302,99 @@ in
               The maximum chunk size for CDC in bytes.
             '';
           };
+
+          chunkWaitTimeout = lib.mkOption {
+            type = lib.types.str;
+            default = "30s";
+            description = ''
+              Maximum time progressive CDC streaming waits for the next chunk
+              to be produced/become readable before failing the transfer. Keep
+              it below your reverse-proxy gateway timeout so a stalled chunk on
+              high-latency storage surfaces as a retryable error to the client
+              rather than a gateway 504.
+            '';
+          };
+
+          lazyChunking = lib.mkEnableOption ''
+            lazy chunking: store the compressed NAR first and chunk it in the
+            background instead of synchronously on upload
+          '';
+
+          backgroundWorkers = lib.mkOption {
+            type = lib.types.nullOr lib.types.int;
+            default = null;
+            description = ''
+              Number of background workers for lazy chunking. When null, ncps
+              defaults to the number of CPUs.
+            '';
+          };
+
+          deleteDelay = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "24h";
+            description = ''
+              Delay before deleting the compressed NAR files after chunking
+              completes. When null, ncps uses its default (24h).
+            '';
+          };
+
+          lazyRecoverySchedule = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "@every 5m";
+            description = ''
+              Cron schedule for recovering stuck CDC NARs. When null, ncps uses
+              its default (@every 5m).
+            '';
+          };
+
+          lazyRecoveryBatchSize = lib.mkOption {
+            type = lib.types.nullOr lib.types.int;
+            default = null;
+            description = ''
+              Maximum number of stuck NARs to process per recovery cron run.
+              When null, ncps uses its default (100).
+            '';
+          };
+
+          lazyCleanupSchedule = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "@every 1h";
+            description = ''
+              Cron schedule for cleaning up deleted NAR files after lazy
+              chunking. When null, ncps uses its default (@every 1h).
+            '';
+          };
+        };
+
+        inflightStaging = {
+          enable = lib.mkEnableOption ''
+            in-flight NAR staging: serve a NAR cross-instance while it is still
+            downloading by staging it to shared storage as part-objects once
+            another replica waits for it. An HA-safe alternative to CDC; only
+            active with a distributed (Redis) lock backend
+          '';
+
+          retention = lib.mkOption {
+            type = lib.types.str;
+            default = "5m";
+            description = ''
+              Grace period to retain in-flight staging part-objects after the
+              NAR's final representation is committed, so in-flight readers
+              drain before reclamation.
+            '';
+          };
+
+          partSize = lib.mkOption {
+            type = lib.types.ints.positive;
+            default = 8388608;
+            description = ''
+              Size in bytes of each in-flight staging part-object (a transport
+              unit, distinct from CDC chunk sizes). Defaults to 8 MiB.
+            '';
+          };
         };
 
         hostName = lib.mkOption {
@@ -501,6 +645,18 @@ in
         };
 
         storage = {
+          statTimeout = lib.mkOption {
+            type = lib.types.str;
+            default = "5s";
+            description = ''
+              Maximum time the NAR read path waits on a storage presence probe
+              before treating presence as undetermined. Keep it below your
+              reverse-proxy read timeout so a stat blocked on slow storage
+              (e.g. a hard NFS mount) does not let the proxy abort the response
+              mid-body. Set to `0` to disable the bound.
+            '';
+          };
+
           local = lib.mkOption {
             type = lib.types.path;
             default = "/var/lib/ncps";
@@ -671,6 +827,10 @@ in
         assertion = cfg.cache.redis != null -> cfg.cache.lock.backend == "redis";
         message = "You must set config.ncps.cache.lock.backend to 'redis' when config.ncps.cache.redis is set";
       }
+      {
+        assertion = cfg.cache.requireTrustedSignature -> cfg.cache.trustedUploadKeys != [ ];
+        message = "You must specify config.ncps.cache.trustedUploadKeys when config.ncps.cache.requireTrustedSignature is enabled";
+      }
     ];
 
     users.users.ncps = {
@@ -706,13 +866,12 @@ in
 
       preStart = ''
         ${lib.optionalString (cfg.cache.databaseURLFile != null) ''
-          export DATABASE_URL="$(cat "$CREDENTIALS_DIRECTORY/databaseURL")"
+          export CACHE_DATABASE_URL="$(cat "$CREDENTIALS_DIRECTORY/databaseURL")"
         ''}
         ${lib.optionalString (cfg.cache.databaseURL != null) ''
-          export DATABASE_URL="${cfg.cache.databaseURL}"
+          export CACHE_DATABASE_URL="${cfg.cache.databaseURL}"
         ''}
-        echo ${cfg.package}/bin/dbmate-ncps up
-        ${cfg.package}/bin/dbmate-ncps up
+        ${lib.getExe cfg.package} migrate up
       '';
 
       serviceConfig = lib.mkMerge [
@@ -746,6 +905,11 @@ in
           LoadCredential = lib.singleton "databaseURL:${cfg.cache.databaseURLFile}";
         })
 
+        # credentials for cache.getTokenFile
+        (lib.mkIf (cfg.cache.getTokenFile != null) {
+          LoadCredential = lib.singleton "getToken:${cfg.cache.getTokenFile}";
+        })
+
         # ensure permissions on required directories
         (lib.mkIf (cfg.cache.storage.s3 == null && cfg.cache.storage.local != "/var/lib/ncps") {
           ReadWritePaths = [ cfg.cache.storage.local ];
diff --git a/nixos/tests/ncps-ha-pg-redis.nix b/nixos/tests/ncps-ha-pg-redis.nix
index 80b8925b38e9..2f4f31cc8497 100644
--- a/nixos/tests/ncps-ha-pg-redis.nix
+++ b/nixos/tests/ncps-ha-pg-redis.nix
@@ -4,11 +4,15 @@
   ...
 }:
 let
-  # s3 creds
+  # s3 creds (Garage requires the access key id to be GK + 24 hex chars and the
+  # secret key to be 64 hex chars)
   bucket = "ncps";
   region = "us-west-1";
-  accessKey = builtins.toFile "minio-access-key" "easy-key";
-  secretKey = builtins.toFile "minio-secret-key" "easy-secret";
+  garageAccessKey = "GKaaaaaaaaaaaaaaaaaaaaaaaa";
+  garageSecretKey = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+  garageRpcSecret = "5c1915fa04d0b6739675c61bf5907eb0fe3d9c69850c83820f51b4d25d13868c";
+  accessKey = builtins.toFile "garage-access-key" garageAccessKey;
+  secretKey = builtins.toFile "garage-secret-key" garageSecretKey;
 
   # pg creds
   postgresPassword = "easypwd";
@@ -16,14 +20,6 @@ let
   # redis creds
   redisPassword = "easypwd";
 
-  initMinio = pkgs.writeShellScriptBin "init-minio.sh" ''
-    set -euo pipefail
-
-    mc alias set local "http://127.0.0.1:9000" minioadmin minioadmin
-    mc mb local/${bucket}
-    mc admin user svcacct add --access-key "$(cat ${accessKey})" --secret-key "$(cat ${secretKey})" local minioadmin
-  '';
-
   ncpsAttrs = hostname: {
     services.ncps = {
       enable = true;
@@ -49,7 +45,10 @@ let
         storage.s3 = {
           inherit bucket region;
 
-          endpoint = "http://minio:9000";
+          endpoint = "http://garage:3900";
+
+          # Garage only supports path-style addressing.
+          forcePathStyle = true;
 
           accessKeyIdPath = accessKey;
           secretAccessKeyPath = secretKey;
@@ -84,6 +83,8 @@ in
           "ncps:UtiE6C+3Tx0kgpP34vjyX/BKK6QZ/D1OzDYX72aCPJg="
         ];
       };
+
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
     client1 = {
@@ -93,6 +94,8 @@ in
           "ncps:UtiE6C+3Tx0kgpP34vjyX/BKK6QZ/D1OzDYX72aCPJg="
         ];
       };
+
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
     harmonia = {
@@ -106,22 +109,35 @@ in
 
       networking.firewall.allowedTCPPorts = [ 5000 ];
       system.extraDependencies = [ pkgs.emptyFile ];
+
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
-    minio = {
-      services.minio = {
-        inherit region;
+    garage =
+      { config, ... }:
+      {
+        services.garage = {
+          enable = true;
+          package = pkgs.garage_2;
+          settings = {
+            replication_factor = 1;
+            consistency_mode = "consistent";
+            rpc_bind_addr = "[::]:3901";
+            rpc_public_addr = "[::1]:3901";
+            rpc_secret = garageRpcSecret;
+            s3_api = {
+              s3_region = region;
+              api_bind_addr = "[::]:3900";
+            };
+          };
+        };
 
-        enable = true;
+        networking.firewall.allowedTCPPorts = [ 3900 ];
+        environment.systemPackages = [ config.services.garage.package ];
+        # Garage requires at least 1GiB of free disk space to run.
+        virtualisation.diskSize = 2048;
       };
 
-      networking.firewall.allowedTCPPorts = [ 9000 ];
-      environment.systemPackages = [
-        pkgs.minio-client
-        initMinio
-      ];
-    };
-
     ncps0 = lib.mkMerge [
       (ncpsAttrs "ncps0")
       {
@@ -165,13 +181,20 @@ in
     { nodes, ... }:
     ''
       harmonia.start()
-      minio.start()
+      garage.start()
       postgres.start()
       redis.start()
 
-      minio.wait_for_unit("minio.service")
+      garage.wait_for_unit("garage.service")
+      garage.wait_for_open_port(3900)
 
-      minio.wait_until_succeeds("init-minio.sh")
+      # Bootstrap a single-node Garage cluster with a fixed access key and bucket.
+      garage_node_id = garage.succeed("garage status | tail -n1 | awk '{ print $1 }'").strip()
+      garage.succeed(f"garage layout assign -c 1G -z garage {garage_node_id}")
+      garage.succeed("garage layout apply --version 1")
+      garage.succeed("garage key import ${garageAccessKey} ${garageSecretKey} --yes")
+      garage.succeed("garage bucket create ${bucket}")
+      garage.succeed("garage bucket allow --read --write ${bucket} --key ${garageAccessKey}")
 
       postgres.wait_for_unit("postgresql.service")
       redis.wait_for_unit("redis-ncps.service")
@@ -187,5 +210,13 @@ in
 
       client0.wait_until_succeeds("curl -f http://ncps0:8501/ | grep '\"hostname\":\"${toString nodes.ncps0.services.ncps.cache.hostName}\"' >&2")
       client1.wait_until_succeeds("curl -f http://ncps1:8501/ | grep '\"hostname\":\"${toString nodes.ncps1.services.ncps.cache.hostName}\"' >&2")
+
+      # Pull a store path through ncps0 so it lands in the shared Garage bucket.
+      client0.succeed("nix-store --realise ${pkgs.emptyFile}")
+
+      # With the upstream gone, ncps1 can only serve the path from the shared
+      # database and S3 storage populated by ncps0.
+      harmonia.shutdown()
+      client1.wait_until_succeeds("nix-store --realise ${pkgs.emptyFile}")
     '';
 }
