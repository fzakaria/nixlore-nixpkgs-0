From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_bigm: 1.2-20240606 -> 1.2-20250903
Date: Tue, 02 Sep 2025 16:38:01 +0000
Message-ID: <439620.patch.8f39a9831ab5@nixpkgs.nixlore.dev>
In-Reply-To: <439620@nixpkgs.nixlore.dev>
References: <439620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439620/commits/8f39a9831ab5cd9d60827b7853f5429b6b49ef13
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/pgbigm/pg_bigm/releases/tag/v1.2-20250903
---
 pkgs/servers/sql/postgresql/ext/pg_bigm.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
index f4ed12e2f902..1cf6ea0a1547 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
@@ -7,23 +7,18 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_bigm";
-  version = "1.2-20240606";
+  version = "1.2-20250903";
 
   src = fetchFromGitHub {
     owner = "pgbigm";
     repo = "pg_bigm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Uy1DmGZR4WdtRUvNdZ5b9zBHJUb9idcEzW20rkreBs=";
+    hash = "sha256-8V+sGebagYxXW1o2k2cNlGG4cFOObdRAvqCXKyR95hI=";
   };
 
   makeFlags = [ "USE_PGXS=1" ];
 
   meta = {
-    # PostgreSQL 18 support issue upstream: https://github.com/pgbigm/pg_bigm/issues/28
-    # Check after next package update.
-    broken = lib.warnIf (
-      finalAttrs.version != "1.2-20240606"
-    ) "Is postgresql18Packages.pg_bigm still broken?" (lib.versionAtLeast postgresql.version "18");
     description = "Text similarity measurement and index searching based on bigrams";
     homepage = "https://pgbigm.osdn.jp/";
     maintainers = [ ];
