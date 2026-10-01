From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.firefly-iii: Updated to actually test whether firefly-iii is up and running properly
Date: Thu, 01 Oct 2026 19:07:59 +0000
Message-ID: <569136.patch.738f22826d9a@nixpkgs.nixlore.dev>
In-Reply-To: <569136@nixpkgs.nixlore.dev>
References: <569136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569136/commits/738f22826d9a72b5d6fd4cac47a872ee7d367044
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93576f95c0747823eda6de707a87901925c6f3ff)
---
 nixos/tests/firefly-iii.nix | 59 ++++++++++++++++++++++++-------------
 1 file changed, 39 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/firefly-iii.nix b/nixos/tests/firefly-iii.nix
index 41baf49f7735..679ca304b617 100644
--- a/nixos/tests/firefly-iii.nix
+++ b/nixos/tests/firefly-iii.nix
@@ -12,7 +12,7 @@ in
   };
 
   nodes.fireflySqlite =
-    { config, ... }:
+    { ... }:
     {
       environment.etc = {
         "firefly-iii-appkey".text = app-key;
@@ -29,7 +29,7 @@ in
     };
 
   nodes.fireflyPostgresql =
-    { config, pkgs, ... }:
+    { pkgs, ... }:
     {
       environment.etc = {
         "firefly-iii-appkey".text = app-key;
@@ -67,7 +67,7 @@ in
     };
 
   nodes.fireflyMysql =
-    { config, pkgs, ... }:
+    { pkgs, ... }:
     {
       environment.etc = {
         "firefly-iii-appkey".text = app-key;
@@ -100,21 +100,40 @@ in
       };
     };
 
-  testScript = ''
-    fireflySqlite.wait_for_unit("phpfpm-firefly-iii.service")
-    fireflySqlite.wait_for_unit("nginx.service")
-    fireflySqlite.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
-    fireflySqlite.succeed("curl -fvvv -Ls http://localhost/v1/js/app.js")
-    fireflySqlite.succeed("systemctl start firefly-iii-cron.service")
-    fireflyPostgresql.wait_for_unit("phpfpm-firefly-iii.service")
-    fireflyPostgresql.wait_for_unit("nginx.service")
-    fireflyPostgresql.wait_for_unit("postgresql.target")
-    fireflyPostgresql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
-    fireflyPostgresql.succeed("systemctl start firefly-iii-cron.service")
-    fireflyMysql.wait_for_unit("phpfpm-firefly-iii.service")
-    fireflyMysql.wait_for_unit("nginx.service")
-    fireflyMysql.wait_for_unit("mysql.service")
-    fireflyMysql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
-    fireflyMysql.succeed("systemctl start firefly-iii-cron.service")
-  '';
+  testScript =
+    let
+      checkCron = node: ''
+        ${node}.succeed(
+            "curl -fsS -c /tmp/jar -b /tmp/jar -o /tmp/register.html http://localhost/register",
+            "grep -oP 'name=\"_token\" value=\"\\K[^\"]+' /tmp/register.html | tr -d '\\n' > /tmp/token",
+        )
+        redirect = ${node}.succeed(
+            "curl -fsS -c /tmp/jar -b /tmp/jar -o /dev/null -w '%{redirect_url}' http://localhost/register"
+            + " --data-urlencode _token@/tmp/token"
+            + " --data-urlencode email=test@example.com"
+            + " --data-urlencode password=TestTestTestTest1"
+            + " --data-urlencode password_confirmation=TestTestTestTest1"
+        )
+        # A failed registration redirects back to the form.
+        assert "register" not in redirect, f"registration failed, redirected to {redirect}"
+        ${node}.succeed("systemctl start firefly-iii-cron.service")
+      '';
+    in
+    ''
+      fireflySqlite.wait_for_unit("phpfpm-firefly-iii.service")
+      fireflySqlite.wait_for_unit("nginx.service")
+      fireflySqlite.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
+      fireflySqlite.succeed("curl -fvvv -Ls http://localhost/build/manifest.json")
+      ${checkCron "fireflySqlite"}
+      fireflyPostgresql.wait_for_unit("phpfpm-firefly-iii.service")
+      fireflyPostgresql.wait_for_unit("nginx.service")
+      fireflyPostgresql.wait_for_unit("postgresql.target")
+      fireflyPostgresql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
+      ${checkCron "fireflyPostgresql"}
+      fireflyMysql.wait_for_unit("phpfpm-firefly-iii.service")
+      fireflyMysql.wait_for_unit("nginx.service")
+      fireflyMysql.wait_for_unit("mysql.service")
+      fireflyMysql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
+      ${checkCron "fireflyMysql"}
+    '';
 }
