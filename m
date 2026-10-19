From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] nixosTests.nginx-{modsecurity,moreheaders,otel,njs}: migrate to new structure
Date: Mon, 19 Oct 2026 11:25:30 +0000
Message-ID: <575962.patch.65c68e4b211d@nixpkgs.nixlore.dev>
In-Reply-To: <575962@nixpkgs.nixlore.dev>
References: <575962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575962/commits/65c68e4b211df039975e52d320b5b688750f148b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  4 --
 nixos/tests/nginx-modsecurity.nix             | 49 ---------------
 nixos/tests/nginx-moreheaders.nix             | 40 ------------
 nixos/tests/nginx-njs.nix                     | 41 ------------
 nixos/tests/nginx-otel.nix                    | 56 -----------------
 nixos/tests/nginx/default.nix                 |  4 ++
 nixos/tests/nginx/modsecurity.nix             | 52 ++++++++++++++++
 nixos/tests/nginx/moreheaders.nix             | 45 ++++++++++++++
 nixos/tests/nginx/njs.nix                     | 47 ++++++++++++++
 nixos/tests/nginx/otel.nix                    | 62 +++++++++++++++++++
 pkgs/servers/http/nginx/generic.nix           |  4 ++
 .../http/nginx/modules/njs/package.nix        |  2 +-
 .../http/nginx/modules/otel/package.nix       |  2 +-
 13 files changed, 216 insertions(+), 192 deletions(-)
 delete mode 100644 nixos/tests/nginx-modsecurity.nix
 delete mode 100644 nixos/tests/nginx-moreheaders.nix
 delete mode 100644 nixos/tests/nginx-njs.nix
 delete mode 100644 nixos/tests/nginx-otel.nix
 create mode 100644 nixos/tests/nginx/modsecurity.nix
 create mode 100644 nixos/tests/nginx/moreheaders.nix
 create mode 100644 nixos/tests/nginx/njs.nix
 create mode 100644 nixos/tests/nginx/otel.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1ae87bcc8ba0..e29e7e094d3d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1249,10 +1249,6 @@ in
   nginx-http3 = import ./nginx-http3.nix { inherit pkgs runTest; };
   nginx-lua = runTest ./nginx-lua.nix;
   nginx-mime = runTest ./nginx-mime.nix;
-  nginx-modsecurity = runTest ./nginx-modsecurity.nix;
-  nginx-moreheaders = runTest ./nginx-moreheaders.nix;
-  nginx-njs = runTest ./nginx-njs.nix;
-  nginx-otel = runTest ./nginx-otel.nix;
   nginx-proxyprotocol = runTest ./nginx-proxyprotocol/default.nix;
   nginx-pubhtml = runTest ./nginx-pubhtml.nix;
   nginx-redirectcode = runTest ./nginx-redirectcode.nix;
diff --git a/nixos/tests/nginx-modsecurity.nix b/nixos/tests/nginx-modsecurity.nix
deleted file mode 100644
index f6aa58b79859..000000000000
--- a/nixos/tests/nginx-modsecurity.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ ... }:
-{
-  name = "nginx-modsecurity";
-
-  nodes.machine =
-    {
-      config,
-      lib,
-      pkgs,
-      ...
-    }:
-    {
-      services.nginx = {
-        enable = true;
-        additionalModules = [ pkgs.nginxModules.modsecurity ];
-        virtualHosts.localhost =
-          let
-            modsecurity_conf = pkgs.writeText "modsecurity.conf" ''
-              SecRuleEngine On
-              SecDefaultAction "phase:1,log,auditlog,deny,status:403"
-              SecDefaultAction "phase:2,log,auditlog,deny,status:403"
-              SecRule REQUEST_METHOD   "HEAD"        "id:100, phase:1, block"
-              SecRule REQUEST_FILENAME "secret.html" "id:101, phase:2, block"
-            '';
-            testroot = pkgs.runCommand "testroot" { } ''
-              mkdir -p $out
-              echo "<html><body>Hello World!</body></html>" > $out/index.html
-              echo "s3cret" > $out/secret.html
-            '';
-          in
-          {
-            root = testroot;
-            extraConfig = ''
-              modsecurity on;
-              modsecurity_rules_file ${modsecurity_conf};
-            '';
-          };
-      };
-    };
-  testScript = ''
-    machine.wait_for_unit("nginx")
-
-    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/")
-    assert "Hello World!" in response
-
-    machine.fail("curl -fvvv -X HEAD -s http://127.0.0.1/")
-    machine.fail("curl -fvvv -s http://127.0.0.1/secret.html")
-  '';
-}
diff --git a/nixos/tests/nginx-moreheaders.nix b/nixos/tests/nginx-moreheaders.nix
deleted file mode 100644
index 446f0ed179e2..000000000000
--- a/nixos/tests/nginx-moreheaders.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ ... }:
-{
-  name = "nginx-more-headers";
-
-  nodes = {
-    webserver =
-      { pkgs, ... }:
-      {
-        services.nginx = {
-          enable = true;
-
-          virtualHosts.test = {
-            locations = {
-              "/".return = "200 blub";
-              "/some" = {
-                return = "200 blub";
-                extraConfig = ''
-                  more_set_headers "Referrer-Policy: no-referrer";
-                '';
-              };
-            };
-            extraConfig = ''
-              more_set_headers "X-Powered-By: nixos";
-            '';
-          };
-        };
-      };
-  };
-
-  testScript = ''
-    webserver.wait_for_unit("nginx")
-    webserver.wait_for_open_port(80)
-
-    webserver.succeed("curl --fail --resolve test:80:127.0.0.1 --head --verbose http://test | grep -q \"X-Powered-By: nixos\"")
-    webserver.fail("curl --fail --resolve test:80:127.0.0.1 --head --verbose http://test | grep -q \"Referrer-Policy: no-referrer\"")
-
-    webserver.succeed("curl --fail --resolve test:80:127.0.0.1 --head --verbose http://test/some | grep -q \"X-Powered-By: nixos\"")
-    webserver.succeed("curl --fail --resolve test:80:127.0.0.1 --head --verbose http://test/some | grep -q \"Referrer-Policy: no-referrer\"")
-  '';
-}
diff --git a/nixos/tests/nginx-njs.nix b/nixos/tests/nginx-njs.nix
deleted file mode 100644
index 9610acdb19cc..000000000000
--- a/nixos/tests/nginx-njs.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-_: {
-  name = "nginx-njs";
-
-  nodes.machine =
-    {
-      pkgs,
-      ...
-    }:
-    {
-      services.nginx = {
-        enable = true;
-        additionalModules = [ pkgs.nginxModules.njs ];
-        commonHttpConfig = ''
-          js_import http from ${builtins.toFile "http.js" ''
-            function hello(r) {
-                r.return(200, "Hello world!");
-            }
-            export default {hello};
-          ''};
-        '';
-        virtualHosts."localhost".locations = {
-          "/njs".extraConfig = ''
-            js_content http.hello;
-          '';
-          "/qjs".extraConfig = ''
-            js_engine qjs;
-            js_content http.hello;
-          '';
-        };
-      };
-    };
-  testScript = ''
-    machine.wait_for_unit("nginx")
-
-    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/njs")
-    assert "Hello world!" == response, f"Expected 'Hello world!', got '{response}'"
-
-    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/qjs")
-    assert "Hello world!" == response, f"Expected 'Hello world!', got '{response}'"
-  '';
-}
diff --git a/nixos/tests/nginx-otel.nix b/nixos/tests/nginx-otel.nix
deleted file mode 100644
index 7aa37d532cca..000000000000
--- a/nixos/tests/nginx-otel.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  name = "nginx-otel";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.opentelemetry-collector = {
-        enable = true;
-        settings = {
-          receivers.otlp.protocols.grpc.endpoint = "127.0.0.1:4317";
-          exporters.debug.verbosity = "detailed";
-          service.pipelines.traces = {
-            receivers = [ "otlp" ];
-            exporters = [ "debug" ];
-          };
-        };
-      };
-      services.nginx = {
-        enable = true;
-        additionalModules = [ pkgs.nginxModules.otel ];
-        commonHttpConfig = ''
-          otel_exporter {
-            endpoint localhost:4317;
-          }
-          otel_service_name "nginx-test";
-          otel_trace on;
-        '';
-        virtualHosts."localhost".locations."/".extraConfig = ''
-          otel_trace_context propagate;
-          otel_span_name "handle";
-          return 200 "otel-ok";
-        '';
-      };
-    };
-
-  testScript =
-    { nodes, ... }:
-    let
-      cfg = nodes.machine.services.nginx;
-    in
-    ''
-      machine.wait_for_unit("opentelemetry-collector")
-      machine.wait_for_open_port(4317)
-      machine.wait_for_unit("nginx")
-      machine.wait_for_open_port(80)
-
-      machine.succeed("test -e ${cfg.package}/modules/ngx_otel_module.so")
-      machine.succeed("grep -F ngx_otel_module.so ${cfg.package}/etc/nginx/dynamic-modules.conf")
-
-      response = machine.wait_until_succeeds("curl -fsS http://127.0.0.1/")
-      t.assertIn("otel-ok", response)
-
-      machine.wait_until_succeeds("journalctl -u opentelemetry-collector --grep 'service.name: Str\\(nginx-test\\)'")
-      machine.wait_until_succeeds("journalctl -u opentelemetry-collector --grep 'Name +: handle'")
-    '';
-}
diff --git a/nixos/tests/nginx/default.nix b/nixos/tests/nginx/default.nix
index 20e78980438d..8e60785c6194 100644
--- a/nixos/tests/nginx/default.nix
+++ b/nixos/tests/nginx/default.nix
@@ -21,6 +21,10 @@ recurseIntoAttrs (
       globalredirect = ./globalredirect.nix;
       dynamic-modules = ./dynamic-modules.nix;
       grpc-error-pages = ./grpc-error-pages.nix;
+      modsecurity = ./modsecurity.nix;
+      moreheaders = ./moreheaders.nix;
+      njs = ./njs.nix;
+      otel = ./otel.nix;
     }
   ) packages
 )
diff --git a/nixos/tests/nginx/modsecurity.nix b/nixos/tests/nginx/modsecurity.nix
new file mode 100644
index 000000000000..d2ebb1a192f8
--- /dev/null
+++ b/nixos/tests/nginx/modsecurity.nix
@@ -0,0 +1,52 @@
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-modsecurity-${name}";
+
+  nodes.machine =
+    {
+      pkgs,
+      ...
+    }:
+    {
+      services.nginx = {
+        enable = true;
+        package = mkPackage pkgs;
+        additionalModules = [ pkgs.nginxModules.modsecurity ];
+        virtualHosts.localhost =
+          let
+            modsecurity_conf = pkgs.writeText "modsecurity.conf" ''
+              SecRuleEngine On
+              SecDefaultAction "phase:1,log,auditlog,deny,status:403"
+              SecDefaultAction "phase:2,log,auditlog,deny,status:403"
+              SecRule REQUEST_METHOD   "HEAD"        "id:100, phase:1, block"
+              SecRule REQUEST_FILENAME "secret.html" "id:101, phase:2, block"
+            '';
+            testroot = pkgs.runCommand "testroot" { } ''
+              mkdir -p $out
+              echo "<html><body>Hello World!</body></html>" > $out/index.html
+              echo "s3cret" > $out/secret.html
+            '';
+          in
+          {
+            root = testroot;
+            extraConfig = ''
+              modsecurity on;
+              modsecurity_rules_file ${modsecurity_conf};
+            '';
+          };
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit("nginx")
+
+    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/")
+    assert "Hello World!" in response
+
+    machine.fail("curl -fvvv -X HEAD -s http://127.0.0.1/")
+    machine.fail("curl -fvvv -s http://127.0.0.1/secret.html")
+  '';
+}
diff --git a/nixos/tests/nginx/moreheaders.nix b/nixos/tests/nginx/moreheaders.nix
new file mode 100644
index 000000000000..8fe5ef6efa4e
--- /dev/null
+++ b/nixos/tests/nginx/moreheaders.nix
@@ -0,0 +1,45 @@
+{
+  mkPackage ? builtins.getAttr "stable",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-more-headers-${name}";
+
+  nodes = {
+    webserver =
+      { pkgs, ... }:
+      {
+        services.nginx = {
+          enable = true;
+          package = mkPackage pkgs;
+
+          virtualHosts.test = {
+            locations = {
+              "/".return = "200 blub";
+              "/some" = {
+                return = "200 blub";
+                extraConfig = ''
+                  more_set_headers "Referrer-Policy: no-referrer";
+                '';
+              };
+            };
+            extraConfig = ''
+              more_set_headers "X-Powered-By: nixos";
+            '';
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    webserver.wait_for_unit("nginx")
+    webserver.wait_for_open_port(80)
+
+    webserver.succeed("curl --fail --resolve test:80:127.0.0.1 --head --verbose http://test | grep -q \"X-Powered-By: nixos\"")
+    webserver.fail("curl --fail --resolve test:80:127.0.0.1 --head --verbose http://test | grep -q \"Referrer-Policy: no-referrer\"")
+
+    webserver.succeed("curl --fail --resolve test:80:127.0.0.1 --head --verbose http://test/some | grep -q \"X-Powered-By: nixos\"")
+    webserver.succeed("curl --fail --resolve test:80:127.0.0.1 --head --verbose http://test/some | grep -q \"Referrer-Policy: no-referrer\"")
+  '';
+}
diff --git a/nixos/tests/nginx/njs.nix b/nixos/tests/nginx/njs.nix
new file mode 100644
index 000000000000..8ce75b0ee999
--- /dev/null
+++ b/nixos/tests/nginx/njs.nix
@@ -0,0 +1,47 @@
+{
+  name ? "default",
+  mkPackage ? builtins.getAttr "nginx",
+  ...
+}:
+{
+  name = "nginx-njs-${name}";
+
+  nodes.machine =
+    {
+      pkgs,
+      ...
+    }:
+    {
+      services.nginx = {
+        enable = true;
+        package = mkPackage pkgs;
+        additionalModules = [ pkgs.nginxModules.njs ];
+        commonHttpConfig = ''
+          js_import http from ${builtins.toFile "http.js" ''
+            function hello(r) {
+                r.return(200, "Hello world!");
+            }
+            export default {hello};
+          ''};
+        '';
+        virtualHosts."localhost".locations = {
+          "/njs".extraConfig = ''
+            js_content http.hello;
+          '';
+          "/qjs".extraConfig = ''
+            js_engine qjs;
+            js_content http.hello;
+          '';
+        };
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit("nginx")
+
+    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/njs")
+    assert "Hello world!" == response, f"Expected 'Hello world!', got '{response}'"
+
+    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/qjs")
+    assert "Hello world!" == response, f"Expected 'Hello world!', got '{response}'"
+  '';
+}
diff --git a/nixos/tests/nginx/otel.nix b/nixos/tests/nginx/otel.nix
new file mode 100644
index 000000000000..2d758ef408f2
--- /dev/null
+++ b/nixos/tests/nginx/otel.nix
@@ -0,0 +1,62 @@
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-otel-${name}";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.opentelemetry-collector = {
+        enable = true;
+        settings = {
+          receivers.otlp.protocols.grpc.endpoint = "127.0.0.1:4317";
+          exporters.debug.verbosity = "detailed";
+          service.pipelines.traces = {
+            receivers = [ "otlp" ];
+            exporters = [ "debug" ];
+          };
+        };
+      };
+      services.nginx = {
+        enable = true;
+        package = mkPackage pkgs;
+        additionalModules = [ pkgs.nginxModules.otel ];
+        commonHttpConfig = ''
+          otel_exporter {
+            endpoint localhost:4317;
+          }
+          otel_service_name "nginx-test";
+          otel_trace on;
+        '';
+        virtualHosts."localhost".locations."/".extraConfig = ''
+          otel_trace_context propagate;
+          otel_span_name "handle";
+          return 200 "otel-ok";
+        '';
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.machine.services.nginx;
+    in
+    ''
+      machine.wait_for_unit("opentelemetry-collector")
+      machine.wait_for_open_port(4317)
+      machine.wait_for_unit("nginx")
+      machine.wait_for_open_port(80)
+
+      machine.succeed("test -e ${cfg.package}/modules/ngx_otel_module.so")
+      machine.succeed("grep -F ngx_otel_module.so ${cfg.package}/etc/nginx/dynamic-modules.conf")
+
+      response = machine.wait_until_succeeds("curl -fsS http://127.0.0.1/")
+      t.assertIn("otel-ok", response)
+
+      machine.wait_until_succeeds("journalctl -u opentelemetry-collector --grep 'service.name: Str\\(nginx-test\\)'")
+      machine.wait_until_succeeds("journalctl -u opentelemetry-collector --grep 'Name +: handle'")
+    '';
+}
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 677b58267dc0..5218fd38c2ff 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -324,6 +324,10 @@ mkDerivation {
           dynamic-modules
           globalredirect
           grpc-error-pages
+          modsecurity
+          moreheaders
+          njs
+          otel
           ;
         inherit (nixosTests)
           nginx-auth
diff --git a/pkgs/servers/http/nginx/modules/njs/package.nix b/pkgs/servers/http/nginx/modules/njs/package.nix
index 0307eebcb8ca..e09ec1979302 100644
--- a/pkgs/servers/http/nginx/modules/njs/package.nix
+++ b/pkgs/servers/http/nginx/modules/njs/package.nix
@@ -33,7 +33,7 @@ mkNginxPlugin (finalAttrs: {
     zlib
   ];
 
-  passthru.tests = nixosTests.nginx-njs;
+  passthru.tests = nixosTests.nginx.stable.njs;
   meta = {
     description = "Subset of the JavaScript language that allows extending nginx functionality";
     homepage = "https://nginx.org/en/docs/njs/";
diff --git a/pkgs/servers/http/nginx/modules/otel/package.nix b/pkgs/servers/http/nginx/modules/otel/package.nix
index 436074995cce..b57658456203 100644
--- a/pkgs/servers/http/nginx/modules/otel/package.nix
+++ b/pkgs/servers/http/nginx/modules/otel/package.nix
@@ -59,7 +59,7 @@ mkNginxPlugin (finalAttrs: {
     # cmake's setup hook would replace nginx's configurePhase.
     forNginx.dontUseCmakeConfigure = true;
 
-    tests = { inherit (nixosTests) nginx-otel; };
+    tests = { inherit (nixosTests.nginx.stable) otel; };
   };
 
   meta = {
