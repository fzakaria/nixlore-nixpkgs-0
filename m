From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/nextcloud: restructure tests
Date: Sat, 14 Nov 2026 18:40:45 +0000
Message-ID: <588299.patch.7979d496ce67@nixpkgs.nixlore.dev>
In-Reply-To: <588299@nixpkgs.nixlore.dev>
References: <588299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588299/commits/7979d496ce67c60293137b176d71de66dd3f956a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have `nixosTests.nextcloud.nextcloudXY.*`. This is much less
unhinged than the attr filtering.
---
 nixos/tests/nextcloud/default.nix             | 40 +++++++++----------
 .../ne/nextcloud-notify_push/package.nix      |  4 +-
 pkgs/servers/nextcloud/default.nix            |  4 +-
 3 files changed, 23 insertions(+), 25 deletions(-)

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 293b8e221dab..d95e902d03c7 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -7,6 +7,7 @@
 with pkgs.lib;
 
 let
+  inherit (pkgs) lib;
   baseModule =
     { config, ... }:
     {
@@ -121,32 +122,31 @@ let
             };
         }
       ];
-
-      callNextcloudTest =
-        path:
-        let
-          name = "${removeSuffix ".nix" (baseNameOf path)}${toString version}";
-        in
-        nameValuePair name (
+    in
+    lib.nameValuePair "nextcloud${toString version}" (
+      lib.mapAttrs
+        (
+          name:
+          path:
           import path {
             inherit system pkgs testBase;
             name = "nextcloud-${name}";
           }
-        );
-    in
-    map callNextcloudTest [
-      ./basic.nix
-      ./home-bindmount.nix
-      ./home-mount.nix
-      ./with-declarative-redis-and-secrets.nix
-      ./with-mysql-and-memcached.nix
-      ./with-postgresql-and-redis.nix
-      ./with-objectstore.nix
-      ./with-mail.nix
-    ];
+        )
+        {
+          basic = ./basic.nix;
+          home-bindmout = ./home-bindmount.nix;
+          home-mount = ./home-mount.nix;
+          with-declarative-redis-and-secrets = ./with-declarative-redis-and-secrets.nix;
+          with-mysql-and-memcached = ./with-mysql-and-memcached.nix;
+          with-postgresql-and-redis = ./with-postgresql-and-redis.nix;
+          with-objectstore = ./with-objectstore.nix;
+          with-mail = ./with-mail.nix;
+        }
+    );
 in
 listToAttrs (
-  concatMap genTests [
+  map genTests [
     33
     34
     35
diff --git a/pkgs/by-name/ne/nextcloud-notify_push/package.nix b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
index 48ce67865531..18ae85789e93 100644
--- a/pkgs/by-name/ne/nextcloud-notify_push/package.nix
+++ b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
@@ -60,8 +60,8 @@ rustPlatform.buildRustPackage rec {
       };
     };
     tests =
-      lib.filterAttrs (
-        key: lib.const (lib.hasPrefix "with-postgresql-and-redis" key)
+      lib.mapAttrs' (
+        k: { with-postgresql-and-redis, ... }: lib.nameValuePair k with-postgresql-and-redis
       ) nixosTests.nextcloud
       // {
         inherit test_client;
diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 27ef2606cfba..6711bc2ab97c 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -37,9 +37,7 @@ let
       '';
 
       passthru = {
-        tests = lib.filterAttrs (
-          key: _: (lib.hasSuffix (lib.versions.major version) key)
-        ) nixosTests.nextcloud;
+        tests = nixosTests.nextcloud."nextcloud${lib.versions.major version}";
         inherit packages;
       };
 
