From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/test/strichliste: init
Date: Wed, 15 Apr 2026 21:40:09 +0000
Message-ID: <510427.patch.cb2ea9b438f5@nixpkgs.nixlore.dev>
In-Reply-To: <510427@nixpkgs.nixlore.dev>
References: <510427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510427/commits/cb2ea9b438f525bfe779930aec9871cda12bd255
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix               |   1 +
 nixos/tests/web-apps/strichliste.nix    | 105 ++++++++++++++++++++++++
 pkgs/by-name/st/strichliste/package.nix |   4 +
 3 files changed, 110 insertions(+)
 create mode 100644 nixos/tests/web-apps/strichliste.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 929e8362e8f3..f50038332973 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1519,6 +1519,7 @@ in
   step-ca = handleTestOn [ "x86_64-linux" ] ./step-ca.nix { };
   stirling-pdf-desktop = runTest ./stirling-pdf-desktop.nix;
   stratis = handleTest ./stratis { };
+  strichliste = runTest ./web-apps/strichliste.nix;
   strongswan-swanctl = runTest ./strongswan-swanctl.nix;
   stub-ld = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stub-ld.nix { };
   stunnel = import ./stunnel.nix { inherit runTest; };
diff --git a/nixos/tests/web-apps/strichliste.nix b/nixos/tests/web-apps/strichliste.nix
new file mode 100644
index 000000000000..9d64c113f0c2
--- /dev/null
+++ b/nixos/tests/web-apps/strichliste.nix
@@ -0,0 +1,105 @@
+{
+  pkgs,
+  ...
+}:
+
+{
+  name = "strichliste";
+  meta.maintainers = pkgs.strichliste.meta.maintainers;
+
+  nodes = {
+    server =
+      { config, ... }:
+      {
+        networking.extraHosts = ''
+          127.0.0.1 strichliste.local
+        '';
+
+        environment.systemPackages = with pkgs; [ httpie ];
+
+        time.timeZone = "Europe/Berlin";
+
+        services.strichliste = {
+          enable = true;
+          domain = "strichliste.local";
+          environmentFiles = [
+            (pkgs.writeText "strichliste-secret.env" ''
+              APP_SECRET=changemechangemechangeme
+            '')
+          ];
+          settings = {
+            i18n = {
+              currency = {
+                alpha3 = "EUR";
+                name = "Euro";
+                symbol = "€";
+              };
+            };
+          };
+        };
+      };
+  };
+
+  testScript =
+    {
+      nodes,
+      ...
+    }:
+    # python
+    ''
+      import json
+
+      start_all()
+
+      def get_users():
+        response = machine.succeed("http --check-status http://strichliste.local/api/user")
+        users = json.loads(response)["users"]
+        return users
+
+      def get_user(uid: int):
+        response = machine.succeed(f"http --check-status http://strichliste.local/api/user/{uid}")
+        user = json.loads(response)["user"]
+        return user
+
+      def test():
+        with subtest("Check empty user list"):
+          users = get_users()
+          t.assertEqual(len(users), 0, "Strichliste must not have users.")
+
+        with subtest("Create user"):
+          machine.succeed("http --check-status post http://strichliste.local/api/user name=Alice")
+          users = get_users()
+          t.assertEqual(len(users), 1, "Strichliste must have exactly one user.")
+
+        with subtest("Retrieve user details"):
+          user = get_user(1)
+          t.assertEqual(user["name"], "Alice", "Created user must be named Alice")
+          t.assertEqual(user["balance"], 0, "New users should have a balance of 0")
+
+        with subtest("Deposit money"):
+          machine.succeed("http --check-status post http://strichliste.local/api/user/1/transaction amount=500")
+          user = get_user(1)
+          t.assertEqual(user["balance"], 500, "Balance must be 500 after depositing 500")
+
+        with subtest("Dispense money"):
+          machine.succeed("http --check-status post http://strichliste.local/api/user/1/transaction amount=-1000")
+          user = get_user(1)
+          t.assertEqual(user["balance"], -500, "Balance must be -500 after dispensing 1000")
+
+        with subtest("Undo transaction"):
+          response = machine.succeed("http --check-status post http://strichliste.local/api/user/1/transaction amount=7500")
+          transaction = json.loads(response)["transaction"]
+          machine.succeed(f"http --check-status delete http://strichliste.local/api/user/1/transaction/{transaction['id']}")
+
+      server.wait_for_unit("phpfpm-strichliste.service")
+
+      # frontend
+      server.wait_until_succeeds("http --check-status http://strichliste.local/ | grep -q '<title>Strichliste</title>'")
+
+      # backend
+      server.wait_until_succeeds("http --check-status http://strichliste.local/api/settings")
+
+      # sqlite
+      test()
+    '';
+}
diff --git a/pkgs/by-name/st/strichliste/package.nix b/pkgs/by-name/st/strichliste/package.nix
index c71a7a9b0840..d26d2dfef174 100644
--- a/pkgs/by-name/st/strichliste/package.nix
+++ b/pkgs/by-name/st/strichliste/package.nix
@@ -4,6 +4,7 @@
   lib,
   pkgs,
   php ? pkgs.php85,
+  nixosTests,
 }:
 
 php.buildComposerProject2 (finalAttrs: {
@@ -38,6 +39,9 @@ php.buildComposerProject2 (finalAttrs: {
       inherit (finalAttrs) meta;
     };
     phpPackage = php;
+    tests = {
+      inherit (nixosTests) strichliste;
+    };
   };
 
   meta = {
