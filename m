From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgresqlPackages: remove outdated broken conditions
Date: Thu, 04 Sep 2025 08:17:32 +0000
Message-ID: <440087.patch.01dde1fe6be0@nixpkgs.nixlore.dev>
In-Reply-To: <440087@nixpkgs.nixlore.dev>
References: <440087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440087/commits/01dde1fe6be0ba297dfacdf1fd625f074deee976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"older than v13" is not important anymore, we don't package v12.
---
 pkgs/servers/sql/postgresql/ext/pg_ivm.nix    | 15 ++++++---------
 pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix |  1 -
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_ivm.nix b/pkgs/servers/sql/postgresql/ext/pg_ivm.nix
index 1c57b2502482..4fcb9c38dc4b 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_ivm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_ivm.nix
@@ -23,14 +23,11 @@ postgresqlBuildExtension (finalAttrs: {
     maintainers = with lib.maintainers; [ ivan ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.postgresql;
-    broken =
-      lib.versionOlder postgresql.version "13"
-      ||
-        # PostgreSQL 18 support issue upstream: https://github.com/sraoss/pg_ivm/issues/133
-        # Note: already fixed on `main` branch.
-        # Check after next package update.
-        lib.warnIf (finalAttrs.version != "1.11") "Is postgresql18Packages.pg_ivm still broken?" (
-          lib.versionAtLeast postgresql.version "18"
-        );
+    # PostgreSQL 18 support issue upstream: https://github.com/sraoss/pg_ivm/issues/133
+    # Note: already fixed on `main` branch.
+    # Check after next package update.
+    broken = lib.warnIf (finalAttrs.version != "1.11") "Is postgresql18Packages.pg_ivm still broken?" (
+      lib.versionAtLeast postgresql.version "18"
+    );
   };
 })
diff --git a/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix b/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
index e648a5a65750..3eef7dbefa06 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
@@ -23,6 +23,5 @@ postgresqlBuildExtension (finalAttrs: {
     maintainers = with lib.maintainers; [ gaelreyrol ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.mpl20;
-    broken = lib.versionOlder postgresql.version "13";
   };
 })
