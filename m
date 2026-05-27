From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/strichliste: migrate to nspawn container
Date: Wed, 27 May 2026 18:33:26 +0000
Message-ID: <524950.patch.1f56fbcf9c7e@nixpkgs.nixlore.dev>
In-Reply-To: <524950@nixpkgs.nixlore.dev>
References: <524950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524950/commits/1f56fbcf9c7ee5af57804778a4f44f9393f1a41e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/strichliste.nix | 72 ++++++++++++++--------------
 1 file changed, 35 insertions(+), 37 deletions(-)

diff --git a/nixos/tests/web-apps/strichliste.nix b/nixos/tests/web-apps/strichliste.nix
index 36c3617af50e..71ff7fa20479 100644
--- a/nixos/tests/web-apps/strichliste.nix
+++ b/nixos/tests/web-apps/strichliste.nix
@@ -7,38 +7,36 @@
   name = "strichliste";
   meta.maintainers = pkgs.strichliste.meta.maintainers;
 
-  nodes = {
-    server =
-      { config, ... }:
-      {
-        networking.extraHosts = ''
-          127.0.0.1 strichliste.local
-        '';
-
-        environment.systemPackages = with pkgs; [ httpie ];
-
-        time.timeZone = "Europe/Berlin";
-
-        services.strichliste = {
-          enable = true;
-          domain = "strichliste.local";
-          environmentFiles = [
-            (pkgs.writeText "strichliste-secret.env" ''
-              APP_SECRET=changemechangemechangeme
-            '')
-          ];
-          settings = {
-            i18n = {
-              currency = {
-                alpha3 = "EUR";
-                name = "Euro";
-                symbol = "€";
-              };
+  containers.server =
+    { config, ... }:
+    {
+      networking.extraHosts = ''
+        127.0.0.1 strichliste.local
+      '';
+
+      environment.systemPackages = with pkgs; [ httpie ];
+
+      time.timeZone = "Europe/Berlin";
+
+      services.strichliste = {
+        enable = true;
+        domain = "strichliste.local";
+        environmentFiles = [
+          (pkgs.writeText "strichliste-secret.env" ''
+            APP_SECRET=changemechangemechangeme
+          '')
+        ];
+        settings = {
+          i18n = {
+            currency = {
+              alpha3 = "EUR";
+              name = "Euro";
+              symbol = "€";
             };
           };
         };
       };
-  };
+    };
 
   testScript =
     {
@@ -52,12 +50,12 @@
       start_all()
 
       def get_users():
-        response = server.succeed("http --check-status http://strichliste.local/api/user")
+        response = server.succeed("http --ignore-stdin --check-status http://strichliste.local/api/user")
         users = json.loads(response)["users"]
         return users
 
       def get_user(uid: int):
-        response = server.succeed(f"http --check-status http://strichliste.local/api/user/{uid}")
+        response = server.succeed(f"http --ignore-stdin --check-status http://strichliste.local/api/user/{uid}")
         user = json.loads(response)["user"]
         return user
 
@@ -67,7 +65,7 @@
           t.assertEqual(len(users), 0, "Strichliste must not have users.")
 
         with subtest("Create user"):
-          server.succeed("http --check-status post http://strichliste.local/api/user name=Alice")
+          server.succeed("http --ignore-stdin --check-status post http://strichliste.local/api/user name=Alice")
           users = get_users()
           t.assertEqual(len(users), 1, "Strichliste must have exactly one user.")
 
@@ -77,27 +75,27 @@
           t.assertEqual(user["balance"], 0, "New users should have a balance of 0")
 
         with subtest("Deposit money"):
-          server.succeed("http --check-status post http://strichliste.local/api/user/1/transaction amount=500")
+          server.succeed("http --ignore-stdin --check-status post http://strichliste.local/api/user/1/transaction amount=500")
           user = get_user(1)
           t.assertEqual(user["balance"], 500, "Balance must be 500 after depositing 500")
 
         with subtest("Dispense money"):
-          server.succeed("http --check-status post http://strichliste.local/api/user/1/transaction amount=-1000")
+          server.succeed("http --ignore-stdin --check-status post http://strichliste.local/api/user/1/transaction amount=-1000")
           user = get_user(1)
           t.assertEqual(user["balance"], -500, "Balance must be -500 after dispensing 1000")
 
         with subtest("Undo transaction"):
-          response = server.succeed("http --check-status post http://strichliste.local/api/user/1/transaction amount=7500")
+          response = server.succeed("http --ignore-stdin --check-status post http://strichliste.local/api/user/1/transaction amount=7500")
           transaction = json.loads(response)["transaction"]
-          server.succeed(f"http --check-status delete http://strichliste.local/api/user/1/transaction/{transaction['id']}")
+          server.succeed(f"http --ignore-stdin --check-status delete http://strichliste.local/api/user/1/transaction/{transaction['id']}")
 
       server.wait_for_unit("phpfpm-strichliste.service")
 
       # frontend
-      server.wait_until_succeeds("http --check-status http://strichliste.local/ | grep -q '<title>Strichliste</title>'")
+      server.wait_until_succeeds("http --ignore-stdin --check-status http://strichliste.local/ | grep -q '<title>Strichliste</title>'")
 
       # backend
-      server.wait_until_succeeds("http --check-status http://strichliste.local/api/settings")
+      server.wait_until_succeeds("http --ignore-stdin --check-status http://strichliste.local/api/settings")
 
       # sqlite
       test()
