From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/hedgedoc: migrate to nspawn containers
Date: Fri, 19 Jun 2026 00:29:34 +0000
Message-ID: <533151.patch.48078724750d@nixpkgs.nixlore.dev>
In-Reply-To: <533151@nixpkgs.nixlore.dev>
References: <533151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533151/commits/48078724750d2dc69bd939078b2b4670a1d05818
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 017b295d806114e147b3f6d36f032a4d789e9f2d)
---
 nixos/tests/hedgedoc.nix | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/hedgedoc.nix b/nixos/tests/hedgedoc.nix
index 75a81e69b61c..b8701d866bdf 100644
--- a/nixos/tests/hedgedoc.nix
+++ b/nixos/tests/hedgedoc.nix
@@ -1,16 +1,16 @@
-{ pkgs, lib, ... }:
+{ pkgs, ... }:
 {
   name = "hedgedoc";
 
   meta.maintainers = [ ];
-  nodes = {
-    hedgedocSqlite =
+  containers = {
+    sqlite =
       { ... }:
       {
         services.hedgedoc.enable = true;
       };
 
-    hedgedocPostgresWithTCPSocket =
+    pgsqltcp =
       { ... }:
       {
         systemd.services.hedgedoc.after = [ "postgresql.target" ];
@@ -44,7 +44,7 @@
         };
       };
 
-    hedgedocPostgresWithUNIXSocket =
+    pgsqluds =
       { ... }:
       {
         systemd.services.hedgedoc.after = [ "postgresql.target" ];
@@ -78,22 +78,22 @@
     start_all()
 
     with subtest("HedgeDoc sqlite"):
-        hedgedocSqlite.wait_for_unit("hedgedoc.service")
-        hedgedocSqlite.wait_for_open_port(3000)
-        hedgedocSqlite.wait_until_succeeds("curl -sSf http://localhost:3000/new")
+        sqlite.wait_for_unit("hedgedoc.service")
+        sqlite.wait_for_open_port(3000)
+        sqlite.wait_until_succeeds("curl -sSf http://localhost:3000/new")
 
     with subtest("HedgeDoc postgres with TCP socket"):
-        hedgedocPostgresWithTCPSocket.wait_for_unit("postgresql.target")
-        hedgedocPostgresWithTCPSocket.wait_for_unit("hedgedoc.service")
-        hedgedocPostgresWithTCPSocket.wait_for_open_port(5432)
-        hedgedocPostgresWithTCPSocket.wait_for_open_port(3000)
-        hedgedocPostgresWithTCPSocket.wait_until_succeeds("curl -sSf http://localhost:3000/new")
+        pgsqltcp.wait_for_unit("postgresql.target")
+        pgsqltcp.wait_for_unit("hedgedoc.service")
+        pgsqltcp.wait_for_open_port(5432)
+        pgsqltcp.wait_for_open_port(3000)
+        pgsqltcp.wait_until_succeeds("curl -sSf http://localhost:3000/new")
 
     with subtest("HedgeDoc postgres with UNIX socket"):
-        hedgedocPostgresWithUNIXSocket.wait_for_unit("postgresql.target")
-        hedgedocPostgresWithUNIXSocket.wait_for_unit("hedgedoc.service")
-        hedgedocPostgresWithUNIXSocket.wait_for_open_port(5432)
-        hedgedocPostgresWithUNIXSocket.wait_for_open_port(3000)
-        hedgedocPostgresWithUNIXSocket.wait_until_succeeds("curl -sSf http://localhost:3000/new")
+        pgsqluds.wait_for_unit("postgresql.target")
+        pgsqluds.wait_for_unit("hedgedoc.service")
+        pgsqluds.wait_for_open_port(5432)
+        pgsqluds.wait_for_open_port(3000)
+        pgsqluds.wait_until_succeeds("curl -sSf http://localhost:3000/new")
   '';
 }
