From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages: remove leftover conditionals for PG < 14
Date: Sun, 27 Sep 2026 17:00:08 +0000
Message-ID: <567562.patch.f2c41b63f4ab@nixpkgs.nixlore.dev>
In-Reply-To: <567562@nixpkgs.nixlore.dev>
References: <567562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567562/commits/f2c41b63f4ab368dfce1a8cbae21a125f3710b38
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/omnigres.nix      | 1 -
 pkgs/servers/sql/postgresql/ext/pg_graphql.nix    | 1 -
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix  | 5 -----
 pkgs/servers/sql/postgresql/ext/pg_partman.nix    | 1 -
 pkgs/servers/sql/postgresql/ext/plpgsql_check.nix | 1 -
 5 files changed, 9 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
index 082705f23b6c..09811364c753 100644
--- a/pkgs/servers/sql/postgresql/ext/omnigres.nix
+++ b/pkgs/servers/sql/postgresql/ext/omnigres.nix
@@ -110,6 +110,5 @@ postgresqlBuildExtension (finalAttrs: {
     maintainers = with lib.maintainers; [ mtrsk ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.asl20;
-    broken = lib.versionOlder postgresql.version "14";
   };
 })
diff --git a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
index 485e8ccb9947..eb515e44d915 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
@@ -34,6 +34,5 @@ buildPgrxExtension (finalAttrs: {
     homepage = "https://supabase.github.io/pg_graphql";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ julm ];
-    broken = lib.versionOlder postgresql.version "14";
   };
 })
diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index 6795b16692da..41fbb3caef9a 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -48,11 +48,6 @@ postgresqlBuildExtension {
     inherit (source) hash;
   };
 
-  postPatch = lib.optionalString (lib.versionOlder postgresql.version "14") ''
-    # https://github.com/ossc-db/pg_hint_plan/commit/e9e564ad59b8bd4a03e0f13b95b5122712e573e6
-    substituteInPlace Makefile --replace "LDFLAGS+=-Wl,--build-id" ""
-  '';
-
   enableUpdateScript = false;
 
   meta = {
diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
index 238ba0521aca..4f8c8db6961d 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_partman.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
@@ -23,6 +23,5 @@ postgresqlBuildExtension (finalAttrs: {
     maintainers = with lib.maintainers; [ ggpeti ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.postgresql;
-    broken = lib.versionOlder postgresql.version "14";
   };
 })
diff --git a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
index 8ab8db2905a0..8b4a98674410 100644
--- a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
+++ b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
@@ -29,6 +29,5 @@ postgresqlBuildExtension (finalAttrs: {
     platforms = postgresql.meta.platforms;
     license = lib.licenses.mit;
     maintainers = [ ];
-    broken = lib.versionOlder postgresql.version "14";
   };
 })
