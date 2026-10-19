From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] nixosTests.nginx-variants: remove
Date: Mon, 19 Oct 2026 16:44:39 +0000
Message-ID: <576042.patch.9ad2ccf7de46@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/9ad2ccf7de46bc1f7acd3697ccf7c93217db1819
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have sufficient coverage with the other tests. Instead, inistantiate
`basic` for all other tests.
---
 nixos/tests/all-tests.nix               |  1 -
 nixos/tests/nginx-variants.nix          | 32 -------------------------
 pkgs/servers/http/angie/default.nix     |  1 -
 pkgs/servers/http/nginx/generic.nix     |  1 -
 pkgs/servers/http/openresty/default.nix |  1 -
 5 files changed, 36 deletions(-)
 delete mode 100644 nixos/tests/nginx-variants.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f5576e006659..6a8564fc53ed 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1272,7 +1272,6 @@ in
   nghttpx = runTest ./nghttpx.nix;
   nginx = import ./nginx { inherit lib runTest; };
   nginx-http3 = import ./nginx-http3.nix { inherit pkgs runTest; };
-  nginx-variants = import ./nginx-variants.nix { inherit runTest; };
   nifi = runTestOn [ "x86_64-linux" ] ./web-apps/nifi.nix;
   nimdow = runTest ./nimdow.nix;
   nipap = runTest ./web-apps/nipap.nix;
diff --git a/nixos/tests/nginx-variants.nix b/nixos/tests/nginx-variants.nix
deleted file mode 100644
index cd32130b76be..000000000000
--- a/nixos/tests/nginx-variants.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ runTest }:
-builtins.listToAttrs (
-  map
-    (packageName: {
-      name = packageName;
-      value = runTest {
-        name = "nginx-variant-${packageName}";
-
-        nodes.machine =
-          { pkgs, ... }:
-          {
-            services.nginx = {
-              enable = true;
-              virtualHosts.localhost.locations."/".return = "200 'foo'";
-              package = pkgs.${packageName};
-            };
-          };
-
-        testScript = ''
-          machine.wait_for_unit("nginx")
-          machine.wait_for_open_port(80)
-          machine.succeed('test "$(curl -fvvv http://localhost/)" = foo')
-        '';
-      };
-    })
-    [
-      "angie"
-      "nginxStable"
-      "nginxMainline"
-      "openresty"
-    ]
-)
diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 26d86c0a69a5..5066137fc59f 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -32,7 +32,6 @@ callPackage ../nginx/generic.nix args rec {
   '';
 
   passthru.tests = nixosTests.angie // {
-    angie = nixosTests.nginx-variants.angie;
     angie-api = nixosTests.angie-api;
     angie-http3 = nixosTests.nginx-http3.angie;
   };
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 8ea482b65140..60efd30380ca 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -341,7 +341,6 @@ mkDerivation {
         inherit (nixosTests)
           nginx-http3
           ;
-        variants = lib.recurseIntoAttrs nixosTests.nginx-variants;
         acme-integration = nixosTests.acme.nginx;
         acme-integration-without-reload = nixosTests.acme.nginx-without-reload;
       };
diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 8ee111453306..39a1d952de7a 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -83,7 +83,6 @@ callPackage ../nginx/generic.nix args rec {
   passthru = {
     tests = nixosTests.openresty // {
       inherit (nixosTests) openresty-lua;
-      inherit (nixosTests.nginx-variants) openresty;
     };
     updateScript = lib.getExe (writeShellApplication {
       name = "openresty-update";
