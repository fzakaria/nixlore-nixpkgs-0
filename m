From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gradient: 2.0.1 -> 2.1.0
Date: Thu, 03 Dec 2026 18:02:29 +0000
Message-ID: <597147.patch.a12b1b2025c5@nixpkgs.nixlore.dev>
In-Reply-To: <597147@nixpkgs.nixlore.dev>
References: <597147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597147/commits/a12b1b2025c59a33e9a4d5146d6162fc260b8cff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91324545a4c471ac920199058166afc7f16ed3d1)
---
 .../gradient/default.nix                      | 18 +++++----
 .../gradient/worker.nix                       |  1 -
 pkgs/by-name/gr/gradient-cli/package.nix      |  2 +-
 pkgs/by-name/gr/gradient-frontend/package.nix |  2 +-
 pkgs/by-name/gr/gradient/nix.nix              | 37 +++++++++----------
 pkgs/by-name/gr/gradient/package.nix          | 18 ++++-----
 6 files changed, 39 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
index 96f239b8a6d2..7bd3fa70978f 100644
--- a/nixos/modules/services/continuous-integration/gradient/default.nix
+++ b/nixos/modules/services/continuous-integration/gradient/default.nix
@@ -36,7 +36,7 @@ let
       display_name = key;
     };
 
-    integrations = key: { name = key; };
+    git_host_connections = key: { name = key; };
 
     caches = key: {
       name = key;
@@ -116,14 +116,14 @@ let
       "gradient_worker_${worker.worker_id}_token:${worker.token_file}"
     ]) state.workers
     ++ lib.mapAttrsToList (
-      _: int:
+      label: connection:
       lib.optional (
-        int.secret_file or null != null
-      ) "gradient_integration_${int.name}_secret:${int.secret_file}"
+        connection.secret_file or null != null
+      ) "gradient_git_host_connection_${label}_secret:${connection.secret_file}"
       ++ lib.optional (
-        int.access_token_file or null != null
-      ) "gradient_integration_${int.name}_token:${int.access_token_file}"
-    ) state.integrations
+        connection.access_token_file or null != null
+      ) "gradient_git_host_connection_${label}_token:${connection.access_token_file}"
+    ) state.git_host_connections
     ++ lib.mapAttrsToList (
       _: task:
       lib.concatMap (
@@ -132,7 +132,9 @@ let
           field = actionSecretFields.${action.type} or null;
           file = if field == null then null else action.config."${field}_file" or null;
         in
-        lib.optional (file != null) "gradient_action_${action.name}_${field}:${file}"
+        lib.optional (
+          file != null
+        ) "gradient_action_${task.project}_${task.name}_${action.name}_${field}:${file}"
       ) (task.actions or [ ])
     ) state.tasks
   );
diff --git a/nixos/modules/services/continuous-integration/gradient/worker.nix b/nixos/modules/services/continuous-integration/gradient/worker.nix
index fe0d3d27d418..4b616d14c2f3 100644
--- a/nixos/modules/services/continuous-integration/gradient/worker.nix
+++ b/nixos/modules/services/continuous-integration/gradient/worker.nix
@@ -106,7 +106,6 @@ in
         GRADIENT_WORKER_GCROOTS_DIR = "/nix/var/nix/gcroots/gradient";
         GRADIENT_WORKER_LISTEN_ADDR = "127.0.0.1";
         GRADIENT_WORKER_PORT = 3100;
-        GRADIENT_WORKER_NIX_BIN = lib.getExe' cfg.packages.nix "nix";
         GRADIENT_WORKER_SSH_BIN = lib.getExe' cfg.packages.ssh "ssh";
         GRADIENT_WORKER_CAPABILITIES_FETCH = true;
         GRADIENT_WORKER_CAPABILITIES_EVAL = true;
diff --git a/pkgs/by-name/gr/gradient-cli/package.nix b/pkgs/by-name/gr/gradient-cli/package.nix
index 06cf1bdd4008..b7ba9ec67d03 100644
--- a/pkgs/by-name/gr/gradient-cli/package.nix
+++ b/pkgs/by-name/gr/gradient-cli/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-idzEyxElozYDcAqrvY/AqCBMMTz/a1DN21SyTyHDqTc=";
+  cargoHash = "sha256-OknPrKIQQoPpV4WDX5szX69UMpPtVfN1lqo4fTMXSmU=";
 
   buildFeatures = [ "nix" ] ++ lib.optional withEval "eval";
 
diff --git a/pkgs/by-name/gr/gradient-frontend/package.nix b/pkgs/by-name/gr/gradient-frontend/package.nix
index dd46bcad50f2..292bf850a64b 100644
--- a/pkgs/by-name/gr/gradient-frontend/package.nix
+++ b/pkgs/by-name/gr/gradient-frontend/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
 
     fetcherVersion = 5;
-    hash = "sha256-J/j5Zm3UnokQG4vk3+vHCWVviizABkYoq1BwBDM4rr8=";
+    hash = "sha256-HDr4HnAHtp/x/K63JixSIQQTKa1vDxYbskFzuoX2c98=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gr/gradient/nix.nix b/pkgs/by-name/gr/gradient/nix.nix
index a089a1a8e6bf..98c1922561c2 100644
--- a/pkgs/by-name/gr/gradient/nix.nix
+++ b/pkgs/by-name/gr/gradient/nix.nix
@@ -4,29 +4,28 @@
 }:
 let
   patches = map (name: "${src}/nix/patches/nix/${name}") [
-    "0001-libexpr-c-expose-nix_get_derivation-and-nix_value_au.patch"
-    "0002-libexpr-c-Add-C-API-function-nix_eval_state_builder_.patch"
     "0003-libflake-c-expose-nix_locked_flake_get_fingerprint.patch"
     "0004-libstore-c-expose-nix_store_add_temp_root-and-nix_st.patch"
-    "0005-libexpr-c-expose-nix_eval_state_get_stats_json-via-E.patch"
-    "0006-libflake-c-expose-eval-cache-AttrCursor-API-openEval.patch"
-    "0010-feat-libexpr-c-nix_eval_state_get_stats-lean-counter.patch"
-    "0011-fix-libexpr-c-read-counters-via-public-EvalState-get.patch"
-    "0012-perf-eval-cache-memoize-rooted-paths-and-batch-conte.patch"
-    "0013-style-apply-repo-clang-format-and-meson-format.patch"
-    "0014-fix-eval-cache-share-a-cache-file-between-concurrent-evaluators.patch"
-    "0015-daemon-delegate-cgroup-controllers-so-builds-expose-.patch"
-    "0016-libstore-name-build-cgroups-after-the-derivation-has.patch"
-    "0017-libstore-keep-build-statistics-in-DerivationTrampoli.patch"
-    "0018-libstore-report-cgroup-memory-io-and-oom-stats-in-Bu.patch"
-    "0019-libfetchers-check-that-a-source-copied-earlier-is-st.patch"
-    "0020-perf-libexpr-replay-a-failed-realisation-instead-of-building-it-again.patch"
-    "0021-feat-libexpr-let-the-embedder-realise-import-from-derivation.patch"
-    "0022-fix-eval-cache-evaluate-a-failed-attribute-again-ins.patch"
-    "0023-libexpr-feat-let-the-embedder-fetch.patch"
+    "0005-libexpr-make-the-evaluation-statistics-readable-with.patch"
+    "0006-libexpr-c-expose-nix_eval_state_get_stats-and-nix_ev.patch"
+    "0007-libflake-c-expose-the-evaluation-cache-of-a-locked-f.patch"
+    "0009-libexpr-memoize-rooted-paths-in-the-evaluation-cache.patch"
+    "0010-libexpr-let-concurrent-evaluators-share-an-evaluatio.patch"
+    "0011-libexpr-evaluate-a-failed-attribute-again-instead-of.patch"
+    "0014-libstore-keep-build-statistics-in-DerivationTrampoli.patch"
+    "0015-libstore-report-cgroup-memory-io-and-oom-stats-in-Bu.patch"
+    "0016-libstore-add-build-resource-usage-worker-protocol-fe.patch"
+    "0017-libfetchers-check-that-a-source-copied-earlier-is-st.patch"
+    "0018-libexpr-replay-a-failed-realisation-instead-of-build.patch"
+    "0019-libexpr-let-the-embedder-realise-an-import-from-deri.patch"
+    "0020-libexpr-let-the-embedder-fetch.patch"
+    "0021-libstore-c-expose-nix_store_get_system_features.patch"
+    "0022-libutil-libexpr-include-headers-libc-omits.patch"
+    "0023-libflake-include-rev-in-flake-fingerprint.patch"
+    "0024-libstore-start-transactions-that-read-before-they-wr.patch"
   ];
 in
-((nixVersions.nixComponents_2_35.appendPatches patches).overrideScope (
+((nixVersions.nixComponents_2_36.appendPatches patches).overrideScope (
   final: prev: { withAWS = false; }
 )).nix-everything.overrideAttrs
   (prev: {
diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index 22e7a3c3ccbb..f681cf13ce26 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -2,6 +2,7 @@
   lib,
   aws-lc,
   callPackage,
+  e2fsprogs,
   fetchFromGitHub,
   gitMinimal,
   libgit2,
@@ -10,6 +11,7 @@
   pkg-config,
   postgresql_18,
   postgresqlTestHook,
+  protobuf,
   rustPlatform,
   sqlite,
   xz,
@@ -18,28 +20,23 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gradient";
-  version = "2.0.1";
+  version = "2.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "wavelens";
     repo = "gradient";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hgvTiyB9lqI3FNy6x++YbZhKpYFfHVEpHJQHRGlBiOA=";
+    hash = "sha256-4QxABW3JYzSjwel+6TFKzqc6qudJ9yqrUmfjOhH8kGU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  cargoHash = "sha256-3ZVd3dvj3mhPpt2/AGRvk9hs8pjgRn0K2v5F6jGKz2g=";
-
-  # https://github.com/wavelens/gradient/pull/865
-  postPatch = ''
-    substituteInPlace gradient-proto/src/lib.rs \
-      --replace-fail "pub mod handler;" $'#![recursion_limit = "256"]\n\npub mod handler;'
-  '';
+  cargoHash = "sha256-lfLaOSWBKJMDG8AKwbG59VJHupGYtlHxH9FSxd3BPx0=";
 
   nativeBuildInputs = [
     pkg-config
+    protobuf
     rustPlatform.bindgenHook
   ];
 
@@ -65,6 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useNextest = true;
   checkFeatures = [ "gradient-daemon/mock" ];
   nativeCheckInputs = [
+    e2fsprogs
     gitMinimal
     postgresql_18
     postgresqlTestHook
@@ -92,6 +90,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "a_root_is_walked_while_discovery_still_runs"
         "the_evaluators_are_released_once_discovery_ends"
         "attributes_on_a_derivation_yield_entry_points"
+        "only_the_root_carries_its_licenses"
+        "test_random_action_sequences_on_random_derivation_graphs_preserve_scheduler_invariants_and_finish_evaluation"
       ]
     })"
   ];
