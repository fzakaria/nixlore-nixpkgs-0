From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.hitch: migrate to runTest
Date: Sun, 23 Aug 2026 04:54:29 +0000
Message-ID: <555615.patch.eb7be27a87cd@nixpkgs.nixlore.dev>
In-Reply-To: <555615@nixpkgs.nixlore.dev>
References: <555615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555615/commits/eb7be27a87cd3ab8026362d33130b9c8a53fd72b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix     |  2 +-
 nixos/tests/hitch/default.nix | 62 +++++++++++++++++------------------
 2 files changed, 31 insertions(+), 33 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 077989af66f8..371bca2dca9e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -799,7 +799,7 @@ in
     systemdStage1 = true;
   };
   hister = runTest ./hister.nix;
-  hitch = handleTest ./hitch { };
+  hitch = runTest ./hitch;
   hledger-web = runTest ./hledger-web.nix;
   hockeypuck = runTest ./hockeypuck.nix;
   holo-daemon-modular-service = runTest ./holo-daemon-modular.nix;
diff --git a/nixos/tests/hitch/default.nix b/nixos/tests/hitch/default.nix
index 9d0386dac3d5..36d8d519584c 100644
--- a/nixos/tests/hitch/default.nix
+++ b/nixos/tests/hitch/default.nix
@@ -1,36 +1,34 @@
-import ../make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "hitch";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ jflanglois ];
-    };
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        environment.systemPackages = [ pkgs.curl ];
-        services.hitch = {
-          enable = true;
-          backend = "[127.0.0.1]:80";
-          pem-files = [
-            ./example.pem
-          ];
-        };
+{ pkgs, ... }:
+{
+  name = "hitch";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ jflanglois ];
+  };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.curl ];
+      services.hitch = {
+        enable = true;
+        backend = "[127.0.0.1]:80";
+        pem-files = [
+          ./example.pem
+        ];
+      };
 
-        services.httpd = {
-          enable = true;
-          virtualHosts.localhost.documentRoot = ./example;
-          adminAddr = "noone@testing.nowhere";
-        };
+      services.httpd = {
+        enable = true;
+        virtualHosts.localhost.documentRoot = ./example;
+        adminAddr = "noone@testing.nowhere";
       };
+    };
 
-    testScript = ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_unit("hitch.service")
-      machine.wait_for_open_port(443)
-      assert "We are all good!" in machine.succeed("curl -fk https://localhost:443/index.txt")
-    '';
-  }
-)
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("hitch.service")
+    machine.wait_for_open_port(443)
+    assert "We are all good!" in machine.succeed("curl -fk https://localhost:443/index.txt")
+  '';
+}
