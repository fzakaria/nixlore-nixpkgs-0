From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: add forgotten recurseIntoAttrs
Date: Sun, 22 Nov 2026 17:13:03 +0000
Message-ID: <591785.patch.66ab35c1584f@nixpkgs.nixlore.dev>
In-Reply-To: <591785@nixpkgs.nixlore.dev>
References: <591785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591785/commits/66ab35c1584fce291d860dbcaecaa59fa6181678
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/default.nix | 102 +++++++++++++++---------------
 1 file changed, 52 insertions(+), 50 deletions(-)

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 6e38d75380ad..b03f8cf81492 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -122,55 +122,57 @@ let
 
   genTests =
     attr: package:
-    lib.mapAttrs
-      (
-        name:
-        {
-          path,
-          flavor ? "nodes",
-        }:
-        runTest (
-          import path {
-            inherit
-              package
-              runTest
-              flavor
-              ;
-            name = "${attr}-${name}";
-            testBase = mkTestBase flavor;
-          }
+    lib.recurseIntoAttrs (
+      lib.mapAttrs
+        (
+          name:
+          {
+            path,
+            flavor ? "nodes",
+          }:
+          runTest (
+            import path {
+              inherit
+                package
+                runTest
+                flavor
+                ;
+              name = "${attr}-${name}";
+              testBase = mkTestBase flavor;
+            }
+          )
         )
-      )
-      {
-        basic = {
-          path = ./basic.nix;
-        };
-        home-bindmout = {
-          path = ./home-bindmount.nix;
-        };
-        home-mount = {
-          path = ./home-mount.nix;
-        };
-        with-declarative-redis-and-secrets = {
-          path = ./with-declarative-redis-and-secrets.nix;
-          flavor = "containers";
-        };
-        with-mysql-and-memcached = {
-          path = ./with-mysql-and-memcached.nix;
-          flavor = "containers";
-        };
-        with-postgresql-and-redis = {
-          path = ./with-postgresql-and-redis.nix;
-          flavor = "containers";
-        };
-        with-objectstore = {
-          path = ./with-objectstore.nix;
-          flavor = "containers";
-        };
-        with-mail = {
-          path = ./with-mail.nix;
-          flavor = "containers";
-        };
-      };
+        {
+          basic = {
+            path = ./basic.nix;
+          };
+          home-bindmout = {
+            path = ./home-bindmount.nix;
+          };
+          home-mount = {
+            path = ./home-mount.nix;
+          };
+          with-declarative-redis-and-secrets = {
+            path = ./with-declarative-redis-and-secrets.nix;
+            flavor = "containers";
+          };
+          with-mysql-and-memcached = {
+            path = ./with-mysql-and-memcached.nix;
+            flavor = "containers";
+          };
+          with-postgresql-and-redis = {
+            path = ./with-postgresql-and-redis.nix;
+            flavor = "containers";
+          };
+          with-objectstore = {
+            path = ./with-objectstore.nix;
+            flavor = "containers";
+          };
+          with-mail = {
+            path = ./with-mail.nix;
+            flavor = "containers";
+          };
+        }
+    );
 in
-lib.mapAttrs genTests packages
+lib.recurseIntoAttrs (lib.mapAttrs genTests packages)
