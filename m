From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/56] nixos/fluxer: recommended upstream tuning
Date: Wed, 14 Oct 2026 17:11:21 +0000
Message-ID: <574069.patch.a19675fe3539@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/a19675fe353927d31535b07a35090e8a8d79f93e
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/fluxer/api.nix  | 14 +++-
 .../services/web-apps/fluxer/default.nix      | 77 +++++++++++++++----
 2 files changed, 76 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/web-apps/fluxer/api.nix b/nixos/modules/services/web-apps/fluxer/api.nix
index bfe8b9a58405..9e19b5d224e6 100644
--- a/nixos/modules/services/web-apps/fluxer/api.nix
+++ b/nixos/modules/services/web-apps/fluxer/api.nix
@@ -54,7 +54,12 @@ in
             ++ (lib.optional cfg.aux.meilisearch.enable "meilisearch.service")
             ++ (lib.optional cfg.aux.seaweedfs.enable "seaweedfs.service")
             ++ [ "fluxer-svc.target" ];
-          environment = settingsToEnvVars cfg.api.settings;
+          environment = lib.mkMerge [
+            (settingsToEnvVars cfg.api.settings)
+            {
+              NODE_OPTIONS = "--max-old-space-size-percentage=60";
+            }
+          ];
 
           script = ''
             export HOME="$STATE_DIRECTORY"
@@ -104,7 +109,12 @@ in
             ++ (lib.optional cfg.aux.meilisearch.enable "meilisearch.service")
             ++ (lib.optional cfg.aux.seaweedfs.enable "seaweedfs.service")
             ++ [ "fluxer-svc.target" ];
-          environment = settingsToEnvVars cfg.api.settings;
+          environment = lib.mkMerge [
+            (settingsToEnvVars cfg.api.settings)
+            {
+              NODE_OPTIONS = "--max-old-space-size-percentage=55";
+            }
+          ];
 
           script = ''
             set -u
diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index d6475fe99f18..0400ba6a1eef 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -141,6 +141,11 @@ let
     map ({ path, ... }: lib.nameValuePair (pathToEnvVar path) "%d/${pathToEnvVar path}") secrets;
 
   standardSystemdSettings = {
+    environment = {
+      TOKIO_WORKER_THREADS = mkDefault "2";
+      MALLOC_ARENA_MAX = mkDefault "2";
+    };
+
     unitConfig = {
       StartLimitBurst = "5";
       StartLimitIntervalSec = "2m";
@@ -627,14 +632,25 @@ in
       nats = {
         enable = lib.mkEnableOption "Nats for use with fluxer";
       };
-      pgsql.enable = lib.mkEnableOption ''
-        Postgres for use with fluxer.
-
-        If postgres is enabled, then local services will attempt
-        to connect via unix socket using peer authentication. If
-        you would like to deviate from this, please configure
-        postgres manually
-      '';
+      pgsql = {
+        enable = lib.mkEnableOption ''
+          Postgres for use with fluxer.
+
+          If postgres is enabled, then local services will attempt
+          to connect via unix socket using peer authentication. If
+          you would like to deviate from this, please configure
+          postgres manually
+        '';
+        recommendedTuningOptions = lib.mkOption {
+          description = ''
+            Set the tuning options recommended by fluxer upstream. 
+            Note that this changes these settings globally.
+          '';
+          type = types.bool;
+          default = false;
+          example = true;
+        };
+      };
       valkey.enable = lib.mkEnableOption ''
         Valkey for use with fluxer.
 
@@ -697,8 +713,14 @@ in
     services.nats = mkIf (cfg.enable && cfg.aux.nats.enable) {
       enable = true;
       jetstream = true;
-      settings.host = "localhost";
-      settings.authorization.token = cfg.settings.nats.auth_token_bcrypt;
+      settings = {
+        host = "localhost";
+        authorization.token = cfg.settings.nats.auth_token_bcrypt;
+        jetstream = {
+          max_memory_store = "64M";
+          max_file_store = "10G";
+        };
+      };
     };
 
     services.postgresql = mkIf (cfg.enable && cfg.aux.pgsql.enable) {
@@ -710,6 +732,32 @@ in
           ensureDBOwnership = true;
         }
       ];
+      settings = mkIf cfg.aux.pgsql.recommendedTuningOptions {
+        max_connections = 150;
+        shared_buffers = "512MB";
+        effective_cache_size = "2GB";
+        work_mem = "8MB";
+        maintenance_work_mem = "256MB";
+        autovacuum_work_mem = "128MB";
+        random_page_cost = 1.1;
+        effective_io_concurrency = 200;
+        default_statistics_target = 200;
+        min_wal_size = "80MB";
+        max_wal_size = "2GB";
+        wal_buffers = "16MB";
+        wal_compression = "zstd";
+        checkpoint_completion_target = 0.9;
+        bgwriter_delay = "50ms";
+        bgwriter_lru_maxpages = 1000;
+        autovacuum_vacuum_scale_factor = 0.05;
+        autovacuum_analyze_scale_factor = 0.02;
+        autovacuum_vacuum_cost_limit = 2000;
+        autovacuum_max_workers = 3;
+        max_parallel_workers_per_gather = 2;
+        max_parallel_workers = 8;
+        track_io_timing = true;
+        shared_preload_libraries = [ "pg_stat_statements" ];
+      };
     };
 
     services.redis = mkIf (cfg.enable && cfg.aux.valkey.enable) {
@@ -728,6 +776,8 @@ in
         # upgrade_db = true; # TODO for 26.11 and later
         no_analytics = true;
         env = "production";
+        max_indexing_memory = "256MB";
+        max_indexing_threads = 2;
       };
     };
 
@@ -1040,9 +1090,10 @@ in
         url = "nats://127.0.0.1:${toString config.services.nats.port}";
         jetstream.url = "nats://127.0.0.1:${toString config.services.nats.port}";
       };
-      postgres = mkIf cfg.aux.pgsql.enable {
-        url = "host=/run/postgresql user=fluxer sslmode=disable";
-        ssl = "false";
+      postgres = {
+        max_connections = 25;
+        url = mkIf cfg.aux.pgsql.enable "host=/run/postgresql user=fluxer sslmode=disable";
+        ssl = mkIf cfg.aux.pgsql.enable "false";
       };
       s3 = {
         # TODO change when switching out seaweedfs module
