From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.redis: migrate to runTest
Date: Mon, 02 Feb 2026 16:45:11 +0000
Message-ID: <486325.patch.052fa434e9ca@nixpkgs.nixlore.dev>
In-Reply-To: <486325@nixpkgs.nixlore.dev>
References: <486325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486325/commits/052fa434e9cad4362367160101e32bfc1d76e793
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of https://github.com/NixOS/nixpkgs/issues/386873
---
 nixos/tests/all-tests.nix          |   9 +-
 nixos/tests/redis.nix              | 134 +++++++++++++----------------
 pkgs/by-name/va/valkey/package.nix |   2 +-
 3 files changed, 69 insertions(+), 76 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ea5d8f453797..fea4ae9183b2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1375,7 +1375,10 @@ in
   readeck = runTest ./readeck.nix;
   realm = runTest ./realm.nix;
   rebuilderd = runTest ./rebuilderd.nix;
-  redis = handleTest ./redis.nix { };
+  redis = runTest {
+    imports = [ ./redis.nix ] ;
+    _module.args.package = pkgs.redis;
+  };
   redlib = runTest ./redlib.nix;
   redmine = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./redmine.nix { };
   refind = runTest ./refind.nix;
@@ -1677,6 +1680,10 @@ in
   ustreamer = runTest ./ustreamer.nix;
   uwsgi = runTest ./uwsgi.nix;
   v2ray = runTest ./v2ray.nix;
+  valkey = runTest {
+    imports = [ ./redis.nix ];
+    _module.args.package = pkgs.valkey;
+  };
   varnish60 = runTest {
     imports = [ ./varnish.nix ];
     _module.args.package = pkgs.varnish60;
diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
index f878509bce35..91ccaf3f256b 100644
--- a/nixos/tests/redis.nix
+++ b/nixos/tests/redis.nix
@@ -1,88 +1,74 @@
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../../.. { inherit system config; },
-
-  lib ? pkgs.lib,
+  lib,
+  package,
+  ...
 }:
 let
-  makeTest = import ./make-test-python.nix;
   mkTestName =
     pkg: "${pkg.pname}_${builtins.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor pkg.version)}";
-  redisPackages = {
-    inherit (pkgs) redis valkey;
-  };
-  makeRedisTest =
-    {
-      package,
-      name ? mkTestName package,
-    }:
-    makeTest {
-      inherit name;
-      meta.maintainers = [
-        lib.maintainers.das_j
-        lib.maintainers.flokli
-        lib.maintainers.helsinki-Jo
-      ];
-
-      nodes = {
-        machine =
-          { lib, ... }:
+in
+{
+  name = mkTestName package;
+  meta.maintainers = [
+    lib.maintainers.das_j
+    lib.maintainers.flokli
+    lib.maintainers.helsinki-Jo
+  ];
 
-          {
-            services = {
-              redis = {
-                inherit package;
-                servers."".enable = true;
-                servers."test".enable = true;
-              };
-            };
+  nodes = {
+    machine =
+      { lib, ... }:
 
-            users.users = lib.listToAttrs (
-              map
-                (
-                  suffix:
-                  lib.nameValuePair "member${suffix}" {
-                    createHome = false;
-                    description = "A member of the redis${suffix} group";
-                    isNormalUser = true;
-                    extraGroups = [ "redis${suffix}" ];
-                  }
-                )
-                [
-                  ""
-                  "-test"
-                ]
-            );
+      {
+        services = {
+          redis = {
+            inherit package;
+            servers."".enable = true;
+            servers."test".enable = true;
           };
+        };
+
+        users.users = lib.listToAttrs (
+          map
+            (
+              suffix:
+              lib.nameValuePair "member${suffix}" {
+                createHome = false;
+                description = "A member of the redis${suffix} group";
+                isNormalUser = true;
+                extraGroups = [ "redis${suffix}" ];
+              }
+            )
+            [
+              ""
+              "-test"
+            ]
+        );
       };
+  };
 
-      testScript =
-        { nodes, ... }:
-        let
-          inherit (nodes.machine.services) redis;
-        in
-        ''
-          start_all()
-          machine.wait_for_unit("redis")
-          machine.wait_for_unit("redis-test")
+  testScript =
+    { nodes, ... }:
+    let
+      inherit (nodes.machine.services) redis;
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("redis")
+      machine.wait_for_unit("redis-test")
 
-          # The unnamed Redis server still opens a port for backward-compatibility
-          machine.wait_for_open_port(6379)
+      # The unnamed Redis server still opens a port for backward-compatibility
+      machine.wait_for_open_port(6379)
 
-          machine.wait_for_file("${redis.servers."".unixSocket}")
-          machine.wait_for_file("${redis.servers."test".unixSocket}")
+      machine.wait_for_file("${redis.servers."".unixSocket}")
+      machine.wait_for_file("${redis.servers."test".unixSocket}")
 
-          # The unix socket is accessible to the redis group
-          machine.succeed('su member -c "${pkgs.redis}/bin/redis-cli ping | grep PONG"')
-          machine.succeed('su member-test -c "${pkgs.redis}/bin/redis-cli ping | grep PONG"')
+      # The unix socket is accessible to the redis group
+      machine.succeed('su member -c "${package}/bin/redis-cli ping | grep PONG"')
+      machine.succeed('su member-test -c "${package}/bin/redis-cli ping | grep PONG"')
 
-          machine.succeed("${pkgs.redis}/bin/redis-cli ping | grep PONG")
-          machine.succeed("${pkgs.redis}/bin/redis-cli -s ${redis.servers."".unixSocket} ping | grep PONG")
-          machine.succeed("${pkgs.redis}/bin/redis-cli -s ${
-            redis.servers."test".unixSocket
-          } ping | grep PONG")
-        '';
-    };
-in
-lib.mapAttrs (_: package: makeRedisTest { inherit package; }) redisPackages
+      machine.succeed("${package}/bin/redis-cli ping | grep PONG")
+      machine.succeed("${package}/bin/redis-cli -s ${redis.servers."".unixSocket} ping | grep PONG")
+      machine.succeed("${package}/bin/redis-cli -s ${redis.servers."test".unixSocket} ping | grep PONG")
+    '';
+}
diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 76959d63576b..b6f9da780744 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests.redis = nixosTests.redis;
+    tests.valkey = nixosTests.valkey;
     serverBin = "valkey-server";
   };
 
