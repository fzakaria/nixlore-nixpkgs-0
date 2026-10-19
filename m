From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixosTests.{angie,openresty}: init
Date: Mon, 19 Oct 2026 11:25:37 +0000
Message-ID: <575962.patch.a393e8c515b5@nixpkgs.nixlore.dev>
In-Reply-To: <575962@nixpkgs.nixlore.dev>
References: <575962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575962/commits/a393e8c515b5963b6cd34f65802217f95b56b748
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix               |  2 ++
 nixos/tests/angie.nix                   | 10 ++++++++++
 nixos/tests/openresty.nix               | 10 ++++++++++
 pkgs/servers/http/angie/default.nix     |  2 +-
 pkgs/servers/http/openresty/default.nix |  2 +-
 5 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/angie.nix
 create mode 100644 nixos/tests/openresty.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 72359351677b..94061f716dd4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -282,6 +282,7 @@ in
   amd-sev = runTest ./amd-sev.nix;
   amuled = runTest ./amuled.nix;
   android-translation-layer = runTest ./android-translation-layer.nix;
+  angie = import ./angie.nix { inherit lib runTest; };
   angie-api = runTest ./angie-api.nix;
   angrr = runTest ./angrr.nix;
   anki-sync-server = runTest ./anki-sync-server.nix;
@@ -1376,6 +1377,7 @@ in
     _module.args.name = "opencloud-production";
   };
   openldap = runTest ./openldap.nix;
+  openresty = import ./openresty.nix { inherit lib runTest; };
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
   opensearch-dashboards = handleTest ./opensearch-dashboards.nix { };
diff --git a/nixos/tests/angie.nix b/nixos/tests/angie.nix
new file mode 100644
index 000000000000..d67ca4e51953
--- /dev/null
+++ b/nixos/tests/angie.nix
@@ -0,0 +1,10 @@
+{ lib, runTest, ... }:
+let
+  inherit (lib) const mapAttrs recurseIntoAttrs;
+  inherit (import ./nginx { inherit lib runTest; }) callTest tests;
+in
+recurseIntoAttrs (
+  mapAttrs (const (callTest (builtins.getAttr "angie") "angie")) {
+    inherit (tests) basic;
+  }
+)
diff --git a/nixos/tests/openresty.nix b/nixos/tests/openresty.nix
new file mode 100644
index 000000000000..ccf8337035f7
--- /dev/null
+++ b/nixos/tests/openresty.nix
@@ -0,0 +1,10 @@
+{ lib, runTest, ... }:
+let
+  inherit (lib) const mapAttrs recurseIntoAttrs;
+  inherit (import ./nginx { inherit lib runTest; }) callTest tests;
+in
+recurseIntoAttrs (
+  mapAttrs (const (callTest (builtins.getAttr "openresty") "openresty")) {
+    inherit (tests) basic;
+  }
+)
diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 01e023c6d27f..26d86c0a69a5 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -31,7 +31,7 @@ callPackage ../nginx/generic.nix args rec {
     ln -s $out/bin/nginx $out/bin/angie
   '';
 
-  passthru.tests = {
+  passthru.tests = nixosTests.angie // {
     angie = nixosTests.nginx-variants.angie;
     angie-api = nixosTests.angie-api;
     angie-http3 = nixosTests.nginx-http3.angie;
diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index b13602e410f0..8ee111453306 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -81,7 +81,7 @@ callPackage ../nginx/generic.nix args rec {
   ];
 
   passthru = {
-    tests = {
+    tests = nixosTests.openresty // {
       inherit (nixosTests) openresty-lua;
       inherit (nixosTests.nginx-variants) openresty;
     };
