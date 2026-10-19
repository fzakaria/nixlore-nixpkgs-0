From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] nixosTests.nginx-{auth,lua,status-page,tmpdir,unix-socket}: move to new structure
Date: Mon, 19 Oct 2026 16:44:34 +0000
Message-ID: <576042.patch.5d90d42b6310@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/5d90d42b6310239b9f520cb5cdbefe39cbfa1d56
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  5 --
 nixos/tests/nginx-auth.nix          | 52 ------------------
 nixos/tests/nginx-lua.nix           | 37 -------------
 nixos/tests/nginx-status-page.nix   | 79 ---------------------------
 nixos/tests/nginx-tmpdir.nix        | 63 ---------------------
 nixos/tests/nginx-unix-socket.nix   | 39 -------------
 nixos/tests/nginx/auth.nix          | 57 +++++++++++++++++++
 nixos/tests/nginx/default.nix       |  5 ++
 nixos/tests/nginx/lua.nix           | 43 +++++++++++++++
 nixos/tests/nginx/status-page.nix   | 85 +++++++++++++++++++++++++++++
 nixos/tests/nginx/tmpdir.nix        | 68 +++++++++++++++++++++++
 nixos/tests/nginx/unix-socket.nix   | 44 +++++++++++++++
 pkgs/servers/http/nginx/generic.nix |  9 +--
 13 files changed, 307 insertions(+), 279 deletions(-)
 delete mode 100644 nixos/tests/nginx-auth.nix
 delete mode 100644 nixos/tests/nginx-lua.nix
 delete mode 100644 nixos/tests/nginx-status-page.nix
 delete mode 100644 nixos/tests/nginx-tmpdir.nix
 delete mode 100644 nixos/tests/nginx-unix-socket.nix
 create mode 100644 nixos/tests/nginx/auth.nix
 create mode 100644 nixos/tests/nginx/lua.nix
 create mode 100644 nixos/tests/nginx/status-page.nix
 create mode 100644 nixos/tests/nginx/tmpdir.nix
 create mode 100644 nixos/tests/nginx/unix-socket.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8a626ee7beef..89aa0838c49a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1270,16 +1270,11 @@ in
   nfs4 = handleTest ./nfs { version = 4; };
   nghttpx = runTest ./nghttpx.nix;
   nginx = import ./nginx { inherit lib runTest; };
-  nginx-auth = runTest ./nginx-auth.nix;
   nginx-http3 = import ./nginx-http3.nix { inherit pkgs runTest; };
-  nginx-lua = runTest ./nginx-lua.nix;
   nginx-mime = runTest ./nginx-mime.nix;
   nginx-proxyprotocol = runTest ./nginx-proxyprotocol/default.nix;
   nginx-pubhtml = runTest ./nginx-pubhtml.nix;
   nginx-sso = runTest ./nginx-sso.nix;
-  nginx-status-page = runTest ./nginx-status-page.nix;
-  nginx-tmpdir = runTest ./nginx-tmpdir.nix;
-  nginx-unix-socket = runTest ./nginx-unix-socket.nix;
   nginx-variants = import ./nginx-variants.nix { inherit runTest; };
   nifi = runTestOn [ "x86_64-linux" ] ./web-apps/nifi.nix;
   nimdow = runTest ./nimdow.nix;
diff --git a/nixos/tests/nginx-auth.nix b/nixos/tests/nginx-auth.nix
deleted file mode 100644
index 1042eee2e0ab..000000000000
--- a/nixos/tests/nginx-auth.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "nginx-auth";
-
-  nodes = {
-    webserver =
-      { pkgs, lib, ... }:
-      {
-        services.nginx =
-          let
-            root = pkgs.runCommand "testdir" { } ''
-              mkdir "$out"
-              echo hello world > "$out/index.html"
-            '';
-          in
-          {
-            enable = true;
-
-            virtualHosts.lockedroot = {
-              inherit root;
-              basicAuth.alice = "pwofa";
-            };
-
-            virtualHosts.lockedsubdir = {
-              inherit root;
-              locations."/sublocation/" = {
-                alias = "${root}/";
-                basicAuth.bob = "pwofb";
-              };
-            };
-          };
-      };
-  };
-
-  testScript = ''
-    webserver.wait_for_unit("nginx")
-    webserver.wait_for_open_port(80)
-
-    webserver.fail("curl --fail --resolve lockedroot:80:127.0.0.1 http://lockedroot")
-    webserver.succeed(
-        "curl --fail --resolve lockedroot:80:127.0.0.1 http://alice:pwofa@lockedroot"
-    )
-
-    webserver.succeed("curl --fail --resolve lockedsubdir:80:127.0.0.1 http://lockedsubdir")
-    webserver.fail(
-        "curl --fail --resolve lockedsubdir:80:127.0.0.1 http://lockedsubdir/sublocation/index.html"
-    )
-    webserver.succeed(
-        "curl --fail --resolve lockedsubdir:80:127.0.0.1 http://bob:pwofb@lockedsubdir/sublocation/index.html"
-    )
-  '';
-}
diff --git a/nixos/tests/nginx-lua.nix b/nixos/tests/nginx-lua.nix
deleted file mode 100644
index 8159882a7d5c..000000000000
--- a/nixos/tests/nginx-lua.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, ... }:
-{
-  name = "nginx-lua";
-
-  meta.maintainers = [ lib.maintainers.kranzes ];
-
-  nodes.machine = {
-    services.nginx = {
-      enable = true;
-      lua = {
-        enable = true;
-        extraPackages = p: [
-          p.lua-resty-lrucache
-          p.lua-cjson
-        ];
-      };
-      virtualHosts."localhost".locations."/" = {
-        extraConfig = ''
-          default_type text/plain;
-          content_by_lua_block {
-            local cache = require("resty.lrucache").new(8)
-            cache:set("greeting", require("cjson").decode('"Hello world!"'))
-            ngx.say((cache:get("greeting")))
-          }
-        '';
-      };
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("nginx")
-    machine.wait_for_open_port(80)
-
-    response = machine.wait_until_succeeds("curl -fsS http://127.0.0.1/").strip()
-    assert response == "Hello world!", f"Expected 'Hello world!', got '{response}'"
-  '';
-}
diff --git a/nixos/tests/nginx-status-page.nix b/nixos/tests/nginx-status-page.nix
deleted file mode 100644
index 312cfadfd4a8..000000000000
--- a/nixos/tests/nginx-status-page.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "nginx-status-page";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ h7x4 ];
-  };
-
-  nodes = {
-    webserver =
-      { ... }:
-      {
-        virtualisation.vlans = [ 1 ];
-
-        networking = {
-          useNetworkd = true;
-          useDHCP = false;
-          firewall.enable = false;
-        };
-
-        systemd.network.networks."01-eth1" = {
-          name = "eth1";
-          networkConfig.Address = "10.0.0.1/24";
-        };
-
-        services.nginx = {
-          enable = true;
-          statusPage = true;
-          virtualHosts."localhost".locations."/index.html".return = "200 'hello world\n'";
-        };
-
-        environment.systemPackages = with pkgs; [ curl ];
-      };
-
-    client =
-      { ... }:
-      {
-        virtualisation.vlans = [ 1 ];
-
-        networking = {
-          useNetworkd = true;
-          useDHCP = false;
-          firewall.enable = false;
-        };
-
-        systemd.network.networks."01-eth1" = {
-          name = "eth1";
-          networkConfig.Address = "10.0.0.2/24";
-        };
-
-        environment.systemPackages = with pkgs; [ curl ];
-      };
-  };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      start_all()
-
-      webserver.wait_for_unit("nginx")
-      webserver.wait_for_open_port(80)
-
-      def expect_http_code(node, code, url):
-          http_code = node.succeed(f"curl -w '%{{http_code}}' '{url}'")
-          assert http_code.split("\n")[-1].strip() == code, \
-            f"expected {code} but got following response:\n{http_code}"
-
-      with subtest("localhost can access status page"):
-          expect_http_code(webserver, "200", "http://localhost/nginx_status")
-
-      with subtest("localhost can access other page"):
-          expect_http_code(webserver, "200", "http://localhost/index.html")
-
-      with subtest("client can not access status page"):
-          expect_http_code(client, "403", "http://10.0.0.1/nginx_status")
-
-      with subtest("client can access other page"):
-          expect_http_code(client, "200", "http://10.0.0.1/index.html")
-    '';
-}
diff --git a/nixos/tests/nginx-tmpdir.nix b/nixos/tests/nginx-tmpdir.nix
deleted file mode 100644
index d9dd2adefdfb..000000000000
--- a/nixos/tests/nginx-tmpdir.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-let
-  dst-dir = "/run/nginx-test-tmpdir-uploads";
-in
-{ ... }:
-{
-  name = "nginx-tmpdir";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      environment.etc."tmpfiles.d/nginx-uploads.conf".text = "d ${dst-dir} 0755 nginx nginx 1d";
-
-      # overwrite the tmp.conf with a short age, there will be a duplicate line info from systemd-tmpfiles in the log
-      systemd.tmpfiles.rules = [
-        "q /tmp 1777 root root 1min"
-      ];
-
-      services.nginx.enable = true;
-      # simple upload service using the nginx client body temp path
-      services.nginx.virtualHosts = {
-        localhost = {
-          locations."~ ^/upload/([0-9a-zA-Z-.]*)$" = {
-            extraConfig = ''
-              alias ${dst-dir}/$1;
-              client_body_in_file_only clean;
-              dav_methods PUT;
-              create_full_put_path on;
-              dav_access group:rw all:r;
-            '';
-          };
-        };
-      };
-    };
-
-  testScript = ''
-    machine.wait_for_unit("nginx")
-    machine.wait_for_open_port(80)
-
-    with subtest("Needed prerequisite --http-client-body-temp-path=/tmp/nginx_client_body and private temp"):
-      machine.succeed("touch /tmp/systemd-private-*-nginx.service-*/tmp/nginx_client_body")
-
-    with subtest("Working upload of test setup"):
-      machine.succeed("curl -X PUT http://localhost/upload/test1 --fail --data-raw 'Raw data 1'")
-      machine.succeed('test "$(cat ${dst-dir}/test1)" = "Raw data 1"')
-
-    # let the tmpfiles clean service do its job
-    machine.succeed("touch /tmp/touched")
-    machine.wait_until_succeeds(
-      "sleep 15 && systemctl start systemd-tmpfiles-clean.service && [ ! -f /tmp/touched ]",
-      timeout=150
-    )
-
-    with subtest("Working upload after cleaning"):
-      machine.succeed("curl -X PUT http://localhost/upload/test2 --fail --data-raw 'Raw data 2'")
-      machine.succeed('test "$(cat ${dst-dir}/test2)" = "Raw data 2"')
-
-    # manually remove the nginx temp dir
-    machine.succeed("rm -r --interactive=never /tmp/systemd-private-*-nginx.service-*/tmp/nginx_client_body")
-
-    with subtest("Broken upload after manual temp dir removal"):
-      machine.fail("curl -X PUT http://localhost/upload/test3 --fail --data-raw 'Raw data 3'")
-  '';
-}
diff --git a/nixos/tests/nginx-unix-socket.nix b/nixos/tests/nginx-unix-socket.nix
deleted file mode 100644
index d6949227d3be..000000000000
--- a/nixos/tests/nginx-unix-socket.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ ... }:
-let
-  defaultNginxSocketPath = "/var/run/nginx/default-test.sock";
-  nginxSocketPath = "/var/run/nginx/test.sock";
-in
-{
-  name = "nginx-unix-socket";
-
-  nodes = {
-    webserver =
-      { pkgs, lib, ... }:
-      {
-        services.nginx = {
-          enable = true;
-
-          defaultListen = [ { addr = "unix:${defaultNginxSocketPath}"; } ];
-          virtualHosts.defaultLocalhost = {
-            serverName = "defaultLocalhost";
-            locations."/default".return = "200 'bar'";
-          };
-
-          virtualHosts.localhost = {
-            serverName = "localhost";
-            listen = [ { addr = "unix:${nginxSocketPath}"; } ];
-            locations."/test".return = "200 'foo'";
-          };
-        };
-      };
-  };
-
-  testScript = ''
-    webserver.wait_for_unit("nginx")
-    webserver.wait_for_open_unix_socket("${defaultNginxSocketPath}", timeout=1)
-    webserver.wait_for_open_unix_socket("${nginxSocketPath}", timeout=1)
-
-    webserver.succeed("curl --fail --silent --unix-socket '${defaultNginxSocketPath}' http://defaultLocalhost/default | grep '^bar$'")
-    webserver.succeed("curl --fail --silent --unix-socket '${nginxSocketPath}' http://localhost/test | grep '^foo$'")
-  '';
-}
diff --git a/nixos/tests/nginx/auth.nix b/nixos/tests/nginx/auth.nix
new file mode 100644
index 000000000000..86e3e07d8794
--- /dev/null
+++ b/nixos/tests/nginx/auth.nix
@@ -0,0 +1,57 @@
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-auth-${name}";
+
+  containers = {
+    webserver =
+      { pkgs, lib, ... }:
+      {
+        services.nginx =
+          let
+            root = pkgs.runCommand "testdir" { } ''
+              mkdir "$out"
+              echo hello world > "$out/index.html"
+            '';
+          in
+          {
+            enable = true;
+            package = mkPackage pkgs;
+
+            virtualHosts.lockedroot = {
+              inherit root;
+              basicAuth.alice = "pwofa";
+            };
+
+            virtualHosts.lockedsubdir = {
+              inherit root;
+              locations."/sublocation/" = {
+                alias = "${root}/";
+                basicAuth.bob = "pwofb";
+              };
+            };
+          };
+      };
+  };
+
+  testScript = ''
+    webserver.wait_for_unit("nginx")
+    webserver.wait_for_open_port(80)
+
+    webserver.fail("curl --fail --resolve lockedroot:80:127.0.0.1 http://lockedroot")
+    webserver.succeed(
+        "curl --fail --resolve lockedroot:80:127.0.0.1 http://alice:pwofa@lockedroot"
+    )
+
+    webserver.succeed("curl --fail --resolve lockedsubdir:80:127.0.0.1 http://lockedsubdir")
+    webserver.fail(
+        "curl --fail --resolve lockedsubdir:80:127.0.0.1 http://lockedsubdir/sublocation/index.html"
+    )
+    webserver.succeed(
+        "curl --fail --resolve lockedsubdir:80:127.0.0.1 http://bob:pwofb@lockedsubdir/sublocation/index.html"
+    )
+  '';
+}
diff --git a/nixos/tests/nginx/default.nix b/nixos/tests/nginx/default.nix
index 8e60785c6194..91a0c8daa4cf 100644
--- a/nixos/tests/nginx/default.nix
+++ b/nixos/tests/nginx/default.nix
@@ -14,6 +14,7 @@ recurseIntoAttrs (
       callTest = path: runTest (import path { inherit mkPackage name lib; });
     in
     mapAttrs (const callTest) {
+      auth = ./auth.nix;
       basic = ./basic.nix;
       compression = ./compression.nix;
       etag = ./etag.nix;
@@ -21,10 +22,14 @@ recurseIntoAttrs (
       globalredirect = ./globalredirect.nix;
       dynamic-modules = ./dynamic-modules.nix;
       grpc-error-pages = ./grpc-error-pages.nix;
+      lua = ./lua.nix;
       modsecurity = ./modsecurity.nix;
       moreheaders = ./moreheaders.nix;
       njs = ./njs.nix;
       otel = ./otel.nix;
+      status-page = ./status-page.nix;
+      tmpdir = ./tmpdir.nix;
+      unix-socket = ./unix-socket.nix;
     }
   ) packages
 )
diff --git a/nixos/tests/nginx/lua.nix b/nixos/tests/nginx/lua.nix
new file mode 100644
index 000000000000..a1c868c9500a
--- /dev/null
+++ b/nixos/tests/nginx/lua.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-lua-${name}";
+
+  meta.maintainers = [ lib.maintainers.kranzes ];
+
+  nodes.machine = { pkgs, ... }: {
+    services.nginx = {
+      enable = true;
+      package = mkPackage pkgs;
+      lua = {
+        enable = true;
+        extraPackages = p: [
+          p.lua-resty-lrucache
+          p.lua-cjson
+        ];
+      };
+      virtualHosts."localhost".locations."/" = {
+        extraConfig = ''
+          default_type text/plain;
+          content_by_lua_block {
+            local cache = require("resty.lrucache").new(8)
+            cache:set("greeting", require("cjson").decode('"Hello world!"'))
+            ngx.say((cache:get("greeting")))
+          }
+        '';
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("nginx")
+    machine.wait_for_open_port(80)
+
+    response = machine.wait_until_succeeds("curl -fsS http://127.0.0.1/").strip()
+    assert response == "Hello world!", f"Expected 'Hello world!', got '{response}'"
+  '';
+}
diff --git a/nixos/tests/nginx/status-page.nix b/nixos/tests/nginx/status-page.nix
new file mode 100644
index 000000000000..39bc766ead50
--- /dev/null
+++ b/nixos/tests/nginx/status-page.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  name ? "default",
+  mkPackage ? builtins.getAttr "nginx",
+  ...
+}:
+{
+  name = "nginx-status-page-${name}";
+  meta = with lib.maintainers; {
+    maintainers = [ h7x4 ];
+  };
+
+  nodes = {
+    webserver =
+      { pkgs, ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          firewall.enable = false;
+        };
+
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.1/24";
+        };
+
+        services.nginx = {
+          enable = true;
+          package = mkPackage pkgs;
+          statusPage = true;
+          virtualHosts."localhost".locations."/index.html".return = "200 'hello world\n'";
+        };
+
+        environment.systemPackages = with pkgs; [ curl ];
+      };
+
+    client =
+      { pkgs, ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          firewall.enable = false;
+        };
+
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.2/24";
+        };
+
+        environment.systemPackages = with pkgs; [ curl ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
+
+      webserver.wait_for_unit("nginx")
+      webserver.wait_for_open_port(80)
+
+      def expect_http_code(node, code, url):
+          http_code = node.succeed(f"curl -w '%{{http_code}}' '{url}'")
+          assert http_code.split("\n")[-1].strip() == code, \
+            f"expected {code} but got following response:\n{http_code}"
+
+      with subtest("localhost can access status page"):
+          expect_http_code(webserver, "200", "http://localhost/nginx_status")
+
+      with subtest("localhost can access other page"):
+          expect_http_code(webserver, "200", "http://localhost/index.html")
+
+      with subtest("client can not access status page"):
+          expect_http_code(client, "403", "http://10.0.0.1/nginx_status")
+
+      with subtest("client can access other page"):
+          expect_http_code(client, "200", "http://10.0.0.1/index.html")
+    '';
+}
diff --git a/nixos/tests/nginx/tmpdir.nix b/nixos/tests/nginx/tmpdir.nix
new file mode 100644
index 000000000000..27fb1f530985
--- /dev/null
+++ b/nixos/tests/nginx/tmpdir.nix
@@ -0,0 +1,68 @@
+let
+  dst-dir = "/run/nginx-test-tmpdir-uploads";
+in
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+{
+  name = "nginx-tmpdir-${name}";
+
+  containers.machine =
+    { pkgs, ... }:
+    {
+      environment.etc."tmpfiles.d/nginx-uploads.conf".text = "d ${dst-dir} 0755 nginx nginx 1d";
+
+      # overwrite the tmp.conf with a short age, there will be a duplicate line info from systemd-tmpfiles in the log
+      systemd.tmpfiles.rules = [
+        "q /tmp 1777 root root 1min"
+      ];
+
+      services.nginx.enable = true;
+      services.nginx.package = mkPackage pkgs;
+      # simple upload service using the nginx client body temp path
+      services.nginx.virtualHosts = {
+        localhost = {
+          locations."~ ^/upload/([0-9a-zA-Z-.]*)$" = {
+            extraConfig = ''
+              alias ${dst-dir}/$1;
+              client_body_in_file_only clean;
+              dav_methods PUT;
+              create_full_put_path on;
+              dav_access group:rw all:r;
+            '';
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("nginx")
+    machine.wait_for_open_port(80)
+
+    with subtest("Needed prerequisite --http-client-body-temp-path=/tmp/nginx_client_body and private temp"):
+      machine.succeed("touch /tmp/systemd-private-*-nginx.service-*/tmp/nginx_client_body")
+
+    with subtest("Working upload of test setup"):
+      machine.succeed("curl -X PUT http://localhost/upload/test1 --fail --data-raw 'Raw data 1'")
+      machine.succeed('test "$(cat ${dst-dir}/test1)" = "Raw data 1"')
+
+    # let the tmpfiles clean service do its job
+    machine.succeed("touch /tmp/touched")
+    machine.wait_until_succeeds(
+      "sleep 15 && systemctl start systemd-tmpfiles-clean.service && [ ! -f /tmp/touched ]",
+      timeout=150
+    )
+
+    with subtest("Working upload after cleaning"):
+      machine.succeed("curl -X PUT http://localhost/upload/test2 --fail --data-raw 'Raw data 2'")
+      machine.succeed('test "$(cat ${dst-dir}/test2)" = "Raw data 2"')
+
+    # manually remove the nginx temp dir
+    machine.succeed("rm -r --interactive=never /tmp/systemd-private-*-nginx.service-*/tmp/nginx_client_body")
+
+    with subtest("Broken upload after manual temp dir removal"):
+      machine.fail("curl -X PUT http://localhost/upload/test3 --fail --data-raw 'Raw data 3'")
+  '';
+}
diff --git a/nixos/tests/nginx/unix-socket.nix b/nixos/tests/nginx/unix-socket.nix
new file mode 100644
index 000000000000..b1e65ebe0c5b
--- /dev/null
+++ b/nixos/tests/nginx/unix-socket.nix
@@ -0,0 +1,44 @@
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  ...
+}:
+let
+  defaultNginxSocketPath = "/var/run/nginx/default-test.sock";
+  nginxSocketPath = "/var/run/nginx/test.sock";
+in
+{
+  name = "nginx-unix-socket-${name}";
+
+  containers = {
+    webserver =
+      { pkgs, lib, ... }:
+      {
+        services.nginx = {
+          enable = true;
+          package = mkPackage pkgs;
+
+          defaultListen = [ { addr = "unix:${defaultNginxSocketPath}"; } ];
+          virtualHosts.defaultLocalhost = {
+            serverName = "defaultLocalhost";
+            locations."/default".return = "200 'bar'";
+          };
+
+          virtualHosts.localhost = {
+            serverName = "localhost";
+            listen = [ { addr = "unix:${nginxSocketPath}"; } ];
+            locations."/test".return = "200 'foo'";
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    webserver.wait_for_unit("nginx")
+    webserver.wait_for_open_unix_socket("${defaultNginxSocketPath}", timeout=1)
+    webserver.wait_for_open_unix_socket("${nginxSocketPath}", timeout=1)
+
+    webserver.succeed("curl --fail --silent --unix-socket '${defaultNginxSocketPath}' http://defaultLocalhost/default | grep '^bar$'")
+    webserver.succeed("curl --fail --silent --unix-socket '${nginxSocketPath}' http://localhost/test | grep '^foo$'")
+  '';
+}
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 81cdc9f94166..bcf741c67b14 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -318,26 +318,27 @@ mkDerivation {
     tests =
       passthru.tests or {
         inherit (nixosTests.nginx.${flavor})
+          auth
           basic
           etag
           etag-compression
           dynamic-modules
           globalredirect
           grpc-error-pages
+          lua
           modsecurity
           moreheaders
           njs
           otel
+          status-page
+          tmpdir
+          unix-socket
           ;
         inherit (nixosTests)
-          nginx-auth
           nginx-http3
-          nginx-lua
           nginx-proxyprotocol
           nginx-pubhtml
           nginx-sso
-          nginx-status-page
-          nginx-unix-socket
           ;
         variants = lib.recurseIntoAttrs nixosTests.nginx-variants;
         acme-integration = nixosTests.acme.nginx;
