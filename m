From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/mediawiki: migrate to containers
Date: Fri, 14 Aug 2026 20:50:16 +0000
Message-ID: <552777.patch.9e15c84f5857@nixpkgs.nixlore.dev>
In-Reply-To: <552777@nixpkgs.nixlore.dev>
References: <552777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552777/commits/9e15c84f58571d270caa3dfc3d4898b9dacd0ee3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mediawiki.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/mediawiki.nix b/nixos/tests/mediawiki.nix
index fedae1675d7c..ed7831e6a58e 100644
--- a/nixos/tests/mediawiki.nix
+++ b/nixos/tests/mediawiki.nix
@@ -21,7 +21,7 @@ let
     t:
     runTest {
       imports = [
-        { nodes.machine.imports = [ shared ]; }
+        { containers.machine.imports = [ shared ]; }
         t
       ];
     };
@@ -29,7 +29,7 @@ in
 {
   mysql = makeTest {
     name = "mediawiki-mysql";
-    nodes.machine = {
+    containers.machine = {
       services.mediawiki.database.type = "mysql";
     };
     testScript = ''
@@ -44,7 +44,7 @@ in
 
   postgresql = makeTest {
     name = "mediawiki-postgres";
-    nodes.machine = {
+    containers.machine = {
       services.mediawiki.database.type = "postgres";
     };
     testScript = ''
@@ -59,7 +59,7 @@ in
 
   sqlite = makeTest {
     name = "mediawiki-sqlite";
-    nodes.machine = {
+    containers.machine = {
       services.mediawiki.database.type = "sqlite";
     };
     testScript = ''
@@ -74,29 +74,29 @@ in
 
   nohttpd = makeTest {
     name = "mediawiki-nohttpd";
-    nodes.machine = {
+    containers.machine = {
       services.mediawiki.webserver = "none";
     };
     testScript =
-      { nodes, ... }:
+      { containers, ... }:
       ''
         start_all()
         machine.wait_for_unit("phpfpm-mediawiki.service")
         env = (
           "SCRIPT_NAME=/index.php",
-          "SCRIPT_FILENAME=${nodes.machine.services.mediawiki.finalPackage}/share/mediawiki/index.php",
+          "SCRIPT_FILENAME=${containers.machine.services.mediawiki.finalPackage}/share/mediawiki/index.php",
           "REMOTE_ADDR=127.0.0.1",
           'QUERY_STRING=title=Main_Page',
           "REQUEST_METHOD=GET",
         );
-        page = machine.succeed(f"{' '.join(env)} ${lib.getExe nodes.machine.nixpkgs.pkgs.fcgi} -bind -connect ${nodes.machine.services.phpfpm.pools.mediawiki.socket}")
+        page = machine.succeed(f"{' '.join(env)} ${lib.getExe containers.machine.nixpkgs.pkgs.fcgi} -bind -connect ${containers.machine.services.phpfpm.pools.mediawiki.socket}")
         assert "MediaWiki has been installed" in page, f"no 'MediaWiki has been installed' in:\n{page}"
       '';
   };
 
   nginx = makeTest {
     name = "mediawiki-nginx";
-    nodes.machine = {
+    containers.machine = {
       services.mediawiki.webserver = "nginx";
     };
     testScript = ''
