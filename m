From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] nginx: move test into per-package structure
Date: Mon, 19 Oct 2026 11:25:27 +0000
Message-ID: <575962.patch.c3fef3523594@nixpkgs.nixlore.dev>
In-Reply-To: <575962@nixpkgs.nixlore.dev>
References: <575962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575962/commits/c3fef3523594ea3804ededdeec073c59ca410a84
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such that we can test against stable & mainline. For greater coverage &
because it doesn't make sense to have tests for stable in
`nginxMainline.tests`.
---
 nixos/tests/all-tests.nix            |   2 +-
 nixos/tests/nginx.nix                | 150 -----------------------
 nixos/tests/nginx/basic.nix          | 171 +++++++++++++++++++++++++++
 nixos/tests/nginx/default.nix        |  20 ++++
 pkgs/servers/http/nginx/generic.nix  |   7 +-
 pkgs/servers/http/nginx/mainline.nix |   1 +
 pkgs/servers/http/nginx/stable.nix   |   1 +
 7 files changed, 199 insertions(+), 153 deletions(-)
 delete mode 100644 nixos/tests/nginx.nix
 create mode 100644 nixos/tests/nginx/basic.nix
 create mode 100644 nixos/tests/nginx/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 19ddf9ab9b64..fb452b6c93a2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1244,7 +1244,7 @@ in
   nfs3 = handleTest ./nfs { version = 3; };
   nfs4 = handleTest ./nfs { version = 4; };
   nghttpx = runTest ./nghttpx.nix;
-  nginx = runTest ./nginx.nix;
+  nginx = import ./nginx { inherit lib runTest; };
   nginx-auth = runTest ./nginx-auth.nix;
   nginx-compression = runTest ./nginx-compression.nix;
   nginx-dynamic-modules = runTest ./nginx-dynamic-modules.nix;
diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
deleted file mode 100644
index 8797da73a134..000000000000
--- a/nixos/tests/nginx.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-# verifies:
-#   1. nginx generates config file with shared http context definitions above
-#      generated virtual hosts config.
-#   2. whether the ETag header is properly generated whenever we're serving
-#      files in Nix store paths
-#   3. nginx doesn't restart on configuration changes (only reloads)
-{ ... }:
-{
-  name = "nginx";
-  meta = {
-    maintainers = [ ];
-  };
-
-  nodes = {
-    webserver =
-      { pkgs, lib, ... }:
-      {
-        services.nginx.enable = true;
-        services.nginx.commonHttpConfig = ''
-          log_format ceeformat '@cee: {"status":"$status",'
-            '"request_time":$request_time,'
-            '"upstream_response_time":$upstream_response_time,'
-            '"pipe":"$pipe","bytes_sent":$bytes_sent,'
-            '"connection":"$connection",'
-            '"remote_addr":"$remote_addr",'
-            '"host":"$host",'
-            '"timestamp":"$time_iso8601",'
-            '"request":"$request",'
-            '"http_referer":"$http_referer",'
-            '"upstream_addr":"$upstream_addr"}';
-        '';
-        services.nginx.virtualHosts."0.my.test" = {
-          extraConfig = ''
-            access_log syslog:server=unix:/dev/log,facility=user,tag=mytag,severity=info ceeformat;
-            location /favicon.ico { allow all; access_log off; log_not_found off; }
-          '';
-        };
-
-        services.nginx.virtualHosts.localhost = {
-          root = pkgs.runCommand "testdir" { } ''
-            mkdir "$out"
-            echo hello world > "$out/index.html"
-          '';
-        };
-
-        services.nginx.enableReload = true;
-
-        specialisation.etagSystem.configuration = {
-          services.nginx.virtualHosts.localhost = {
-            root = lib.mkForce (
-              pkgs.runCommand "testdir2" { } ''
-                mkdir "$out"
-                echo content changed > "$out/index.html"
-              ''
-            );
-          };
-        };
-
-        specialisation.justReloadSystem.configuration = {
-          services.nginx.virtualHosts."1.my.test".listen = [
-            {
-              addr = "127.0.0.1";
-              port = 8080;
-            }
-          ];
-        };
-
-        specialisation.reloadRestartSystem.configuration = {
-          services.nginx.package = pkgs.nginxMainline;
-        };
-
-        specialisation.reloadWithErrorsSystem.configuration = {
-          services.nginx.package = pkgs.nginxMainline;
-          services.nginx.virtualHosts."!@$$(#*%".locations."~@#*$*!)".proxyPass = ";;;";
-        };
-      };
-  };
-
-  testScript =
-    { nodes, ... }:
-    let
-      etagSystem = "${nodes.webserver.system.build.toplevel}/specialisation/etagSystem";
-      justReloadSystem = "${nodes.webserver.system.build.toplevel}/specialisation/justReloadSystem";
-      reloadRestartSystem = "${nodes.webserver.system.build.toplevel}/specialisation/reloadRestartSystem";
-      reloadWithErrorsSystem = "${nodes.webserver.system.build.toplevel}/specialisation/reloadWithErrorsSystem";
-    in
-    ''
-      url = "http://localhost/index.html"
-
-
-      def check_etag():
-          etag = webserver.succeed(
-              f'curl -v {url} 2>&1 | sed -n -e "s/^< etag: *//ip"'
-          ).rstrip()
-          http_code = webserver.succeed(
-              f"curl -w '%{{http_code}}' --head --fail -H 'If-None-Match: {etag}' {url}"
-          )
-          assert http_code.split("\n")[-1] == "304"
-
-          return etag
-
-
-      def wait_for_nginx_on_port(port):
-          webserver.wait_for_unit("nginx")
-          webserver.wait_for_open_port(port)
-
-
-      # nginx can be ready before multi-user.target, in which case switching to
-      # a different configuration might not realize it needs to restart nginx.
-      webserver.wait_for_unit("multi-user.target")
-
-      wait_for_nginx_on_port(80)
-
-      with subtest("check ETag if serving Nix store paths"):
-          old_etag = check_etag()
-          webserver.succeed(
-              "${etagSystem}/bin/switch-to-configuration test >&2"
-          )
-          wait_for_nginx_on_port(80)
-          new_etag = check_etag()
-          assert old_etag != new_etag
-
-      with subtest("config is reloaded on nixos-rebuild switch"):
-          webserver.succeed(
-              "${justReloadSystem}/bin/switch-to-configuration test >&2"
-          )
-          wait_for_nginx_on_port(8080)
-          webserver.fail("journalctl -u nginx | grep -q -i stopped")
-          webserver.succeed("journalctl -u nginx | grep -q -i reloaded")
-
-      with subtest("restart when nginx package changes"):
-          webserver.succeed(
-              "${reloadRestartSystem}/bin/switch-to-configuration test >&2"
-          )
-          wait_for_nginx_on_port(80)
-          webserver.succeed("journalctl -u nginx | grep -q -i stopped")
-
-      with subtest("nixos-rebuild --switch should fail when there are configuration errors"):
-          webserver.fail(
-              "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
-          )
-          webserver.succeed("[[ $(systemctl is-failed nginx-config-reload) == failed ]]")
-          webserver.succeed("[[ $(systemctl is-failed nginx) == active ]]")
-          # just to make sure operation is idempotent. During development I had a situation
-          # when first time it shows error, but stops showing it on subsequent rebuilds
-          webserver.fail(
-              "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
-          )
-    '';
-}
diff --git a/nixos/tests/nginx/basic.nix b/nixos/tests/nginx/basic.nix
new file mode 100644
index 000000000000..65d9ea872e04
--- /dev/null
+++ b/nixos/tests/nginx/basic.nix
@@ -0,0 +1,171 @@
+# verifies:
+#   1. nginx generates config file with shared http context definitions above
+#      generated virtual hosts config.
+#   2. whether the ETag header is properly generated whenever we're serving
+#      files in Nix store paths
+#   3. nginx doesn't restart on configuration changes (only reloads)
+{
+  mkPackage ? builtins.getAttr "nginx",
+  name ? "default",
+  lib,
+  ...
+}:
+{
+  name = "nginx-${name}";
+  meta = {
+    maintainers = with lib.maintainers; [ ma27 ];
+  };
+
+  nodes = {
+    webserver =
+      {
+        config,
+        pkgs,
+        lib,
+        ...
+      }:
+      {
+        services.nginx.enable = true;
+        services.nginx.package = mkPackage pkgs;
+        services.nginx.commonHttpConfig = ''
+          log_format ceeformat '@cee: {"status":"$status",'
+            '"request_time":$request_time,'
+            '"upstream_response_time":$upstream_response_time,'
+            '"pipe":"$pipe","bytes_sent":$bytes_sent,'
+            '"connection":"$connection",'
+            '"remote_addr":"$remote_addr",'
+            '"host":"$host",'
+            '"timestamp":"$time_iso8601",'
+            '"request":"$request",'
+            '"http_referer":"$http_referer",'
+            '"upstream_addr":"$upstream_addr"}';
+        '';
+        services.nginx.virtualHosts."0.my.test" = {
+          extraConfig = ''
+            access_log syslog:server=unix:/dev/log,facility=user,tag=mytag,severity=info ceeformat;
+            location /favicon.ico { allow all; access_log off; log_not_found off; }
+          '';
+        };
+
+        services.nginx.virtualHosts.localhost = {
+          root = pkgs.runCommand "testdir" { } ''
+            mkdir "$out"
+            echo hello world > "$out/index.html"
+          '';
+        };
+
+        services.nginx.enableReload = true;
+
+        specialisation = lib.mkMerge [
+          {
+            etagSystem.configuration = {
+              services.nginx.virtualHosts.localhost = {
+                root = lib.mkForce (
+                  pkgs.runCommand "testdir2" { } ''
+                    mkdir "$out"
+                    echo content changed > "$out/index.html"
+                  ''
+                );
+              };
+            };
+            justReloadSystem.configuration = {
+              services.nginx.virtualHosts."1.my.test".listen = [
+                {
+                  addr = "127.0.0.1";
+                  port = 8080;
+                }
+              ];
+            };
+          }
+          (lib.mkIf (config.services.nginx.package.flavor == "stable") {
+            reloadRestartSystem.configuration = {
+              services.nginx.package = lib.mkForce pkgs.nginxMainline;
+            };
+
+            reloadWithErrorsSystem.configuration = {
+              services.nginx.package = lib.mkForce pkgs.nginxMainline;
+              services.nginx.virtualHosts."!@$$(#*%".locations."~@#*$*!)".proxyPass = ";;;";
+            };
+          })
+        ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      etagSystem = "${nodes.webserver.system.build.toplevel}/specialisation/etagSystem";
+      justReloadSystem = "${nodes.webserver.system.build.toplevel}/specialisation/justReloadSystem";
+    in
+    ''
+      url = "http://localhost/index.html"
+
+
+      def check_etag():
+          etag = webserver.succeed(
+              f'curl -v {url} 2>&1 | sed -n -e "s/^< etag: *//ip"'
+          ).rstrip()
+          http_code = webserver.succeed(
+              f"curl -w '%{{http_code}}' --head --fail -H 'If-None-Match: {etag}' {url}"
+          )
+          assert http_code.split("\n")[-1] == "304"
+
+          return etag
+
+
+      def wait_for_nginx_on_port(port):
+          webserver.wait_for_unit("nginx")
+          webserver.wait_for_open_port(port)
+
+
+      # nginx can be ready before multi-user.target, in which case switching to
+      # a different configuration might not realize it needs to restart nginx.
+      webserver.wait_for_unit("multi-user.target")
+
+      wait_for_nginx_on_port(80)
+
+      with subtest("check ETag if serving Nix store paths"):
+          old_etag = check_etag()
+          webserver.succeed(
+              "${etagSystem}/bin/switch-to-configuration test >&2"
+          )
+          wait_for_nginx_on_port(80)
+          new_etag = check_etag()
+          assert old_etag != new_etag
+
+      with subtest("config is reloaded on nixos-rebuild switch"):
+          webserver.succeed(
+              "${justReloadSystem}/bin/switch-to-configuration test >&2"
+          )
+          wait_for_nginx_on_port(8080)
+          webserver.fail("journalctl -u nginx | grep -q -i stopped")
+          webserver.succeed("journalctl -u nginx | grep -q -i reloaded")
+
+      ${lib.optionalString (nodes.webserver.services.nginx.package.flavor == "stable") (
+        let
+          reloadRestartSystem = "${nodes.webserver.system.build.toplevel}/specialisation/reloadRestartSystem";
+          reloadWithErrorsSystem = "${nodes.webserver.system.build.toplevel}/specialisation/reloadWithErrorsSystem";
+        in
+        ''
+          with subtest("restart when nginx package changes"):
+              webserver.succeed(
+                  "${reloadRestartSystem}/bin/switch-to-configuration test >&2"
+              )
+              wait_for_nginx_on_port(80)
+              webserver.succeed("journalctl -u nginx | grep -q -i stopped")
+
+          with subtest("nixos-rebuild --switch should fail when there are configuration errors"):
+              webserver.fail(
+                  "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
+              )
+              webserver.succeed("[[ $(systemctl is-failed nginx-config-reload) == failed ]]")
+              webserver.succeed("[[ $(systemctl is-failed nginx) == active ]]")
+              # just to make sure operation is idempotent. During development I had a situation
+              # when first time it shows error, but stops showing it on subsequent rebuilds
+              webserver.fail(
+                  "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
+              )
+        ''
+      )}
+    '';
+}
diff --git a/nixos/tests/nginx/default.nix b/nixos/tests/nginx/default.nix
new file mode 100644
index 000000000000..926ce3448576
--- /dev/null
+++ b/nixos/tests/nginx/default.nix
@@ -0,0 +1,20 @@
+{ lib, runTest, ... }:
+let
+  inherit (lib) recurseIntoAttrs mapAttrs const;
+
+  packages = {
+    mainline = builtins.getAttr "nginxMainline";
+    stable = builtins.getAttr "nginxStable";
+  };
+in
+recurseIntoAttrs (
+  mapAttrs (
+    name: mkPackage:
+    let
+      callTest = path: runTest (import path { inherit mkPackage name lib; });
+    in
+    mapAttrs (const callTest) {
+      basic = ./basic.nix;
+    }
+  ) packages
+)
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 17c29bff7ef3..29e0e8e0e0d7 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -32,6 +32,7 @@ outer@{
   pname ? "nginx",
   version,
   nginxVersion ? version,
+  flavor ? "stable",
   src ? null, # defaults to upstream nginx ${version}
   hash ? null, # when not specifying src
   configureFlags ? [ ],
@@ -313,11 +314,13 @@ mkDerivation {
     postInstall + dynamicPost;
 
   passthru = {
-    inherit modules dynamicModules;
+    inherit modules dynamicModules flavor;
     tests =
       passthru.tests or {
+        inherit (nixosTests.nginx.${flavor})
+          basic
+          ;
         inherit (nixosTests)
-          nginx
           nginx-auth
           nginx-dynamic-modules
           nginx-etag
diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 953b95ff0c38..433699d6f168 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -3,4 +3,5 @@
 callPackage ./generic.nix args {
   version = "1.31.8";
   hash = "sha256-BlK3YLO3ctLsF7R8L8FdmpXm/jXNW4d+rcGmLZvHWvE=";
+  flavor = "mainline";
 }
diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 72e2e43222ad..23deb5c95659 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -3,4 +3,5 @@
 callPackage ./generic.nix args {
   version = "1.30.6";
   hash = "sha256-PPRvXtdQTUYBJYZre+qZ+zV/MdiH4uY7NVAzEOm4tsg=";
+  flavor = "stable";
 }
