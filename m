From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] nixosTests.nginx-{compression,dynamic-modules,globalredirect,grpc-error-pages}: move to new structure
Date: Mon, 19 Oct 2026 16:44:30 +0000
Message-ID: <576042.patch.14ab7975d200@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/14ab7975d200274645bb3152af0c72ae8d30e9a7
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  4 --
 nixos/tests/nginx-compression.nix      | 80 ------------------------
 nixos/tests/nginx-dynamic-modules.nix  | 32 ----------
 nixos/tests/nginx-globalredirect.nix   | 27 --------
 nixos/tests/nginx-grpc-error-pages.nix | 40 ------------
 nixos/tests/nginx/compression.nix      | 86 ++++++++++++++++++++++++++
 nixos/tests/nginx/default.nix          |  4 ++
 nixos/tests/nginx/dynamic-modules.nix  | 39 ++++++++++++
 nixos/tests/nginx/globalredirect.nix   | 32 ++++++++++
 nixos/tests/nginx/grpc-error-pages.nix | 45 ++++++++++++++
 pkgs/servers/http/nginx/generic.nix    |  7 ++-
 11 files changed, 210 insertions(+), 186 deletions(-)
 delete mode 100644 nixos/tests/nginx-compression.nix
 delete mode 100644 nixos/tests/nginx-dynamic-modules.nix
 delete mode 100644 nixos/tests/nginx-globalredirect.nix
 delete mode 100644 nixos/tests/nginx-grpc-error-pages.nix
 create mode 100644 nixos/tests/nginx/compression.nix
 create mode 100644 nixos/tests/nginx/dynamic-modules.nix
 create mode 100644 nixos/tests/nginx/globalredirect.nix
 create mode 100644 nixos/tests/nginx/grpc-error-pages.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c1322afac7a..e3218067a208 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1271,10 +1271,6 @@ in
   nghttpx = runTest ./nghttpx.nix;
   nginx = import ./nginx { inherit lib runTest; };
   nginx-auth = runTest ./nginx-auth.nix;
-  nginx-compression = runTest ./nginx-compression.nix;
-  nginx-dynamic-modules = runTest ./nginx-dynamic-modules.nix;
-  nginx-globalredirect = runTest ./nginx-globalredirect.nix;
-  nginx-grpc-error-pages = runTest ./nginx-grpc-error-pages.nix;
   nginx-http3 = import ./nginx-http3.nix { inherit pkgs runTest; };
   nginx-lua = runTest ./nginx-lua.nix;
   nginx-mime = runTest ./nginx-mime.nix;
diff --git a/nixos/tests/nginx-compression.nix b/nixos/tests/nginx-compression.nix
deleted file mode 100644
index e5a412d2b4a5..000000000000
--- a/nixos/tests/nginx-compression.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ lib, ... }:
-let
-  # defaultMimeTypes holds file extensions, selected by the property that nginx's mime.types maps
-  # each one to a MIME type that gzip ought to cover. The test doesn't assert a specific
-  # Content-Type but the actual file extension, so that if requesting test.rss, nginx already knows
-  # this will have Content-Type: application/rss+xml and the test will check it is gzipped, without
-  # hardcoding the content type.
-  compressible = [
-    "atom"
-    "bmp"
-    "css"
-    "eot"
-    "html"
-    "ico"
-    "js"
-    "json"
-    "rss"
-    "svg"
-    "txt"
-    "wasm"
-    "xhtml"
-    "xml"
-  ];
-
-  # Formats that are already compressed and must be served verbatim.
-  incompressible = [
-    "jpg"
-    "png"
-    "zip"
-  ];
-in
-{
-  name = "nginx-compression";
-
-  containers.machine =
-    { pkgs, ... }:
-    {
-      services.nginx = {
-        enable = true;
-        recommendedGzipSettings = true;
-        virtualHosts.default.root = pkgs.runCommandLocal "nginx-compression-testdir" { } ''
-          mkdir "$out"
-          for ext in ${lib.concatStringsSep " " (compressible ++ incompressible)}; do
-            # Well past gzip_min_length, and trivially compressible.
-            printf 'the quick brown fox jumps over the lazy dog\n%.0s' {1..32} > "$out/test.$ext"
-          done
-        '';
-      };
-    };
-
-  testScript = ''
-    machine.wait_for_unit("nginx")
-    machine.wait_for_open_port(80)
-
-    def probe(ext):
-        out = machine.succeed(
-            "curl -sSf -o /dev/null -H 'Accept-Encoding: gzip' "
-            "-w '%{content_type}|%header{content-encoding}' "
-            f"http://127.0.0.1/test.{ext}"
-        )
-        content_type, _, encoding = out.partition("|")
-        return content_type.strip(), encoding.strip()
-
-    with subtest("compressible types are gzipped"):
-        for ext in ${builtins.toJSON compressible}:
-            content_type, encoding = probe(ext)
-            assert encoding == "gzip", (
-                f".{ext} is served as {content_type} but came back uncompressed "
-                f"(content-encoding: {encoding}); is that type in compressMimeTypes?"
-            )
-
-    with subtest("already compressed types are served verbatim"):
-        for ext in ${builtins.toJSON incompressible}:
-            content_type, encoding = probe(ext)
-            assert encoding == "", (
-                f".{ext} is served as {content_type} and should not be recompressed, "
-                f"but content-encoding was {encoding}"
-            )
-  '';
-}
diff --git a/nixos/tests/nginx-dynamic-modules.nix b/nixos/tests/nginx-dynamic-modules.nix
deleted file mode 100644
index 608e95e62f24..000000000000
--- a/nixos/tests/nginx-dynamic-modules.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  name = "nginx-dynamic-modules";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.nginx = {
-        enable = true;
-        additionalModules = [ (pkgs.nginxModules.echo // { dynamic = true; }) ];
-        virtualHosts."localhost".locations."/".extraConfig = ''
-          echo "dynamic-module-ok";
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
-      machine.wait_for_unit("nginx")
-      machine.wait_for_open_port(80)
-
-      machine.succeed("ls ${cfg.package}/modules/*.so")
-      machine.succeed("grep -F load_module ${cfg.package}/etc/nginx/dynamic-modules.conf")
-
-      # The echo directive only exists once nginx has dlopen'd the .so.
-      response = machine.wait_until_succeeds("curl -fsS http://127.0.0.1/")
-      assert "dynamic-module-ok" in response, response
-    '';
-}
diff --git a/nixos/tests/nginx-globalredirect.nix b/nixos/tests/nginx-globalredirect.nix
deleted file mode 100644
index ba1c0623593b..000000000000
--- a/nixos/tests/nginx-globalredirect.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ ... }:
-{
-  name = "nginx-globalredirect";
-
-  nodes = {
-    webserver =
-      { pkgs, lib, ... }:
-      {
-        services.nginx = {
-          enable = true;
-          virtualHosts.localhost = {
-            globalRedirect = "other.example.com";
-            # Add an exception
-            locations."/noredirect".return = "200 'foo'";
-          };
-        };
-      };
-  };
-
-  testScript = ''
-    webserver.wait_for_unit("nginx")
-    webserver.wait_for_open_port(80)
-
-    webserver.succeed("curl --fail -si http://localhost/alf | grep '^Location:.*/alf'")
-    webserver.fail("curl --fail -si http://localhost/noredirect | grep '^Location:'")
-  '';
-}
diff --git a/nixos/tests/nginx-grpc-error-pages.nix b/nixos/tests/nginx-grpc-error-pages.nix
deleted file mode 100644
index 284ef345100e..000000000000
--- a/nixos/tests/nginx-grpc-error-pages.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ ... }:
-{
-  name = "nginx-grpc-error-pages";
-
-  containers = {
-    webserver =
-      { pkgs, ... }:
-      {
-        services.nginx = {
-          enable = true;
-
-          virtualHosts.test = {
-            locations = {
-              "=/".return = "200 blub";
-              "/grpc.reflection.v1.ServerReflection" = {
-                useGrpcErrorPages = true;
-                extraConfig = ''
-                  grpc_pass unix:/run/some-service.sock;
-                  # Let's pretend there was a more sophisticated check here
-                  return 401;
-                '';
-              };
-            };
-          };
-        };
-      };
-  };
-
-  testScript = ''
-    webserver.wait_for_unit("nginx")
-    webserver.wait_for_open_port(80)
-
-    # regular HTTP requests should behave normally
-    webserver.succeed("curl --fail http://localhost")
-    t.assertEqual(webserver.succeed("curl -s -o /dev/null -w '%{http_code}' http://localhost/404").strip(), "404")
-
-    # a gRPC 401 becomes HTTP code 2xx, with grpc-message and grpc-status headers set.
-    t.assertEqual(webserver.succeed("curl -s -o /dev/null --fail -w '%header{grpc-status}_%header{grpc-message}' http://localhost/grpc.reflection.v1.ServerReflection").strip(), "16_unauthenticated")
-  '';
-}
diff --git a/nixos/tests/nginx/compression.nix b/nixos/tests/nginx/compression.nix
new file mode 100644
index 000000000000..95499b2d5047
--- /dev/null
+++ b/nixos/tests/nginx/compression.nix
@@ -0,0 +1,86 @@
+{
+  name ? "default",
+  mkPackage ? builtins.getAttr "nginx",
+  ...
+}:
+
+let
+  # defaultMimeTypes holds file extensions, selected by the property that nginx's mime.types maps
+  # each one to a MIME type that gzip ought to cover. The test doesn't assert a specific
+  # Content-Type but the actual file extension, so that if requesting test.rss, nginx already knows
+  # this will have Content-Type: application/rss+xml and the test will check it is gzipped, without
+  # hardcoding the content type.
+  compressible = [
+    "atom"
+    "bmp"
+    "css"
+    "eot"
+    "html"
+    "ico"
+    "js"
+    "json"
+    "rss"
+    "svg"
+    "txt"
+    "wasm"
+    "xhtml"
+    "xml"
+  ];
+
+  # Formats that are already compressed and must be served verbatim.
+  incompressible = [
+    "jpg"
+    "png"
+    "zip"
+  ];
+in
+{
+  name = "nginx-compression-${name}";
+
+  containers.machine =
+    { pkgs, lib, ... }:
+    {
+      services.nginx = {
+        enable = true;
+        package = mkPackage pkgs;
+        recommendedGzipSettings = true;
+        virtualHosts.default.root = pkgs.runCommandLocal "nginx-compression-testdir" { } ''
+          mkdir "$out"
+          for ext in ${lib.concatStringsSep " " (compressible ++ incompressible)}; do
+            # Well past gzip_min_length, and trivially compressible.
+            printf 'the quick brown fox jumps over the lazy dog\n%.0s' {1..32} > "$out/test.$ext"
+          done
+        '';
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("nginx")
+    machine.wait_for_open_port(80)
+
+    def probe(ext):
+        out = machine.succeed(
+            "curl -sSf -o /dev/null -H 'Accept-Encoding: gzip' "
+            "-w '%{content_type}|%header{content-encoding}' "
+            f"http://127.0.0.1/test.{ext}"
+        )
+        content_type, _, encoding = out.partition("|")
+        return content_type.strip(), encoding.strip()
+
+    with subtest("compressible types are gzipped"):
+        for ext in ${builtins.toJSON compressible}:
+            content_type, encoding = probe(ext)
+            assert encoding == "gzip", (
+                f".{ext} is served as {content_type} but came back uncompressed "
+                f"(content-encoding: {encoding}); is that type in compressMimeTypes?"
+            )
+
+    with subtest("already compressed types are served verbatim"):
+        for ext in ${builtins.toJSON incompressible}:
+            content_type, encoding = probe(ext)
+            assert encoding == "", (
+                f".{ext} is served as {content_type} and should not be recompressed, "
+                f"but content-encoding was {encoding}"
+            )
+  '';
+}
diff --git a/nixos/tests/nginx/default.nix b/nixos/tests/nginx/default.nix
index afa3bd1d0e3b..20e78980438d 100644
--- a/nixos/tests/nginx/default.nix
+++ b/nixos/tests/nginx/default.nix
@@ -15,8 +15,12 @@ recurseIntoAttrs (
     in
     mapAttrs (const callTest) {
       basic = ./basic.nix;
+      compression = ./compression.nix;
       etag = ./etag.nix;
       etag-compression = ./etag-compression.nix;
+      globalredirect = ./globalredirect.nix;
+      dynamic-modules = ./dynamic-modules.nix;
+      grpc-error-pages = ./grpc-error-pages.nix;
     }
   ) packages
 )
diff --git a/nixos/tests/nginx/dynamic-modules.nix b/nixos/tests/nginx/dynamic-modules.nix
new file mode 100644
index 000000000000..08bf7a79fdc4
--- /dev/null
+++ b/nixos/tests/nginx/dynamic-modules.nix
@@ -0,0 +1,39 @@
+{
+  name ? "default",
+  mkPackage ? builtins.getAttr "nginx",
+  ...
+}:
+
+{
+  name = "nginx-dynamic-modules-${name}";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.nginx = {
+        enable = true;
+        package = mkPackage pkgs;
+        additionalModules = [ (pkgs.nginxModules.echo // { dynamic = true; }) ];
+        virtualHosts."localhost".locations."/".extraConfig = ''
+          echo "dynamic-module-ok";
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
+      machine.wait_for_unit("nginx")
+      machine.wait_for_open_port(80)
+
+      machine.succeed("ls ${cfg.package}/modules/*.so")
+      machine.succeed("grep -F load_module ${cfg.package}/etc/nginx/dynamic-modules.conf")
+
+      # The echo directive only exists once nginx has dlopen'd the .so.
+      response = machine.wait_until_succeeds("curl -fsS http://127.0.0.1/")
+      assert "dynamic-module-ok" in response, response
+    '';
+}
diff --git a/nixos/tests/nginx/globalredirect.nix b/nixos/tests/nginx/globalredirect.nix
new file mode 100644
index 000000000000..9798becb1a80
--- /dev/null
+++ b/nixos/tests/nginx/globalredirect.nix
@@ -0,0 +1,32 @@
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-globalredirect-${name}";
+
+  nodes = {
+    webserver =
+      { pkgs, lib, ... }:
+      {
+        services.nginx = {
+          enable = true;
+          package = mkPackage pkgs;
+          virtualHosts.localhost = {
+            globalRedirect = "other.example.com";
+            # Add an exception
+            locations."/noredirect".return = "200 'foo'";
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    webserver.wait_for_unit("nginx")
+    webserver.wait_for_open_port(80)
+
+    webserver.succeed("curl --fail -si http://localhost/alf | grep '^Location:.*/alf'")
+    webserver.fail("curl --fail -si http://localhost/noredirect | grep '^Location:'")
+  '';
+}
diff --git a/nixos/tests/nginx/grpc-error-pages.nix b/nixos/tests/nginx/grpc-error-pages.nix
new file mode 100644
index 000000000000..559b6471e360
--- /dev/null
+++ b/nixos/tests/nginx/grpc-error-pages.nix
@@ -0,0 +1,45 @@
+{
+  name ? "default",
+  mkPackage ? builtins.getAttr "default",
+  ...
+}:
+{
+  name = "nginx-grpc-error-pages-${name}";
+
+  containers = {
+    webserver =
+      { pkgs, ... }:
+      {
+        services.nginx = {
+          enable = true;
+          package = mkPackage pkgs;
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
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index a07179287d28..e2fde2fa5e95 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -320,12 +320,13 @@ mkDerivation {
         inherit (nixosTests.nginx.${flavor})
           basic
           etag
+          etag-compression
+          dynamic-modules
+          globalredirect
+          grpc-error-pages
           ;
         inherit (nixosTests)
           nginx-auth
-          nginx-dynamic-modules
-          nginx-etag-compression
-          nginx-globalredirect
           nginx-http3
           nginx-lua
           nginx-proxyprotocol
