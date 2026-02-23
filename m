From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.nginx-njs: add qjs test
Date: Mon, 23 Feb 2026 15:45:39 +0000
Message-ID: <493369.patch.e59e41a0eae8@nixpkgs.nixlore.dev>
In-Reply-To: <493369@nixpkgs.nixlore.dev>
References: <493369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493369/commits/e59e41a0eae8d40e6f3d403dfb18033b14b5d8c2
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx-njs.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/nginx-njs.nix b/nixos/tests/nginx-njs.nix
index a64bbad08e10..9610acdb19cc 100644
--- a/nixos/tests/nginx-njs.nix
+++ b/nixos/tests/nginx-njs.nix
@@ -1,11 +1,8 @@
-{ pkgs, lib, ... }:
-{
+_: {
   name = "nginx-njs";
 
   nodes.machine =
     {
-      config,
-      lib,
       pkgs,
       ...
     }:
@@ -21,15 +18,24 @@
             export default {hello};
           ''};
         '';
-        virtualHosts."localhost".locations."/".extraConfig = ''
-          js_content http.hello;
-        '';
+        virtualHosts."localhost".locations = {
+          "/njs".extraConfig = ''
+            js_content http.hello;
+          '';
+          "/qjs".extraConfig = ''
+            js_engine qjs;
+            js_content http.hello;
+          '';
+        };
       };
     };
   testScript = ''
     machine.wait_for_unit("nginx")
 
-    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/")
+    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/njs")
+    assert "Hello world!" == response, f"Expected 'Hello world!', got '{response}'"
+
+    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/qjs")
     assert "Hello world!" == response, f"Expected 'Hello world!', got '{response}'"
   '';
 }
