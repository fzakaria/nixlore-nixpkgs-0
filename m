From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.wakapi: migrate to systemd-nspawn
Date: Mon, 22 Jun 2026 09:20:07 +0000
Message-ID: <534189.patch.9c4e9df4a527@nixpkgs.nixlore.dev>
In-Reply-To: <534189@nixpkgs.nixlore.dev>
References: <534189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534189/commits/9c4e9df4a5277a1be79330b46b5a696abdb45eb7
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wakapi.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/wakapi.nix b/nixos/tests/wakapi.nix
index 5d30bde150d5..5b90a9c0a710 100644
--- a/nixos/tests/wakapi.nix
+++ b/nixos/tests/wakapi.nix
@@ -2,8 +2,8 @@
 {
   name = "Wakapi";
 
-  nodes = {
-    wakapiPsql =
+  containers = {
+    psql =
       { pkgs, ... }:
       {
         services.wakapi = {
@@ -32,7 +32,7 @@
         };
       };
 
-    wakapiSqlite =
+    sqlite =
       { pkgs, ... }:
       {
         services.wakapi = {
@@ -61,16 +61,16 @@
   # catch very basic mistakes in the module.
   testScript = ''
     with subtest("Test Wakapi with postgresql backend"):
-      wakapiPsql.start()
-      wakapiPsql.wait_for_unit("wakapi.service")
-      wakapiPsql.wait_for_open_port(3000)
-      wakapiPsql.succeed("curl --fail http://localhost:3000")
+      psql.start()
+      psql.wait_for_unit("wakapi.service")
+      psql.wait_for_open_port(3000)
+      psql.succeed("curl --fail http://localhost:3000")
 
     with subtest("Test Wakapi with sqlite3 backend"):
-      wakapiSqlite.start()
-      wakapiSqlite.wait_for_unit("wakapi.service")
-      wakapiSqlite.wait_for_open_port(3001)
-      wakapiSqlite.succeed("curl --fail http://localhost:3001")
+      sqlite.start()
+      sqlite.wait_for_unit("wakapi.service")
+      sqlite.wait_for_open_port(3001)
+      sqlite.succeed("curl --fail http://localhost:3001")
   '';
 
   meta.maintainers = [ lib.maintainers.NotAShelf ];
