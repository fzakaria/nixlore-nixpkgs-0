From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.tds_fdw: 2.0.4 -> 2.0.5
Date: Thu, 18 Sep 2025 08:04:31 +0000
Message-ID: <443971.patch.8814a115c1aa@nixpkgs.nixlore.dev>
In-Reply-To: <443971@nixpkgs.nixlore.dev>
References: <443971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443971/commits/8814a115c1aa7857bc7d23459d04be937eae80f2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/tds-fdw/tds_fdw/releases/tag/v2.0.5

Now supports PostgreSQL 18.
---
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
index f6a4ba6f9607..b223e6a4bdb4 100644
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
@@ -8,7 +8,7 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "tds_fdw";
-  version = "2.0.4";
+  version = "2.0.5";
 
   buildInputs = [ freetds ];
 
@@ -16,15 +16,10 @@ postgresqlBuildExtension (finalAttrs: {
     owner = "tds-fdw";
     repo = "tds_fdw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ruelOHueaHx1royLPvDM8Abd1rQD62R4KXgtHY9qqTw=";
+    hash = "sha256-4ecdErksaZ7SyCKzvSY5sD7rrKljq7BMn+gI9Yz49r0=";
   };
 
   meta = {
-    # PostgreSQL 18 support issue upstream: https://github.com/tds-fdw/tds_fdw/issues/384
-    # Check after next package update.
-    broken = lib.warnIf (
-      finalAttrs.version != "2.0.4"
-    ) "Is postgresql18Packages.tds_fdw still broken?" (lib.versionAtLeast postgresql.version "18");
     description = "PostgreSQL foreign data wrapper to connect to TDS databases (Sybase and Microsoft SQL Server)";
     homepage = "https://github.com/tds-fdw/tds_fdw";
     changelog = "https://github.com/tds-fdw/tds_fdw/releases/tag/v${finalAttrs.version}";
