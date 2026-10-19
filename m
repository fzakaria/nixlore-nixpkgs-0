From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] nixosTests.nginx-redirectcode: merge into globalredirect test
Date: Mon, 19 Oct 2026 16:44:32 +0000
Message-ID: <576042.patch.dc1d9d9ebac9@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/dc1d9d9ebac91567391a9000dad62c282512aecb
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty wasteful to have a second VM-test just for testing a
different HTTP status code.
---
 nixos/tests/all-tests.nix            |  1 -
 nixos/tests/nginx-redirectcode.nix   | 28 ----------------------------
 nixos/tests/nginx/globalredirect.nix |  8 ++++++++
 3 files changed, 8 insertions(+), 29 deletions(-)
 delete mode 100644 nixos/tests/nginx-redirectcode.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 899dc4065bfb..8a626ee7beef 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1276,7 +1276,6 @@ in
   nginx-mime = runTest ./nginx-mime.nix;
   nginx-proxyprotocol = runTest ./nginx-proxyprotocol/default.nix;
   nginx-pubhtml = runTest ./nginx-pubhtml.nix;
-  nginx-redirectcode = runTest ./nginx-redirectcode.nix;
   nginx-sso = runTest ./nginx-sso.nix;
   nginx-status-page = runTest ./nginx-status-page.nix;
   nginx-tmpdir = runTest ./nginx-tmpdir.nix;
diff --git a/nixos/tests/nginx-redirectcode.nix b/nixos/tests/nginx-redirectcode.nix
deleted file mode 100644
index a48b1021bb80..000000000000
--- a/nixos/tests/nginx-redirectcode.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, ... }:
-{
-  name = "nginx-redirectcode";
-  meta.maintainers = with lib.maintainers; [ misterio77 ];
-
-  nodes = {
-    webserver =
-      { pkgs, lib, ... }:
-      {
-        services.nginx = {
-          enable = true;
-          virtualHosts.localhost = {
-            globalRedirect = "example.com/foo";
-            # With 308 (and 307), the method and body are to be kept when following it
-            redirectCode = 308;
-          };
-        };
-      };
-  };
-
-  testScript = ''
-    webserver.wait_for_unit("nginx")
-    webserver.wait_for_open_port(80)
-
-    # Check the status code
-    webserver.succeed("curl -si http://localhost | grep '^HTTP/[0-9.]\+ 308 Permanent Redirect'")
-  '';
-}
diff --git a/nixos/tests/nginx/globalredirect.nix b/nixos/tests/nginx/globalredirect.nix
index 9798becb1a80..1344e4a03e99 100644
--- a/nixos/tests/nginx/globalredirect.nix
+++ b/nixos/tests/nginx/globalredirect.nix
@@ -18,6 +18,11 @@
             # Add an exception
             locations."/noredirect".return = "200 'foo'";
           };
+          virtualHosts."different-code.localhost" = {
+            globalRedirect = "example.com/foo";
+            # With 308 (and 307), the method and body are to be kept when following it
+            redirectCode = 308;
+          };
         };
       };
   };
@@ -28,5 +33,8 @@
 
     webserver.succeed("curl --fail -si http://localhost/alf | grep '^Location:.*/alf'")
     webserver.fail("curl --fail -si http://localhost/noredirect | grep '^Location:'")
+
+    # Check the status code
+    webserver.succeed("curl -H 'Host: different-code.localhost' -si http://localhost | grep '^HTTP/[0-9.]\+ 308 Permanent Redirect'")
   '';
 }
