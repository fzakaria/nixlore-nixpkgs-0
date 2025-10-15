From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tinyproxy: support multiple listen addresses
Date: Wed, 15 Oct 2025 12:13:04 +0000
Message-ID: <452235.patch.29eeda54649c@nixpkgs.nixlore.dev>
In-Reply-To: <452235@nixpkgs.nixlore.dev>
References: <452235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452235/commits/29eeda54649c5186d530e7ac1e1e4b566c6d4ef2
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/tinyproxy.nix |  7 +++-
 nixos/tests/tinyproxy.nix                     | 36 ++++++++++++++-----
 2 files changed, 33 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
index c174a4872629..eac223bd1838 100644
--- a/nixos/modules/services/networking/tinyproxy.nix
+++ b/nixos/modules/services/networking/tinyproxy.nix
@@ -60,7 +60,12 @@ in
             freeformType = settingsFormat.type;
             options = {
               Listen = lib.mkOption {
-                type = lib.types.nullOr lib.types.str;
+                type =
+                  with lib.types;
+                  nullOr (oneOf [
+                    str
+                    (listOf str)
+                  ]);
                 default = "127.0.0.1";
                 description = ''
                   Specify which address to listen to.
diff --git a/nixos/tests/tinyproxy.nix b/nixos/tests/tinyproxy.nix
index c1bcd0428503..50bc60d8fd7c 100644
--- a/nixos/tests/tinyproxy.nix
+++ b/nixos/tests/tinyproxy.nix
@@ -2,22 +2,40 @@
 {
   name = "tinyproxy";
 
-  nodes.machine =
-    { config, pkgs, ... }:
-    {
-      services.tinyproxy = {
-        enable = true;
-        settings = {
-          Listen = "127.0.0.1";
-          Port = 8080;
+  nodes = {
+    machine =
+      { config, pkgs, ... }:
+      {
+        services.tinyproxy = {
+          enable = true;
+          settings = {
+            Listen = [
+              "127.0.0.1"
+              "::1"
+            ];
+            Port = 8080;
+          };
         };
+
+        # Disable firewall so we can be sure curl fails because of the
+        # listening address and not the firewall.
+        networking.firewall.enable = false;
       };
-    };
+
+    other = { ... }: { };
+  };
 
   testScript = ''
+    start_all()
+
     machine.wait_for_unit("tinyproxy.service")
     machine.wait_for_open_port(8080)
 
     machine.succeed('curl -s http://localhost:8080 |grep -i tinyproxy')
+    machine.succeed('curl -s http://127.0.0.1:8080 |grep -i tinyproxy')
+    machine.succeed('curl -s "http://[::1]:8080" |grep -i tinyproxy')
+
+    other.wait_for_unit("multi-user.target")
+    other.fail('curl -s http://machine:8080')
   '';
 }
