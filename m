From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.nginx-grpc-error-pages: init
Date: Wed, 05 Aug 2026 14:41:33 +0000
Message-ID: <549553.patch.85be869221bc@nixpkgs.nixlore.dev>
In-Reply-To: <549553@nixpkgs.nixlore.dev>
References: <549553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549553/commits/85be869221bcfe6487fa741f9c8d929a2f400913
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/nginx-grpc-error-pages.nix | 40 ++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/tests/nginx-grpc-error-pages.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a5752e5fd0aa..ee237a38df5d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1158,6 +1158,7 @@ in
   nginx-etag = runTest ./nginx-etag.nix;
   nginx-etag-compression = runTest ./nginx-etag-compression.nix;
   nginx-globalredirect = runTest ./nginx-globalredirect.nix;
+  nginx-grpc-error-pages = runTest ./nginx-grpc-error-pages.nix;
   nginx-http3 = import ./nginx-http3.nix { inherit pkgs runTest; };
   nginx-lua = runTest ./nginx-lua.nix;
   nginx-mime = runTest ./nginx-mime.nix;
diff --git a/nixos/tests/nginx-grpc-error-pages.nix b/nixos/tests/nginx-grpc-error-pages.nix
new file mode 100644
index 000000000000..284ef345100e
--- /dev/null
+++ b/nixos/tests/nginx-grpc-error-pages.nix
@@ -0,0 +1,40 @@
+{ ... }:
+{
+  name = "nginx-grpc-error-pages";
+
+  containers = {
+    webserver =
+      { pkgs, ... }:
+      {
+        services.nginx = {
+          enable = true;
+
+          virtualHosts.test = {
+            locations = {
+              "=/".return = "200 blub";
+              "/grpc.reflection.v1.ServerReflection" = {
+                useGrpcErrorPages = true;
+                extraConfig = ''
+                  grpc_pass unix:/run/some-service.sock;
+                  # Let's pretend there was a more sophisticated check here
+                  return 401;
+                '';
+              };
+            };
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    webserver.wait_for_unit("nginx")
+    webserver.wait_for_open_port(80)
+
+    # regular HTTP requests should behave normally
+    webserver.succeed("curl --fail http://localhost")
+    t.assertEqual(webserver.succeed("curl -s -o /dev/null -w '%{http_code}' http://localhost/404").strip(), "404")
+
+    # a gRPC 401 becomes HTTP code 2xx, with grpc-message and grpc-status headers set.
+    t.assertEqual(webserver.succeed("curl -s -o /dev/null --fail -w '%header{grpc-status}_%header{grpc-message}' http://localhost/grpc.reflection.v1.ServerReflection").strip(), "16_unauthenticated")
+  '';
+}
