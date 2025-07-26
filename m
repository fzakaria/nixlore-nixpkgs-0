From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add new function that overrides possible args of drv
Date: Sat, 26 Jul 2025 07:43:49 +0000
Message-ID: <428540.patch.647aeb87d7be@nixpkgs.nixlore.dev>
In-Reply-To: <428540@nixpkgs.nixlore.dev>
References: <428540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428540/commits/647aeb87d7beb5fed39ab0323924f59beedd6108
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix                       | 31 +++++++++++++++------
 nixos/modules/programs/wayland/hyprland.nix |  4 +--
 nixos/modules/programs/wayland/lib.nix      | 13 ---------
 nixos/modules/programs/wayland/river.nix    |  4 +--
 nixos/modules/programs/wayland/sway.nix     |  4 +--
 5 files changed, 25 insertions(+), 31 deletions(-)
 delete mode 100644 nixos/modules/programs/wayland/lib.nix

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 7c24dc242d06..105411b36052 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -33,6 +33,7 @@ let
     extends
     toFunction
     id
+    elem
     ;
   inherit (lib.strings) levenshtein levenshteinAtMost;
 
@@ -446,15 +447,16 @@ rec {
     let
       outputs = drv.outputs or [ "out" ];
 
-      commonAttrs = {
-        inherit (drv) name system meta;
-        inherit outputs;
-      }
-      // optionalAttrs (drv._hydraAggregate or false) {
-        _hydraAggregate = true;
-        constituents = map hydraJob (flatten drv.constituents);
-      }
-      // (listToAttrs outputsList);
+      commonAttrs =
+        {
+          inherit (drv) name system meta;
+          inherit outputs;
+        }
+        // optionalAttrs (drv._hydraAggregate or false) {
+          _hydraAggregate = true;
+          constituents = map hydraJob (flatten drv.constituents);
+        }
+        // (listToAttrs outputsList);
 
       makeOutput =
         outputName:
@@ -853,4 +855,15 @@ rec {
         transformDrv
         ;
     };
+
+  /**
+    TODO
+  */
+  overridePossibleArgs =
+    drv: overrides:
+    let
+      # TODO check that drv isDerivation and overrides is attrset?
+      availableArgs = attrNames (functionArgs drv.override);
+    in
+    drv.override (filterAttrs (arg: _: elem arg availableArgs) overrides);
 }
diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 1c827fc6bf31..fc9432278c67 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -7,8 +7,6 @@
 
 let
   cfg = config.programs.hyprland;
-
-  wayland-lib = import ./lib.nix { inherit lib; };
 in
 {
   options.programs.hyprland = {
@@ -28,7 +26,7 @@ in
       // {
         apply =
           p:
-          wayland-lib.genFinalPackage p {
+          lib.overridePossibleArgs p {
             enableXWayland = cfg.xwayland.enable;
           };
       };
diff --git a/nixos/modules/programs/wayland/lib.nix b/nixos/modules/programs/wayland/lib.nix
deleted file mode 100644
index bc639dc6d0e0..000000000000
--- a/nixos/modules/programs/wayland/lib.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ lib }:
-
-{
-  genFinalPackage =
-    pkg: args:
-    let
-      expectedArgs = with lib; lib.naturalSort (lib.attrNames args);
-      existingArgs =
-        with lib;
-        naturalSort (intersectLists expectedArgs (attrNames (functionArgs pkg.override)));
-    in
-    if existingArgs != expectedArgs then pkg else pkg.override args;
-}
diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
index c1e62938f2e0..b19411e0179c 100644
--- a/nixos/modules/programs/wayland/river.nix
+++ b/nixos/modules/programs/wayland/river.nix
@@ -7,8 +7,6 @@
 
 let
   cfg = config.programs.river;
-
-  wayland-lib = import ./lib.nix { inherit lib; };
 in
 {
   options.programs.river = {
@@ -31,7 +29,7 @@ in
           if p == null then
             null
           else
-            wayland-lib.genFinalPackage p {
+            lib.overridePossibleArgs p {
               xwaylandSupport = cfg.xwayland.enable;
             };
       };
diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index aa8dbf4e5200..b29126fe581d 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -7,8 +7,6 @@
 
 let
   cfg = config.programs.sway;
-
-  wayland-lib = import ./lib.nix { inherit lib; };
 in
 {
   options.programs.sway = {
@@ -38,7 +36,7 @@ in
           if p == null then
             null
           else
-            wayland-lib.genFinalPackage p {
+            lib.overridePossibleArgs p {
               extraSessionCommands = cfg.extraSessionCommands;
               extraOptions = cfg.extraOptions;
               withBaseWrapper = cfg.wrapperFeatures.base;
