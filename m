From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/nextcloud: allow nspawn tests, migrate with-declarative-redis-and-secrets
Date: Sat, 14 Nov 2026 18:40:49 +0000
Message-ID: <588299.patch.e8582d4da590@nixpkgs.nixlore.dev>
In-Reply-To: <588299@nixpkgs.nixlore.dev>
References: <588299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588299/commits/e8582d4da5905c5134c9669db5158cb7fd319994
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/default.nix             | 49 ++++++++++++++-----
 .../with-declarative-redis-and-secrets.nix    |  3 +-
 2 files changed, 38 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index d7899e96f691..4280b7d59a54 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -5,7 +5,8 @@
 }:
 
 let
-  testBase =
+  mkTestBase =
+    flavor:
     { config, pkgs, ... }:
     {
       imports = [
@@ -33,7 +34,7 @@ let
       # This needs to be a "secure" password, since the password_policy app is enabled after installation and will forbid "simple" passwords.
       adminpass = lib.mkDefault "+CVpTwaOEktxsFc6";
 
-      nodes = {
+      ${flavor} = {
         client = { ... }: { };
         nextcloud =
           { lib, ... }:
@@ -49,7 +50,7 @@ let
       };
 
       testScript =
-        args@{ nodes, ... }:
+        args@{ nodes, containers, ... }:
         let
           inherit (config) test-helpers;
           rclone = "${pkgs.writeShellScript "rclone" ''
@@ -123,27 +124,49 @@ let
     attr: package:
     lib.mapAttrs
       (
-        name: path:
+        name:
+        {
+          path,
+          flavor ? "nodes",
+        }:
         runTest (
           import path {
             inherit
-              testBase
               package
               runTest
+              flavor
               ;
             name = "${attr}-${name}";
+            testBase = mkTestBase flavor;
           }
         )
       )
       {
-        basic = ./basic.nix;
-        home-bindmout = ./home-bindmount.nix;
-        home-mount = ./home-mount.nix;
-        with-declarative-redis-and-secrets = ./with-declarative-redis-and-secrets.nix;
-        with-mysql-and-memcached = ./with-mysql-and-memcached.nix;
-        with-postgresql-and-redis = ./with-postgresql-and-redis.nix;
-        with-objectstore = ./with-objectstore.nix;
-        with-mail = ./with-mail.nix;
+        basic = {
+          path = ./basic.nix;
+        };
+        home-bindmout = {
+          path = ./home-bindmount.nix;
+        };
+        home-mount = {
+          path = ./home-mount.nix;
+        };
+        with-declarative-redis-and-secrets = {
+          path = ./with-declarative-redis-and-secrets.nix;
+          flavor = "containers";
+        };
+        with-mysql-and-memcached = {
+          path = ./with-mysql-and-memcached.nix;
+        };
+        with-postgresql-and-redis = {
+          path = ./with-postgresql-and-redis.nix;
+        };
+        with-objectstore = {
+          path = ./with-objectstore.nix;
+        };
+        with-mail = {
+          path = ./with-mail.nix;
+        };
       };
 in
 lib.mapAttrs genTests packages
diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
index 3552988a1087..859ebe8cb376 100644
--- a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
+++ b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
@@ -2,6 +2,7 @@
   name,
   testBase,
   package,
+  flavor ? "containers",
   ...
 }:
 
@@ -20,7 +21,7 @@ in
 
   imports = [ testBase ];
 
-  nodes = {
+  ${flavor} = {
     nextcloud =
       { config, pkgs, ... }:
       {
