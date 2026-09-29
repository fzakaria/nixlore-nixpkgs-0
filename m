From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.kanidm: test entry management
Date: Tue, 29 Sep 2026 08:44:11 +0000
Message-ID: <568179.patch.cb9419cc4407@nixpkgs.nixlore.dev>
In-Reply-To: <568179@nixpkgs.nixlore.dev>
References: <568179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568179/commits/cb9419cc440706f58f9d9b718314c04b10074f14
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kanidm.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index 3eaa6d0ab5bf..53c65e2df715 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -31,6 +31,25 @@ in
         package = kanidmPackage;
         server = {
           enable = true;
+
+          entryManagement.migrations = {
+            "00-base" = {
+              id = "a2b58e97-0aaf-4b04-a4e4-7984616fe1df";
+              assertions = [
+                {
+                  state = "present";
+                  id = "0ee875bd-408d-4ff9-85ca-c162f262493d";
+                  class = [
+                    "person"
+                    "account"
+                  ];
+                  name = "migration_user";
+                  displayname = "Migration User";
+                }
+              ];
+            };
+          };
+
           settings = {
             origin = "https://${serverDomain}";
             domain = serverDomain;
@@ -119,6 +138,10 @@ in
           client.send_chars(f"{idm_admin_password}\n")
           client.wait_until_tty_matches("1", "Login Success for idm_admin")
 
+      with subtest("Test entry management migration"):
+          output = client.succeed("kanidm person get migration_user")
+          assert "No matching entries" not in output, "The migration user was not created"
+
       with subtest("Test unixd connection"):
           client.wait_for_unit("kanidm-unixd.service")
           client.wait_for_file("/run/kanidm-unixd/sock")
