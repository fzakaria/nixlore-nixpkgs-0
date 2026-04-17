From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Fix string conversion for http and https ports
Date: Fri, 17 Apr 2026 13:04:18 +0000
Message-ID: <507283.c4268210943@nixpkgs.nixlore.dev>
In-Reply-To: <507283@nixpkgs.nixlore.dev>
References: <507283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507283#issuecomment-4268210943
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was able to reproduce with

```console
$ git diff
diff --git i/nixos/tests/caddy.nix w/nixos/tests/caddy.nix
index ea59c1cf49b5..e6485d04713e 100644
--- i/nixos/tests/caddy.nix
+++ w/nixos/tests/caddy.nix
@@ -27,6 +27,12 @@
         '';
         services.caddy.enableReload = true;

+        specialisation.with-ports.configuration = {
+          services.caddy.httpPort = 8080;
+          services.caddy.virtualHosts = {
+            "http://localhost:8081" = { };
+          };
+        };
         specialisation.config-reload.configuration = {
           services.caddy.extraConfig = ''
             http://localhost:8080 {
@@ -93,6 +99,7 @@
   testScript =
     { nodes, ... }:
     let
+      withPorts = "${nodes.webserver.system.build.toplevel}/specialisation/with-ports";
       explicitConfigFile = "${nodes.webserver.system.build.toplevel}/specialisation/explicit-coi;
       justReloadSystem = "${nodes.webserver.system.build.toplevel}/specialisation/config-reload";
       multipleConfigs = "${nodes.webserver.system.build.toplevel}/specialisation/multiple-confi";
@@ -114,6 +121,13 @@
           webserver.fail("journalctl -u caddy | grep -q -i stopped")
           webserver.succeed("journalctl -u caddy | grep -q -i reloaded")

+      with subtest("config is reloaded on nixos-rebuild switch"):
+          webserver.succeed(
+              "${withPorts}/bin/switch-to-configuration test >&2"
+          )
+          webserver.wait_for_open_port(8080)
+          webserver.wait_for_open_port(8081)
+
       with subtest("multiple configs are correctly merged"):
           webserver.succeed(
               "${multipleConfigs}/bin/switch-to-configuration test >&2"
$ nom build .#caddy.tests.caddy
error:
       … while evaluating the attribute 'drvPath'
         at /home/ysun/Workspace/nixpkgs/lib/customisation.nix:445:7:
          444|     // {
          445|       drvPath =
             |       ^
          446|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `nodes.webserver.system.systemBuilderCommands':

       … while evaluating definitions from `/nix/store/r90va97pipg612pa3ssmbh0pln7lyqr4-source/ni:

       … while evaluating the option `nodes.webserver.specialisation.with-ports.configuration.sys:

       … while evaluating definitions from `/nix/store/r90va97pipg612pa3ssmbh0pln7lyqr4-source/ni:

       … while evaluating the option `nodes.webserver.specialisation.with-ports.configuration.ser:

       … while evaluating the option `nodes.webserver.specialisation.with-ports.configuration.ser:

       … while evaluating definitions from `/nix/store/r90va97pipg612pa3ssmbh0pln7lyqr4-source/ni:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce an integer to a string: 8080
```
