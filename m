From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] nixosTests.nginx.etag*: migrate to new testing structure
Date: Mon, 19 Oct 2026 16:44:29 +0000
Message-ID: <576042.patch.574006d5a92e@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/574006d5a92edbde774daf843840289fd8424da2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |   2 -
 nixos/tests/nginx-etag-compression.nix |  50 -----------
 nixos/tests/nginx-etag.nix             | 111 -----------------------
 nixos/tests/nginx/default.nix          |   2 +
 nixos/tests/nginx/etag-compression.nix |  55 ++++++++++++
 nixos/tests/nginx/etag.nix             | 116 +++++++++++++++++++++++++
 pkgs/servers/http/nginx/generic.nix    |   2 +-
 7 files changed, 174 insertions(+), 164 deletions(-)
 delete mode 100644 nixos/tests/nginx-etag-compression.nix
 delete mode 100644 nixos/tests/nginx-etag.nix
 create mode 100644 nixos/tests/nginx/etag-compression.nix
 create mode 100644 nixos/tests/nginx/etag.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9a123cd90bc3..2c1322afac7a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1273,8 +1273,6 @@ in
   nginx-auth = runTest ./nginx-auth.nix;
   nginx-compression = runTest ./nginx-compression.nix;
   nginx-dynamic-modules = runTest ./nginx-dynamic-modules.nix;
-  nginx-etag = runTest ./nginx-etag.nix;
-  nginx-etag-compression = runTest ./nginx-etag-compression.nix;
   nginx-globalredirect = runTest ./nginx-globalredirect.nix;
   nginx-grpc-error-pages = runTest ./nginx-grpc-error-pages.nix;
   nginx-http3 = import ./nginx-http3.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/nginx-etag-compression.nix b/nixos/tests/nginx-etag-compression.nix
deleted file mode 100644
index a194c6fd26b4..000000000000
--- a/nixos/tests/nginx-etag-compression.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ ... }:
-{
-  name = "nginx-etag-compression";
-
-  nodes.machine =
-    { pkgs, lib, ... }:
-    {
-      services.nginx = {
-        enable = true;
-        recommendedGzipSettings = true;
-        virtualHosts.default = {
-          root = pkgs.runCommandLocal "testdir" { } ''
-            mkdir "$out"
-            cat > "$out/index.html" <<EOF
-            Hello, world!
-            Hello, world!
-            Hello, world!
-            Hello, world!
-            Hello, world!
-            Hello, world!
-            Hello, world!
-            Hello, world!
-            EOF
-            ${pkgs.gzip}/bin/gzip -k "$out/index.html"
-          '';
-        };
-      };
-    };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      machine.wait_for_unit("nginx")
-      machine.wait_for_open_port(80)
-
-      etag_plain = machine.succeed("curl -s -w'%header{etag}' -o/dev/null -H 'Accept-encoding:' http://127.0.0.1/")
-      etag_gzip = machine.succeed("curl -s -w'%header{etag}' -o/dev/null -H 'Accept-encoding:gzip' http://127.0.0.1/")
-
-      with subtest("different representations have different etags"):
-        assert etag_plain != etag_gzip, f"etags should differ: {etag_plain} == {etag_gzip}"
-
-      with subtest("etag for uncompressed response is reproducible"):
-        etag_plain_repeat = machine.succeed("curl -s -w'%header{etag}' -o/dev/null -H 'Accept-encoding:' http://127.0.0.1/")
-        assert etag_plain == etag_plain_repeat, f"etags should be the same: {etag_plain} != {etag_plain_repeat}"
-
-      with subtest("etag for compressed response is reproducible"):
-        etag_gzip_repeat = machine.succeed("curl -s -w'%header{etag}' -o/dev/null -H 'Accept-encoding:gzip' http://127.0.0.1/")
-        assert etag_gzip == etag_gzip_repeat, f"etags should be the same: {etag_gzip} != {etag_gzip_repeat}"
-    '';
-}
diff --git a/nixos/tests/nginx-etag.nix b/nixos/tests/nginx-etag.nix
deleted file mode 100644
index a6ced2eba537..000000000000
--- a/nixos/tests/nginx-etag.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{ ... }:
-{
-  name = "nginx-etag";
-
-  nodes = {
-    server =
-      { pkgs, lib, ... }:
-      {
-        networking.firewall.enable = false;
-        services.nginx.enable = true;
-        services.nginx.virtualHosts.server = {
-          root = pkgs.runCommandLocal "testdir" { } ''
-            mkdir "$out"
-            cat > "$out/test.js" <<EOF
-            document.getElementById('foobar').setAttribute('foo', 'bar');
-            EOF
-            cat > "$out/index.html" <<EOF
-            <!DOCTYPE html>
-            <div id="foobar">test</div>
-            <script src="test.js"></script>
-            EOF
-          '';
-        };
-
-        specialisation.pass-checks.configuration = {
-          services.nginx.virtualHosts.server = {
-            root = lib.mkForce (
-              pkgs.runCommandLocal "testdir2" { } ''
-                mkdir "$out"
-                cat > "$out/test.js" <<EOF
-                document.getElementById('foobar').setAttribute('foo', 'yay');
-                EOF
-                cat > "$out/index.html" <<EOF
-                <!DOCTYPE html>
-                <div id="foobar">test</div>
-                <script src="test.js"></script>
-                EOF
-              ''
-            );
-          };
-        };
-      };
-
-    client =
-      { pkgs, lib, ... }:
-      {
-        environment.systemPackages =
-          let
-            testRunner =
-              pkgs.writers.writePython3Bin "test-runner"
-                {
-                  libraries = [ pkgs.python3Packages.selenium ];
-                }
-                ''
-                  import os
-                  import shutil
-                  import time
-
-                  from selenium.webdriver import Firefox
-                  from selenium.webdriver.firefox.options import Options
-                  from selenium.webdriver.firefox.service import Service
-
-                  service = Service(shutil.which("geckodriver"))
-
-                  options = Options()
-                  options.add_argument('--headless')
-                  driver = Firefox(options=options, service=service)
-
-                  driver.implicitly_wait(20)
-                  driver.get('http://server/')
-                  driver.find_element('xpath', '//div[@foo="bar"]')
-                  open('/tmp/passed_stage1', 'w')
-
-                  while not os.path.exists('/tmp/proceed'):
-                      time.sleep(0.5)
-
-                  driver.get('http://server/')
-                  driver.find_element('xpath', '//div[@foo="yay"]')
-                  open('/tmp/passed', 'w')
-                '';
-          in
-          [
-            pkgs.firefox-unwrapped
-            pkgs.geckodriver
-            testRunner
-          ];
-      };
-  };
-
-  testScript =
-    { nodes, ... }:
-    let
-      inherit (nodes.server.system.build) toplevel;
-      newSystem = "${toplevel}/specialisation/pass-checks";
-    in
-    ''
-      start_all()
-
-      server.wait_for_unit("nginx.service")
-      client.wait_for_unit("multi-user.target")
-      client.execute("test-runner >&2 &")
-      client.wait_for_file("/tmp/passed_stage1")
-
-      server.succeed(
-          "${newSystem}/bin/switch-to-configuration test >&2"
-      )
-      client.succeed("touch /tmp/proceed")
-
-      client.wait_for_file("/tmp/passed")
-    '';
-}
diff --git a/nixos/tests/nginx/default.nix b/nixos/tests/nginx/default.nix
index 926ce3448576..afa3bd1d0e3b 100644
--- a/nixos/tests/nginx/default.nix
+++ b/nixos/tests/nginx/default.nix
@@ -15,6 +15,8 @@ recurseIntoAttrs (
     in
     mapAttrs (const callTest) {
       basic = ./basic.nix;
+      etag = ./etag.nix;
+      etag-compression = ./etag-compression.nix;
     }
   ) packages
 )
diff --git a/nixos/tests/nginx/etag-compression.nix b/nixos/tests/nginx/etag-compression.nix
new file mode 100644
index 000000000000..218c754eecfd
--- /dev/null
+++ b/nixos/tests/nginx/etag-compression.nix
@@ -0,0 +1,55 @@
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-etag-compression-${name}";
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      services.nginx = {
+        enable = true;
+        package = mkPackage pkgs;
+        recommendedGzipSettings = true;
+        virtualHosts.default = {
+          root = pkgs.runCommandLocal "testdir" { } ''
+            mkdir "$out"
+            cat > "$out/index.html" <<EOF
+            Hello, world!
+            Hello, world!
+            Hello, world!
+            Hello, world!
+            Hello, world!
+            Hello, world!
+            Hello, world!
+            Hello, world!
+            EOF
+            ${pkgs.gzip}/bin/gzip -k "$out/index.html"
+          '';
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      machine.wait_for_unit("nginx")
+      machine.wait_for_open_port(80)
+
+      etag_plain = machine.succeed("curl -s -w'%header{etag}' -o/dev/null -H 'Accept-encoding:' http://127.0.0.1/")
+      etag_gzip = machine.succeed("curl -s -w'%header{etag}' -o/dev/null -H 'Accept-encoding:gzip' http://127.0.0.1/")
+
+      with subtest("different representations have different etags"):
+        assert etag_plain != etag_gzip, f"etags should differ: {etag_plain} == {etag_gzip}"
+
+      with subtest("etag for uncompressed response is reproducible"):
+        etag_plain_repeat = machine.succeed("curl -s -w'%header{etag}' -o/dev/null -H 'Accept-encoding:' http://127.0.0.1/")
+        assert etag_plain == etag_plain_repeat, f"etags should be the same: {etag_plain} != {etag_plain_repeat}"
+
+      with subtest("etag for compressed response is reproducible"):
+        etag_gzip_repeat = machine.succeed("curl -s -w'%header{etag}' -o/dev/null -H 'Accept-encoding:gzip' http://127.0.0.1/")
+        assert etag_gzip == etag_gzip_repeat, f"etags should be the same: {etag_gzip} != {etag_gzip_repeat}"
+    '';
+}
diff --git a/nixos/tests/nginx/etag.nix b/nixos/tests/nginx/etag.nix
new file mode 100644
index 000000000000..1748acb75845
--- /dev/null
+++ b/nixos/tests/nginx/etag.nix
@@ -0,0 +1,116 @@
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-etag-${name}";
+
+  nodes = {
+    server =
+      { pkgs, lib, ... }:
+      {
+        networking.firewall.enable = false;
+        services.nginx.enable = true;
+        services.nginx.package = mkPackage pkgs;
+        services.nginx.virtualHosts.server = {
+          root = pkgs.runCommandLocal "testdir" { } ''
+            mkdir "$out"
+            cat > "$out/test.js" <<EOF
+            document.getElementById('foobar').setAttribute('foo', 'bar');
+            EOF
+            cat > "$out/index.html" <<EOF
+            <!DOCTYPE html>
+            <div id="foobar">test</div>
+            <script src="test.js"></script>
+            EOF
+          '';
+        };
+
+        specialisation.pass-checks.configuration = {
+          services.nginx.virtualHosts.server = {
+            root = lib.mkForce (
+              pkgs.runCommandLocal "testdir2" { } ''
+                mkdir "$out"
+                cat > "$out/test.js" <<EOF
+                document.getElementById('foobar').setAttribute('foo', 'yay');
+                EOF
+                cat > "$out/index.html" <<EOF
+                <!DOCTYPE html>
+                <div id="foobar">test</div>
+                <script src="test.js"></script>
+                EOF
+              ''
+            );
+          };
+        };
+      };
+
+    client =
+      { pkgs, lib, ... }:
+      {
+        environment.systemPackages =
+          let
+            testRunner =
+              pkgs.writers.writePython3Bin "test-runner"
+                {
+                  libraries = [ pkgs.python3Packages.selenium ];
+                }
+                ''
+                  import os
+                  import shutil
+                  import time
+
+                  from selenium.webdriver import Firefox
+                  from selenium.webdriver.firefox.options import Options
+                  from selenium.webdriver.firefox.service import Service
+
+                  service = Service(shutil.which("geckodriver"))
+
+                  options = Options()
+                  options.add_argument('--headless')
+                  driver = Firefox(options=options, service=service)
+
+                  driver.implicitly_wait(20)
+                  driver.get('http://server/')
+                  driver.find_element('xpath', '//div[@foo="bar"]')
+                  open('/tmp/passed_stage1', 'w')
+
+                  while not os.path.exists('/tmp/proceed'):
+                      time.sleep(0.5)
+
+                  driver.get('http://server/')
+                  driver.find_element('xpath', '//div[@foo="yay"]')
+                  open('/tmp/passed', 'w')
+                '';
+          in
+          [
+            pkgs.firefox-unwrapped
+            pkgs.geckodriver
+            testRunner
+          ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      inherit (nodes.server.system.build) toplevel;
+      newSystem = "${toplevel}/specialisation/pass-checks";
+    in
+    ''
+      start_all()
+
+      server.wait_for_unit("nginx.service")
+      client.wait_for_unit("multi-user.target")
+      client.execute("test-runner >&2 &")
+      client.wait_for_file("/tmp/passed_stage1")
+
+      server.succeed(
+          "${newSystem}/bin/switch-to-configuration test >&2"
+      )
+      client.succeed("touch /tmp/proceed")
+
+      client.wait_for_file("/tmp/passed")
+    '';
+}
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 26b48225d7e5..a07179287d28 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -319,11 +319,11 @@ mkDerivation {
       passthru.tests or {
         inherit (nixosTests.nginx.${flavor})
           basic
+          etag
           ;
         inherit (nixosTests)
           nginx-auth
           nginx-dynamic-modules
-          nginx-etag
           nginx-etag-compression
           nginx-globalredirect
           nginx-http3
