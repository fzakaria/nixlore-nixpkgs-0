From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/85] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Sun, 24 May 2026 16:41:42 +0000
Message-ID: <523674.patch.f3e9bc104d3d@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/f3e9bc104d3d85e1979ca75d449ddd21cc0277ec
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pnpm v11 store uses a SQLite database (index.db) whose binary format
is non-deterministic across platforms (page ordering, free lists differ).
This caused hash mismatches when building the same pnpmDeps on different
machines despite identical logical content.

Fix by dumping the SQLite database to a text SQL file during the fetch
phase and reconstructing it during the build phase. This ensures the
stored representation is fully deterministic.

Also fix broken `export` statements for pnpm_config_side_effects_cache
and pnpm_config_update_notifier which were missing `=` signs.
(cherry-picked from NixOS/nixpkgs#521987)

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix  | 12 ++++++++++--
 .../node/fetch-pnpm-deps/pnpm-config-hook.sh         |  8 ++++++++
 pkgs/build-support/node/fetch-pnpm-deps/serve.nix    |  8 ++++++++
 3 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index b5635b283dfd..52710a170fe1 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -8,6 +8,7 @@
   makeSetupHook,
   pnpm,
   pnpm-fixup-state-db,
+  sqlite,
   writableTmpDirAsHomeHook,
   yq,
   zstd,
@@ -87,6 +88,7 @@ in
               moreutils
               pnpm # from args
               pnpm-fixup-state-db'
+              sqlite
               writableTmpDirAsHomeHook
               yq
               zstd
@@ -128,9 +130,9 @@ in
                 export pnpm_config_pm_on_fail=ignore
 
                 # Some packages produce platform dependent outputs. We do not want to cache those in the global store
-                export pnpm_config_side_effects_cache false
+                export pnpm_config_side_effects_cache=false
 
-                export pnpm_config_update_notifier false
+                export pnpm_config_update_notifier=false
               else
                 pnpm config set manage-package-manager-versions false
                 pnpm config set side-effects-cache false
@@ -172,6 +174,11 @@ in
 
               if [ -f "$storePath/v11/index.db" ]; then
                 pnpm-fixup-state-db "$storePath/v11";
+                # Dump the SQLite database to a SQL text file for reproducibility.
+                # SQLite's binary format is non-deterministic (page ordering, free lists),
+                # so we store the logical contents as SQL statements and reconstruct during build.
+                sqlite3 "$storePath/v11/index.db" .dump > "$storePath/v11/index.db.sql"
+                rm "$storePath/v11/index.db"
               fi
 
               # This folder contains symlinks to /build/source which we don't need
@@ -231,6 +238,7 @@ in
   pnpmConfigHook = makeSetupHook {
     name = "pnpm-config-hook";
     propagatedBuildInputs = [
+      sqlite
       writableTmpDirAsHomeHook
       zstd
     ];
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
index f9c19341d00b..d688fcefc611 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
@@ -55,6 +55,14 @@ pnpmConfigHook() {
 
     chmod -R +w "$STORE_PATH"
 
+    # Reconstruct the SQLite database from the SQL dump if needed.
+    # The fetch phase stores a text SQL dump instead of the binary db
+    # to ensure reproducibility across platforms.
+    if [ -f "$STORE_PATH/v11/index.db.sql" ] && [ ! -f "$STORE_PATH/v11/index.db" ]; then
+      sqlite3 "$STORE_PATH/v11/index.db" < "$STORE_PATH/v11/index.db.sql"
+      rm "$STORE_PATH/v11/index.db.sql"
+    fi
+
     pnpm config set store-dir "$STORE_PATH"
 
     # Prevent hard linking on file systems without clone support.
diff --git a/pkgs/build-support/node/fetch-pnpm-deps/serve.nix b/pkgs/build-support/node/fetch-pnpm-deps/serve.nix
index 46288e974660..0939267a822c 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/serve.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/serve.nix
@@ -2,6 +2,7 @@
   writeShellApplication,
   pnpm,
   pnpmDeps,
+  sqlite,
   zstd,
   lib,
 }:
@@ -11,6 +12,7 @@ writeShellApplication {
 
   runtimeInputs = [
     pnpm
+    sqlite
     zstd
   ];
 
@@ -35,6 +37,12 @@ writeShellApplication {
 
     chmod -R +w "$storePath"
 
+    # Reconstruct the SQLite database from the SQL dump if needed.
+    if [ -f "$storePath/v11/index.db.sql" ] && [ ! -f "$storePath/v11/index.db" ]; then
+      sqlite3 "$storePath/v11/index.db" < "$storePath/v11/index.db.sql"
+      rm "$storePath/v11/index.db.sql"
+    fi
+
     echo "Run 'pnpm install --store-dir \"$storePath\"' to install packages from this store."
 
     trap clean EXIT
