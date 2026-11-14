From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/nextcloud: inject package function into each subtest
Date: Sat, 14 Nov 2026 18:40:46 +0000
Message-ID: <588299.patch.88ba56a2e261@nixpkgs.nixlore.dev>
In-Reply-To: <588299@nixpkgs.nixlore.dev>
References: <588299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588299/commits/88ba56a2e261a1e36cf4af5b0baff9006e276ab6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/basic.nix               |  2 +
 nixos/tests/nextcloud/default.nix             | 77 +++++++++----------
 nixos/tests/nextcloud/home-bindmount.nix      |  2 +
 nixos/tests/nextcloud/home-mount.nix          |  2 +
 .../with-declarative-redis-and-secrets.nix    |  2 +
 nixos/tests/nextcloud/with-mail.nix           |  2 +
 .../nextcloud/with-mysql-and-memcached.nix    |  2 +
 nixos/tests/nextcloud/with-objectstore.nix    |  2 +
 .../nextcloud/with-postgresql-and-redis.nix   |  2 +
 9 files changed, 52 insertions(+), 41 deletions(-)

diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
index 523678971643..a30d63c69737 100644
--- a/nixos/tests/nextcloud/basic.nix
+++ b/nixos/tests/nextcloud/basic.nix
@@ -3,6 +3,7 @@
   pkgs,
   testBase,
   system,
+  package,
   ...
 }:
 
@@ -55,6 +56,7 @@ runTest (
 
           services.nextcloud = {
             enable = true;
+            package = package pkgs;
             config.dbtype = "sqlite";
             datadir = "/var/lib/nextcloud-data";
             autoUpdateApps = {
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index d95e902d03c7..6bf54c0daea2 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -8,7 +8,7 @@ with pkgs.lib;
 
 let
   inherit (pkgs) lib;
-  baseModule =
+  testBase =
     { config, ... }:
     {
       imports = [
@@ -109,46 +109,41 @@ let
         '';
     };
 
+  packages = lib.listToAttrs (
+    map
+      (
+        version:
+        let
+          attr = "nextcloud${toString version}";
+        in
+        lib.nameValuePair attr (builtins.getAttr attr)
+      )
+      [
+        33
+        34
+        35
+      ]
+  );
+
   genTests =
-    version:
-    let
-      testBase.imports = [
-        baseModule
-        {
-          nodes.nextcloud =
-            { pkgs, ... }:
-            {
-              services.nextcloud.package = pkgs.${"nextcloud${toString version}"};
-            };
+    attr: package:
+    lib.mapAttrs
+      (
+        name: path:
+        import path {
+          inherit system pkgs testBase package;
+          name = "${attr}-${name}";
         }
-      ];
-    in
-    lib.nameValuePair "nextcloud${toString version}" (
-      lib.mapAttrs
-        (
-          name:
-          path:
-          import path {
-            inherit system pkgs testBase;
-            name = "nextcloud-${name}";
-          }
-        )
-        {
-          basic = ./basic.nix;
-          home-bindmout = ./home-bindmount.nix;
-          home-mount = ./home-mount.nix;
-          with-declarative-redis-and-secrets = ./with-declarative-redis-and-secrets.nix;
-          with-mysql-and-memcached = ./with-mysql-and-memcached.nix;
-          with-postgresql-and-redis = ./with-postgresql-and-redis.nix;
-          with-objectstore = ./with-objectstore.nix;
-          with-mail = ./with-mail.nix;
-        }
-    );
+      )
+      {
+        basic = ./basic.nix;
+        home-bindmout = ./home-bindmount.nix;
+        home-mount = ./home-mount.nix;
+        with-declarative-redis-and-secrets = ./with-declarative-redis-and-secrets.nix;
+        with-mysql-and-memcached = ./with-mysql-and-memcached.nix;
+        with-postgresql-and-redis = ./with-postgresql-and-redis.nix;
+        with-objectstore = ./with-objectstore.nix;
+        with-mail = ./with-mail.nix;
+      };
 in
-listToAttrs (
-  map genTests [
-    33
-    34
-    35
-  ]
-)
+lib.mapAttrs genTests packages
diff --git a/nixos/tests/nextcloud/home-bindmount.nix b/nixos/tests/nextcloud/home-bindmount.nix
index a48882544508..13d171b9d2ff 100644
--- a/nixos/tests/nextcloud/home-bindmount.nix
+++ b/nixos/tests/nextcloud/home-bindmount.nix
@@ -3,6 +3,7 @@
   pkgs,
   testBase,
   system,
+  package,
   ...
 }:
 
@@ -48,6 +49,7 @@ runTest (
         pkgs.util-linux
       ];
       services.nextcloud = {
+        package = package pkgs;
         config.dbtype = "sqlite";
       };
     };
diff --git a/nixos/tests/nextcloud/home-mount.nix b/nixos/tests/nextcloud/home-mount.nix
index d69f1d59c92c..df9d4d9af02c 100644
--- a/nixos/tests/nextcloud/home-mount.nix
+++ b/nixos/tests/nextcloud/home-mount.nix
@@ -3,6 +3,7 @@
   pkgs,
   testBase,
   system,
+  package,
   ...
 }:
 
@@ -22,6 +23,7 @@ runTest (
       };
       services.nextcloud = {
         config.dbtype = "sqlite";
+        package = package pkgs;
         home = "/mnt/nextcloud";
       };
     };
diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
index 40e82a269623..13b25de5cc36 100644
--- a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
+++ b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
@@ -3,6 +3,7 @@
   pkgs,
   testBase,
   system,
+  package,
   ...
 }:
 
@@ -24,6 +25,7 @@ runTest (
         {
           environment.systemPackages = [ pkgs.jq ];
           services.nextcloud = {
+            package = package pkgs;
             caching = {
               apcu = false;
               redis = true;
diff --git a/nixos/tests/nextcloud/with-mail.nix b/nixos/tests/nextcloud/with-mail.nix
index 0a193ce76076..33eb9f960d1e 100644
--- a/nixos/tests/nextcloud/with-mail.nix
+++ b/nixos/tests/nextcloud/with-mail.nix
@@ -3,6 +3,7 @@
   pkgs,
   testBase,
   system,
+  package,
   ...
 }:
 with import ../../lib/testing-python.nix { inherit system pkgs; };
@@ -37,6 +38,7 @@ runTest (
           environment.etc."nextcloud/mail_smtppassword".text = "foobar";
 
           services.nextcloud = {
+            package = package pkgs;
             config.dbtype = "sqlite";
 
             settings = {
diff --git a/nixos/tests/nextcloud/with-mysql-and-memcached.nix b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
index f05dcd0a9835..222d257f9bc4 100644
--- a/nixos/tests/nextcloud/with-mysql-and-memcached.nix
+++ b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
@@ -3,6 +3,7 @@
   pkgs,
   testBase,
   system,
+  package,
   ...
 }:
 
@@ -21,6 +22,7 @@ runTest (
         { config, pkgs, ... }:
         {
           services.nextcloud = {
+            package = package pkgs;
             caching = {
               apcu = true;
               memcached = true;
diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
index 39235d4f1fc9..ce589db0a147 100644
--- a/nixos/tests/nextcloud/with-objectstore.nix
+++ b/nixos/tests/nextcloud/with-objectstore.nix
@@ -3,6 +3,7 @@
   pkgs,
   testBase,
   system,
+  package,
   ...
 }:
 
@@ -40,6 +41,7 @@ runTest (
           ...
         }:
         {
+          services.nextcloud.package = package pkgs;
           services.nextcloud.config.dbtype = "sqlite";
 
           environment.variables.AWS_CONFIG_FILE = awsCfg;
diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
index ed4eea689fd0..26bc8506cbd6 100644
--- a/nixos/tests/nextcloud/with-postgresql-and-redis.nix
+++ b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
@@ -3,6 +3,7 @@
   pkgs,
   testBase,
   system,
+  package,
   ...
 }:
 
@@ -26,6 +27,7 @@ runTest (
         {
           environment.systemPackages = [ pkgs.jq ];
           services.nextcloud = {
+            package = package pkgs;
             caching = {
               apcu = false;
               redis = true;
