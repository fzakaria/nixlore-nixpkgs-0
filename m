From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.libversion: rename from `postgresqlPackages.pg_libversion`
Date: Wed, 12 Aug 2026 06:11:16 +0000
Message-ID: <551753.patch.106726af02d6@nixpkgs.nixlore.dev>
In-Reply-To: <551753@nixpkgs.nixlore.dev>
References: <551753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551753/commits/106726af02d6d06003752b29b93090e4854d5068
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src: https://repology.org/project/pgsql%3Apg-libversion/report
---
 pkgs/servers/sql/postgresql/ext.nix           |  1 +
 .../servers/sql/postgresql/ext/libversion.nix | 39 +++++++++++++++++++
 .../sql/postgresql/ext/pg_libversion.nix      | 39 -------------------
 3 files changed, 40 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/servers/sql/postgresql/ext/libversion.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_libversion.nix

diff --git a/pkgs/servers/sql/postgresql/ext.nix b/pkgs/servers/sql/postgresql/ext.nix
index bbfd54fb60b6..a2591f0dae5d 100644
--- a/pkgs/servers/sql/postgresql/ext.nix
+++ b/pkgs/servers/sql/postgresql/ext.nix
@@ -23,6 +23,7 @@ in
 // lib.optionalAttrs config.allowAliases {
   cstore_fdw = throw "PostgreSQL extension `cstore_fdw` has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   pg_embedding = throw "PostgreSQL extension `pg_embedding` has been removed since the project has been abandoned. Upstream's recommendation is to use pgvector instead (https://neon.tech/docs/extensions/pg_embedding#migrate-from-pg_embedding-to-pgvector)";
+  pg_libversion = throw "PostgreSQL extension `pg_embedding` has been renamed to `libversion` due to Upstream's recommendation (https://repology.org/project/pgsql%3Apg-libversion/report)"; # Added 2026-06-12
   pgvecto-rs = throw "PostgreSQL extension `pgvecto-rs` has been removed since the project has been abandoned. Upstream's recommendation is to use vectorchord instead (https://docs.vectorchord.ai/vectorchord/admin/migration.html#from-pgvecto-rs) "; # Added 2026-03-13
   plv8 = throw "PostgreSQL extension `plv8` has been removed due to depending on the insecure NodeJS 20"; # Added 2026-06-13
 }
diff --git a/pkgs/servers/sql/postgresql/ext/libversion.nix b/pkgs/servers/sql/postgresql/ext/libversion.nix
new file mode 100644
index 000000000000..e522add069e2
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/libversion.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  libversion,
+  pkg-config,
+  postgresql,
+  postgresqlBuildExtension,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "libversion";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "repology";
+    repo = "postgresql-libversion";
+    tag = finalAttrs.version;
+    hash = "sha256-3nqXaBwPRUSo6wUY5YMjJ/nFFKmhgP1zFKapD+RqSDw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libversion
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "PostgreSQL extension with support for version string comparison";
+    homepage = "https://github.com/repology/postgresql-libversion";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+    platforms = postgresql.meta.platforms;
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/ext/pg_libversion.nix b/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
deleted file mode 100644
index dcdf0284b122..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  fetchFromGitHub,
-  gitUpdater,
-  lib,
-  libversion,
-  pkg-config,
-  postgresql,
-  postgresqlBuildExtension,
-}:
-
-postgresqlBuildExtension (finalAttrs: {
-  pname = "pg_libversion";
-  version = "2.0.1";
-
-  src = fetchFromGitHub {
-    owner = "repology";
-    repo = "postgresql-libversion";
-    tag = finalAttrs.version;
-    hash = "sha256-3nqXaBwPRUSo6wUY5YMjJ/nFFKmhgP1zFKapD+RqSDw=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    libversion
-  ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "PostgreSQL extension with support for version string comparison";
-    homepage = "https://github.com/repology/postgresql-libversion";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jopejoe1 ];
-    platforms = postgresql.meta.platforms;
-  };
-})
