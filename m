From: "Daniel Beecham" <daniel@beecham.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_textsearch: mark broken on PostgreSQL 19
Date: Fri, 23 Oct 2026 15:11:15 +0000
Message-ID: <577914.patch.4797d0455a3b@nixpkgs.nixlore.dev>
In-Reply-To: <577914@nixpkgs.nixlore.dev>
References: <577914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577914/commits/4797d0455a3b6af24135d7efc36c5b072cdf1470
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pg_textsearch currently does not build against PostgreSQL 19 beta 4 due
to use of undeclared identifier INT_MAX. This is expected to be fixed
upstream, at which point this change will be reverted.
---
 pkgs/servers/sql/postgresql/ext/pg_textsearch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
index f2ca30780c03..1473a17fbe33 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
@@ -47,6 +47,6 @@ postgresqlBuildExtension (finalAttrs: {
     license = lib.licenses.postgresql;
     platforms = postgresql.meta.platforms;
     maintainers = with lib.maintainers; [ dbe ];
-    broken = lib.versionOlder postgresql.version "17";
+    broken = lib.versionOlder postgresql.version "17" || lib.versionAtLeast postgresql.version "19";
   };
 })
