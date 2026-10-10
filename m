From: "maxbronnikov10" <bronnikovmr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] postgresqlPackages.pg_local_cache: add test and mark broken on postgresql_19
Date: Sat, 10 Oct 2026 00:06:42 +0000
Message-ID: <572290.patch.e903dcb06d3d@nixpkgs.nixlore.dev>
In-Reply-To: <572290@nixpkgs.nixlore.dev>
References: <572290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572290/commits/e903dcb06d3d441508cad7f1a850fc6fdd8d0b3b
X-GitHub-Login: maxbronnikov10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4)
---
 .../sql/postgresql/ext/pg_local_cache.nix     | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix b/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix
index 25f78ae06667..9307e5ef76fe 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix
@@ -4,6 +4,7 @@
   openssl,
   postgresql,
   postgresqlBuildExtension,
+  postgresqlTestExtension,
 }:
 
 postgresqlBuildExtension (finalAttrs: {
@@ -19,6 +20,57 @@ postgresqlBuildExtension (finalAttrs: {
 
   buildInputs = [ openssl ];
 
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    postgresqlExtraSettings = ''
+      shared_preload_libraries = 'pg_local_cache'
+      pg_local_cache.database = 'test_db'
+      pg_local_cache.port = 0
+      pg_local_cache.memory_budget_mb = 64
+    '';
+    sql = ''
+      CREATE ROLE local_cache_worker LOGIN NOINHERIT NOSUPERUSER
+        NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
+      CREATE EXTENSION pg_local_cache;
+      GRANT CONNECT ON DATABASE test_db TO local_cache_worker;
+      GRANT USAGE ON SCHEMA local_cache TO local_cache_worker;
+      GRANT SELECT ON TABLE local_cache.mapping TO local_cache_worker;
+
+      CREATE TABLE items (
+        id bigint PRIMARY KEY,
+        val text NOT NULL
+      );
+      INSERT INTO items VALUES (1, 'initial');
+
+      SELECT local_cache.attach_table('public.items'::regclass, false, 'items');
+      UPDATE items SET val = 'updated' WHERE id = 1;
+      SELECT local_cache.reconcile_table('public.items'::regclass);
+      SELECT local_cache.invalidate('items');
+    '';
+    asserts = [
+      {
+        query = "SELECT (local_cache.health() ->> 'ready')::boolean";
+        expected = "true";
+        description = "extension reports ready state";
+      }
+      {
+        query = "SELECT count(*) FROM local_cache.mapping WHERE namespace = 'items'";
+        expected = "1";
+        description = "attached table is registered in local_cache.mapping";
+      }
+      {
+        query = "SELECT (local_cache.stats() ->> 'invalidations')::bigint >= 1";
+        expected = "true";
+        description = "invalidation counter increments";
+      }
+      {
+        query = "SELECT val FROM items WHERE id = 1";
+        expected = "'updated'";
+        description = "attached table updates succeed";
+      }
+    ];
+  };
+
   meta = {
     description = "Transaction-aware PostgreSQL primary-key row cache served over RESP";
     homepage = "https://github.com/profundium/pg_local_cache";
@@ -26,5 +78,8 @@ postgresqlBuildExtension (finalAttrs: {
     maintainers = with lib.maintainers; [ maxbronnikov10 ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.mit;
+    broken =
+      lib.warnIf (finalAttrs.version != "3.1.0") "Is postgresql19Packages.pg_local_cache still broken?"
+        (lib.versionAtLeast postgresql.version "19");
   };
 })
