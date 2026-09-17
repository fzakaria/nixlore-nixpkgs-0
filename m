From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/searx: fix and split into two tests
Date: Thu, 17 Sep 2026 14:44:14 +0000
Message-ID: <564242.patch.8f8427b12ecb@nixpkgs.nixlore.dev>
In-Reply-To: <564242@nixpkgs.nixlore.dev>
References: <564242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564242/commits/8f8427b12ecb6934607ba87d2bbd2a0d5f45d633
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/searx.nix     | 172 +++++++++++++++++++-------------------
 2 files changed, 89 insertions(+), 85 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 418d7e9e964a..19457401b059 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1674,7 +1674,7 @@ in
   scx-loader = runTest ./scx-loader.nix;
   sddm = import ./sddm.nix { inherit runTest; };
   sdl3 = runTest ./sdl3.nix;
-  searx = runTest ./searx.nix;
+  searx = import ./searx.nix { inherit pkgs runTest; };
   seatd = runTest ./seatd.nix;
   seerr = runTest ./seerr.nix;
   selfoss = runTest ./selfoss.nix;
diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index b402e6de775a..29f1c2c33041 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -1,103 +1,107 @@
-{ lib, pkgs, ... }:
+{ pkgs, runTest }:
 
 {
-  name = "searx";
-  meta = with lib.maintainers; {
-    maintainers = [
-      SuperSandro2000
-      _999eagle
-    ];
-  };
 
-  # basic setup: searx running the built-in webserver
-  nodes.base = {
-    services.searx = {
-      enable = true;
-      environmentFile = pkgs.writeText "secrets" ''
-        SEARX_SECRET_KEY = somesecret
-      '';
+  # searx running the built-in webserver
+  basic = runTest {
+    name = "searx-basic";
+    meta.maintainers = pkgs.searxng.meta.maintainers;
 
-      settings = {
-        engines = [
-          {
-            name = "startpage";
-            shortcut = "start";
-          }
-        ];
-        plugins = { };
-        server = {
-          port = "8080";
-          bind_address = "0.0.0.0";
-          secret_key = "$SEARX_SECRET_KEY";
+    nodes.machine = {
+      services.searx = {
+        enable = true;
+        environmentFile = pkgs.writeText "secrets" ''
+          SEARX_SECRET_KEY = somesecret
+        '';
+
+        settings = {
+          engines = [
+            {
+              name = "startpage";
+              shortcut = "start";
+            }
+          ];
+          plugins = { };
+          server = {
+            port = "8080";
+            bind_address = "0.0.0.0";
+            secret_key = "$SEARX_SECRET_KEY";
+          };
         };
       };
+
     };
 
+    testScript = ''
+      with subtest("Settings have been merged"):
+          machine.wait_for_unit("searx-init")
+          machine.wait_for_file("/run/searx/settings.yml")
+          output = machine.succeed(
+              "${pkgs.yq-go}/bin/yq eval"
+              " '.engines[] | select(.name==\"startpage\") | .shortcut'"
+              " /run/searx/settings.yml"
+          ).strip()
+          assert output == "start", "Settings not merged"
+
+      with subtest("Environment variables have been substituted"):
+          machine.succeed("grep -q somesecret /run/searx/settings.yml")
+          machine.copy_from_machine("/run/searx/settings.yml")
+
+      with subtest("Basic setup is working"):
+          machine.wait_for_open_port(8080)
+          machine.wait_for_unit("searx")
+          machine.succeed(
+              "${pkgs.curl}/bin/curl --fail http://localhost:8080"
+          )
+    '';
   };
 
-  # fancy setup: run in uWSGI and use nginx as proxy
-  nodes.fancy =
-    { config, lib, ... }:
-    {
-      services.searx = {
-        enable = true;
-        settings = {
-          plugins = { };
-          server.secret_key = "somesecret";
-        };
+  # searx running in uWSGI with nginx as proxy
+  fancy = runTest {
+    name = "searx-fancy";
+    meta.maintainers = pkgs.searxng.meta.maintainers;
+
+    nodes.fancy =
+      { config, lib, ... }:
+      {
+        services.searx = {
+          enable = true;
+          settings = {
+            plugins = { };
+            server.secret_key = "somesecret";
+          };
 
-        configureNginx = true;
-        domain = "localhost";
-        uwsgiConfig = {
-          # use /searx as url "mountpoint"
-          mount = "/searx=searx.webapp:application";
-          module = "";
-          manage-script-name = true;
+          configureNginx = true;
+          domain = "localhost";
+          uwsgiConfig = {
+            # use /searx as url "mountpoint"
+            mount = "/searx=searx.webapp:application";
+            module = "";
+            manage-script-name = true;
+          };
         };
-      };
 
-      services.nginx.virtualHosts.${config.services.searx.domain} = {
-        locations = {
-          "/static/" = lib.mkForce { };
-          "/searx/static/".alias = "${config.services.searx.package}/share/static/";
+        services.nginx.virtualHosts.${config.services.searx.domain} = {
+          locations = {
+            "/static/" = lib.mkForce { };
+            "/searx/static/".alias = "${config.services.searx.package}/share/static/";
+          };
         };
       };
-    };
-
-  testScript = ''
-    base.start()
 
-    with subtest("Settings have been merged"):
-        base.wait_for_unit("searx-init")
-        base.wait_for_file("/run/searx/settings.yml")
-        output = base.succeed(
-            "${pkgs.yq-go}/bin/yq eval"
-            " '.engines[] | select(.name==\"startpage\") | .shortcut'"
-            " /run/searx/settings.yml"
-        ).strip()
-        assert output == "start", "Settings not merged"
+    testScript = ''
+      with subtest("Nginx+uWSGI setup is working"):
+          fancy.wait_for_open_port(80)
+          fancy.wait_for_unit("uwsgi")
+          fancy.succeed(
+              "${pkgs.curl}/bin/curl --fail http://localhost/searx >&2"
+          )
 
-    with subtest("Environment variables have been substituted"):
-        base.succeed("grep -q somesecret /run/searx/settings.yml")
-        base.copy_from_machine("/run/searx/settings.yml")
-
-    with subtest("Basic setup is working"):
-        base.wait_for_open_port(8080)
-        base.wait_for_unit("searx")
-        base.succeed(
-            "${pkgs.curl}/bin/curl --fail http://localhost:8080"
-        )
-        base.shutdown()
+      with subtest("Static files are served"):
+          fancy.succeed(
+              "${pkgs.curl}/bin/curl --fail http://localhost/searx/static/themes/simple/img/favicon.svg >&2"
+          )
+    '';
+  };
 
-    with subtest("Nginx+uWSGI setup is working"):
-        fancy.start()
-        fancy.wait_for_open_port(80)
-        fancy.wait_for_unit("uwsgi")
-        fancy.succeed(
-            "${pkgs.curl}/bin/curl --fail http://localhost/searx >&2"
-        )
-        fancy.succeed(
-            "${pkgs.curl}/bin/curl --fail http://localhost/searx/static/themes/simple/js/searxng.core.min.js >&2"
-        )
-  '';
 }
