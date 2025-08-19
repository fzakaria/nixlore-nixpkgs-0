From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/portable/test.nix: Fix test
Date: Tue, 19 Aug 2025 20:25:46 +0000
Message-ID: <435092.patch.8a7e4f589a52@nixpkgs.nixlore.dev>
In-Reply-To: <435092@nixpkgs.nixlore.dev>
References: <435092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435092/commits/8a7e4f589a52eac93a60f13b4a4a07efc78b9d2b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/service/portable/test.nix  | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/system/service/portable/test.nix b/nixos/modules/system/service/portable/test.nix
index 5f78208dc4eb..f1d508805870 100644
--- a/nixos/modules/system/service/portable/test.nix
+++ b/nixos/modules/system/service/portable/test.nix
@@ -7,6 +7,12 @@ let
 
   portable-lib = import ./lib.nix { inherit lib; };
 
+  configured = portable-lib.configure {
+    serviceManagerPkgs = throw "do not use pkgs in this test";
+    extraRootModules = [ ];
+    extraRootSpecialArgs = { };
+  };
+
   dummyPkg =
     name:
     derivation {
@@ -79,23 +85,25 @@ let
     modules = [
       {
         options.services = mkOption {
-          type = types.attrsOf (
-            types.submoduleWith {
-              class = "service";
-              modules = [
-                ./service.nix
-              ];
-            }
-          );
+          type = types.attrsOf configured.serviceSubmodule;
         };
       }
       exampleConfig
     ];
   };
 
+  filterEval =
+    config:
+    lib.optionalAttrs (config ? process) {
+      inherit (config) assertions warnings process;
+    }
+    // {
+      services = lib.mapAttrs (k: filterEval) config.services;
+    };
+
   test =
     assert
-      exampleEval.config == {
+      filterEval exampleEval.config == {
         services = {
           service1 = {
             process = {
