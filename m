From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/tests: init opencloud-production, parametrize package for opencloud
Date: Fri, 21 Aug 2026 10:22:32 +0000
Message-ID: <555011.patch.877d140e5525@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011/commits/877d140e5525be7709459a6610660a4aa3869d8f
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             | 11 ++++++++++-
 nixos/tests/opencloud.nix             | 11 +++++++++--
 pkgs/by-name/op/opencloud/generic.nix |  2 +-
 3 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4e04d0703ac6..65cdc45271e1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1394,7 +1394,16 @@ in
   openarena = runTest ./openarena.nix;
   openbao = runTest ./openbao.nix;
   openbao-agent = runTest ./openbao-agent.nix;
-  opencloud = runTest ./opencloud.nix;
+  opencloud = runTest {
+    imports = [ ./opencloud.nix ];
+    _module.args.opencloudPackage = pkgs.opencloud;
+    _module.args.name = "opencloud";
+  };
+  opencloud-production = runTest {
+    imports = [ ./opencloud.nix ];
+    _module.args.opencloudPackage = pkgs.opencloud-production;
+    _module.args.name = "opencloud-production";
+  };
   openldap = runTest ./openldap.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
diff --git a/nixos/tests/opencloud.nix b/nixos/tests/opencloud.nix
index 25bd5295f68c..f754374d80c6 100644
--- a/nixos/tests/opencloud.nix
+++ b/nixos/tests/opencloud.nix
@@ -1,4 +1,10 @@
-{ lib, pkgs, ... }:
+{
+  lib,
+  pkgs,
+  name,
+  opencloudPackage,
+  ...
+}:
 
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
@@ -49,7 +55,7 @@ let
 in
 
 {
-  name = "opencloud";
+  inherit name;
 
   meta.maintainers = with lib.maintainers; [
     christoph-heiss
@@ -69,6 +75,7 @@ in
 
     services.opencloud = {
       enable = true;
+      package = opencloudPackage;
       url = "https://${domain}:9200";
       environment = {
         ADMIN_PASSWORD = adminPassword;
diff --git a/pkgs/by-name/op/opencloud/generic.nix b/pkgs/by-name/op/opencloud/generic.nix
index 4099ac3f1e65..4fb43e8a77cc 100644
--- a/pkgs/by-name/op/opencloud/generic.nix
+++ b/pkgs/by-name/op/opencloud/generic.nix
@@ -225,7 +225,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     inherit web idp-web;
-    tests = { inherit (nixosTests) opencloud; }; # TODO: parametrize
+    tests = if production then nixosTests.opencloud-production else nixosTests.opencloud;
     updateScript = nix-update-script {
       extraArgs = nixUpdateExtraArgs ++ [
         "--version-regex"
