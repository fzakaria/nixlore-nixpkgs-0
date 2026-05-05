From: "Daniel Beecham" <daniel@beecham.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pg_textsearch: init at 1.1.0
Date: Tue, 05 May 2026 12:54:57 +0000
Message-ID: <516852.patch.45db73692b69@nixpkgs.nixlore.dev>
In-Reply-To: <516852@nixpkgs.nixlore.dev>
References: <516852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516852/commits/45db73692b69bcf74049111646d5312d78c69f19
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/ext/pg_textsearch.nix      | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_textsearch.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
new file mode 100644
index 000000000000..53d22f6d06d6
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
@@ -0,0 +1,51 @@
+{
+  fetchFromGitHub,
+  lib,
+  postgresql,
+  postgresqlBuildExtension,
+  postgresqlTestExtension,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "pg_textsearch";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "timescale";
+    repo = "pg_textsearch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zZctWEJVItzJBke46J4CgvOAGDLmOZbCeUThkrnaPug";
+  };
+
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    postgresqlExtraSettings = ''
+      shared_preload_libraries='pg_textsearch'
+    '';
+    sql = ''
+      CREATE EXTENSION IF NOT EXISTS pg_textsearch;
+      CREATE TABLE documents (content text);
+      INSERT INTO documents VALUES
+        ('NixOS provides declarative configuration and reproducible system builds with the Nix package manager'),
+        ('Nix was originally developed by Eelco Dolstra'),
+        ('PostgreSQL is a powerful, open source object-relational database system');
+      CREATE INDEX documents_content_bm25_idx ON documents USING bm25(content) WITH (text_config='english');
+    '';
+    asserts = [
+      {
+        query = "SELECT count(*) FROM documents ORDER BY content <@> 'nix' LIMIT 10";
+        expected = "2";
+        description = "BM25 index can be queried successfully.";
+      }
+    ];
+  };
+
+  meta = {
+    description = "BM25 relevance-ranked full-text search";
+    homepage = "https://github.com/timescale/pg_textsearch";
+    license = lib.licenses.postgresql;
+    platforms = postgresql.meta.platforms;
+    maintainers = with lib.maintainers; [ dbe ];
+    broken = lib.versionOlder postgresql.version "17";
+  };
+})
