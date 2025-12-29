From: "Imran Iqbal" <imran@imraniqbal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stash: Fix default auth config + add tests
Date: Mon, 29 Dec 2025 01:51:56 +0000
Message-ID: <474937.patch.f73bc30f22b3@nixpkgs.nixlore.dev>
In-Reply-To: <474937@nixpkgs.nixlore.dev>
References: <474937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474937/commits/f73bc30f22b3b7e15914aa0e1ccc045c8e88cc6c
X-GitHub-Login: imran-iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default configuration has both username and passwordFile being
defined to null. However if you try and use this you run into the
following error:

```
error: cannot coerce null to a string: null
```

from the `password=$(< ${cfg.passwordFile})` line.

If I try to write an empty file using pkgs.writeFile then I run into the
error here:
https://github.com/NixOS/nixpkgs/blob/f560ccec6b1116b22e6ed15f4c510997d99d5852/nixos/modules/services/web-apps/stash.nix#L472

I have also added a test by trying to copy what caddy.nix is doing via
this comment:
https://discourse.nixos.org/t/test-configuration-change-with-vm-test/69511/2

I also updated an example for one of the options as it uses lowercase
attributes not uppercase.

I assume the tests work as I do not get an error when running nix-build,
but if I revert my change to the ExecStartPre section the coerce error
gets raised.
---
 nixos/modules/services/web-apps/stash.nix |  6 ++--
 nixos/tests/stash.nix                     | 41 +++++++++++++++++------
 2 files changed, 33 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 72d4d67cd6cf..092a9b728afc 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -116,8 +116,8 @@ let
           {
             stash = [
               {
-                Path = "/media/drive/videos";
-                ExcludeImage = true;
+                path = "/media/drive/videos";
+                excludeImage = true;
               }
             ];
           }
@@ -514,7 +514,7 @@ in
               install -d ${cfg.settings.generated}
               if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
                 env \
-                  password=$(< ${cfg.passwordFile}) \
+                  ${optionalString (cfg.passwordFile != null) "password=$(< ${cfg.passwordFile}) \\"}
                   jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
                   sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile}) \
                   ${lib.getExe pkgs.yq-go} '
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 838a5e8a43c6..979fe5f7b085 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -4,7 +4,7 @@ import ./make-test-python.nix (
     port = 1234;
     dataDir = "/stash";
   in
-  { pkgs, ... }:
+  { pkgs, lib, ... }:
   {
     name = "stash";
     meta.maintainers = pkgs.stash.meta.maintainers;
@@ -63,18 +63,37 @@ import ./make-test-python.nix (
           stash = [ { path = "/srv"; } ];
         };
       };
+
+      specialisation.default-empty-auth.configuration = {
+        services.stash = {
+          username = lib.mkForce null;
+          passwordFile = lib.mkForce null;
+        };
+      };
+
     };
 
-    testScript = ''
-      machine.wait_for_unit("stash.service")
-      machine.wait_for_open_port(${toString port}, "${host}")
-      machine.succeed("curl --fail http://${host}:${toString port}/")
+    testScript =
+      { nodes, ... }:
+      let
+        defaultEmptyAuth = "${nodes.machine.system.build.toplevel}/specialisation/default-empty-auth";
+      in
+      ''
+        machine.wait_for_unit("stash.service")
+        machine.wait_for_open_port(${toString port}, "${host}")
+        machine.succeed("curl --fail http://${host}:${toString port}/")
+
+        with subtest("Test plugins/scrapers"):
+          with subtest("mutable plugins directory should not exist"):
+            machine.fail("test -d ${dataDir}/plugins")
+          with subtest("mutable scrapers directory should exist and scraper FTV should be linked"):
+            machine.succeed("test -L ${dataDir}/scrapers/FTV")
 
-      with subtest("Test plugins/scrapers"):
-        with subtest("mutable plugins directory should not exist"):
-          machine.fail("test -d ${dataDir}/plugins")
-        with subtest("mutable scrapers directory should exist and scraper FTV should be linked"):
-          machine.succeed("test -L ${dataDir}/scrapers/FTV")
-    '';
+        with subtest("Test with default null username and password"):
+          machine.succeed("${defaultEmptyAuth}/bin/switch-to-configuration test")
+          machine.wait_for_unit("stash.service")
+          machine.wait_for_open_port(${toString port}, "${host}")
+          machine.succeed("curl --fail http://${host}:${toString port}/")
+      '';
   }
 )
