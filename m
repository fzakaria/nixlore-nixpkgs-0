From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/acme: introduce new test nginx without reload
Date: Tue, 23 Sep 2025 13:41:15 +0000
Message-ID: <445544.patch.b76c36dcdc45@nixpkgs.nixlore.dev>
In-Reply-To: <445544@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544/commits/b76c36dcdc4502bb5837abeeb505f0e60bef5c90
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/acme/default.nix        | 54 ++++++++++++++++++-----------
 pkgs/servers/http/nginx/generic.nix |  1 +
 2 files changed, 34 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/acme/default.nix b/nixos/tests/acme/default.nix
index 2faca3a0b842..6ec14191c2ed 100644
--- a/nixos/tests/acme/default.nix
+++ b/nixos/tests/acme/default.nix
@@ -1,6 +1,26 @@
-{ runTest }:
+{ lib, runTest }:
 let
   domain = "example.test";
+  nginxBaseModule = {
+    services.nginx = {
+      enable = true;
+      logError = "stderr info";
+      # This tests a number of things at once:
+      #   - Self-signed certs are in place before the webserver startup
+      #   - Nginx is started before acme renewal is attempted
+      #   - useACMEHost behaves as expected
+      #   - acmeFallbackHost behaves as expected
+      virtualHosts.default = {
+        default = true;
+        addSSL = true;
+        useACMEHost = "proxied.example.test";
+        acmeFallbackHost = "localhost:8080";
+      };
+    };
+    specialisation.nullroot.configuration = {
+      services.nginx.virtualHosts."nullroot.${domain}".acmeFallbackHost = "localhost:8081";
+    };
+  };
 in
 {
   http01-builtin = runTest ./http01-builtin.nix;
@@ -11,26 +31,18 @@ in
       inherit domain;
       serverName = "nginx";
       group = "nginx";
-      baseModule = {
-        services.nginx = {
-          enable = true;
-          enableReload = true;
-          logError = "stderr info";
-          # This tests a number of things at once:
-          #   - Self-signed certs are in place before the webserver startup
-          #   - Nginx is started before acme renewal is attempted
-          #   - useACMEHost behaves as expected
-          #   - acmeFallbackHost behaves as expected
-          virtualHosts.default = {
-            default = true;
-            addSSL = true;
-            useACMEHost = "proxied.example.test";
-            acmeFallbackHost = "localhost:8080";
-          };
-        };
-        specialisation.nullroot.configuration = {
-          services.nginx.virtualHosts."nullroot.${domain}".acmeFallbackHost = "localhost:8081";
-        };
+      baseModule = lib.recursiveUpdate nginxBaseModule {
+        services.nginx.enableReload = true;
+      };
+    }
+  );
+  nginx-without-reload = runTest (
+    import ./webserver.nix {
+      inherit domain;
+      serverName = "nginx";
+      group = "nginx";
+      baseModule = lib.recursiveUpdate nginxBaseModule {
+        services.nginx.enableReload = false;
       };
     }
   );
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index ac58212aed82..9e3eaa8548cd 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -298,6 +298,7 @@ stdenv.mkDerivation {
         ;
       variants = lib.recurseIntoAttrs nixosTests.nginx-variants;
       acme-integration = nixosTests.acme.nginx;
+      acme-integration-without-reload = nixosTests.acme.nginx-without-reload;
     }
     // passthru.tests;
   };
