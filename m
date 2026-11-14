From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.tds_fdw: fix build with PostgreSQL 19
Date: Sat, 14 Nov 2026 14:55:12 +0000
Message-ID: <588215.patch.5a4e13a2f99f@nixpkgs.nixlore.dev>
In-Reply-To: <588215@nixpkgs.nixlore.dev>
References: <588215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588215/commits/5a4e13a2f99fc1625b194267b2100e43889e7043
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
index b223e6a4bdb4..40e54985b989 100644
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch2,
   freetds,
   lib,
   postgresql,
@@ -19,6 +20,15 @@ postgresqlBuildExtension (finalAttrs: {
     hash = "sha256-4ecdErksaZ7SyCKzvSY5sD7rrKljq7BMn+gI9Yz49r0=";
   };
 
+  patches = [
+    # Fix build with PostgreSQL 19
+    # https://github.com/tds-fdw/tds_fdw/pull/422
+    (fetchpatch2 {
+      url = "https://github.com/tds-fdw/tds_fdw/commit/5b8078ca8ce2007a0e4cc7eaa6ab254e335a00fa.patch";
+      hash = "sha256-lqNfFjSdy8ZejyeRzyBMW8IuGHY5ShRvZfkdNDu6Rhw=";
+    })
+  ];
+
   meta = {
     description = "PostgreSQL foreign data wrapper to connect to TDS databases (Sybase and Microsoft SQL Server)";
     homepage = "https://github.com/tds-fdw/tds_fdw";
