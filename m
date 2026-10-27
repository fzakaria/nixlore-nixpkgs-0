From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.services: add absoluteServicePath
Date: Tue, 27 Oct 2026 19:28:30 +0000
Message-ID: <579760.patch.5f34b3176df4@nixpkgs.nixlore.dev>
In-Reply-To: <579760@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760/commits/5f34b3176df48337a40ed719086f151a4f08840a
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: eveeifyeve <open-source@eveeifyeve.dev>
---
 lib/services/sub-services.nix | 45 ++++++++++++++++++++++++++++++++---
 lib/services/test.nix         | 35 +++++++++++++++++++++++++--
 2 files changed, 75 insertions(+), 5 deletions(-)

diff --git a/lib/services/sub-services.nix b/lib/services/sub-services.nix
index a89ebd7b1b57..7056cf8960c3 100644
--- a/lib/services/sub-services.nix
+++ b/lib/services/sub-services.nix
@@ -1,14 +1,34 @@
-{ lib, ... }:
+{
+  lib,
+  config,
+  options,
+  ...
+}:
 let
   inherit (lib) mkOption types;
+
+  layer1PathModule = {
+    key = "_layer-1-path";
+    imports = [
+      ({ name, ... }: {
+        absoluteServicePath = lib.mkDefault [ name ];
+      })
+    ];
+  };
 in
 {
   options = {
     services = mkOption {
       type = types.attrsOf (
         types.submoduleWith {
-          # Declared elsewhere
-          modules = [ ];
+          modules = [
+            ./sub-services.nix
+            ({ name, ... }: {
+              disabledModules = [ layer1PathModule ];
+              config.absoluteServicePath = config.absoluteServicePath ++ [ name ];
+            })
+            # services.nix import is declared in services.nix
+          ];
         }
       );
       description = ''
@@ -20,5 +40,24 @@ in
       default = { };
       visible = "shallow";
     };
+
+    absoluteServicePath = mkOption {
+      type = types.listOf types.str;
+      internal = true;
+      readOnly = true;
+      description = ''
+        The absolute service path of this service, from the top-level service.
+
+        Each list item is an attribute name under
+        - item 0: right under the modular service integration's root attribute set of services.
+        - item n > 0: under the `services` option.
+
+        See ${options.services # if rendered, this is the current location where you're rendering from
+        }
+      '';
+    };
   };
+  imports = [
+    layer1PathModule
+  ];
 }
diff --git a/lib/services/test.nix b/lib/services/test.nix
index 624e34ff855e..f3bd3d30b6d7 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -82,6 +82,11 @@ let
           warnings = [
             "The `bar' service is deprecated and will go away soon!"
           ];
+          services.tail = {
+            process = {
+              argv = [ "tail" ];
+            };
+          };
         };
       };
       # The default `flagFormat`, and one flag of every supported value kind.
@@ -167,13 +172,15 @@ let
     }
     // {
       services = lib.mapAttrs (k: filterEval) config.services;
-    };
+    }
+    // builtins.intersectAttrs { absoluteServicePath = null; } config;
 
   test =
     assert
       filterEval exampleEval.config == {
         services = {
           service1 = {
+            absoluteServicePath = [ "service1" ];
             process = {
               argv = [
                 "/usr/bin/echo"
@@ -194,6 +201,7 @@ let
             ];
           };
           service2 = {
+            absoluteServicePath = [ "service2" ];
             process = {
               argv = [
                 "${dummyPkg "cowsay.sh"}"
@@ -207,12 +215,17 @@ let
             warnings = [ ];
           };
           service3 = {
+            absoluteServicePath = [ "service3" ];
             process = {
               argv = [ "/bin/false" ];
               reloadCommand = null;
               reloadSignal = null;
             };
             services.exclacow = {
+              absoluteServicePath = [
+                "service3"
+                "exclacow"
+              ];
               process = {
                 argv = [
                   "${dummyPkg "cowsay-ng"}/bin/cowsay"
@@ -221,7 +234,21 @@ let
                 reloadCommand = "${dummyPkg "coreutils"}/bin/kill -HUP $MAINPID";
                 reloadSignal = "HUP";
               };
-              services = { };
+              services.tail = {
+                absoluteServicePath = [
+                  "service3"
+                  "exclacow"
+                  "tail"
+                ];
+                assertions = [ ];
+                process = {
+                  argv = [ "tail" ];
+                  reloadCommand = null;
+                  reloadSignal = null;
+                };
+                services = { };
+                warnings = [ ];
+              };
               assertions = [
                 {
                   assertion = false;
@@ -234,6 +261,7 @@ let
             warnings = [ ];
           };
           flagsDefault = {
+            absoluteServicePath = [ "flagsDefault" ];
             process = {
               argv = [
                 "/bin/flagged"
@@ -253,6 +281,7 @@ let
             warnings = [ ];
           };
           flagsCustomFormat = {
+            absoluteServicePath = [ "flagsCustomFormat" ];
             process = {
               argv = [
                 "/bin/flagged"
@@ -268,6 +297,7 @@ let
             warnings = [ ];
           };
           flagsRepeated = {
+            absoluteServicePath = [ "flagsRepeated" ];
             process = {
               argv = [
                 "/bin/flagged"
@@ -284,6 +314,7 @@ let
             warnings = [ ];
           };
           flagsOrdering = {
+            absoluteServicePath = [ "flagsOrdering" ];
             process = {
               argv = [
                 "/bin/gt"
