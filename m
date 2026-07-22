From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib.makeScopeWithSplicing': fix overrideScope with newScope.__spliced
Date: Wed, 22 Jul 2026 12:27:01 +0000
Message-ID: <544532.patch.bd0a2de6bb96@nixpkgs.nixlore.dev>
In-Reply-To: <544532@nixpkgs.nixlore.dev>
References: <544532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544532/commits/bd0a2de6bb96f98069312efe4f316236b49fbf65
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 174 +++++++++++++++++++++++++++++++++++++-----
 1 file changed, 153 insertions(+), 21 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 883f99928a49..45fa3f0393de 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -16,16 +16,21 @@ let
     optionalAttrs
     attrNames
     filter
+    filterAttrs
     elemAt
+    concatMap
     concatStringsSep
     sortOn
     take
+    toLower
     length
     head
     pipe
+    range
     isDerivation
     listToAttrs
     mapAttrs
+    nameValuePair
     seq
     flatten
     deepSeq
@@ -700,10 +705,17 @@ rec {
     ```
   */
   makeScopeWithSplicing' =
+    let
+      # Workaround setFunctionArgs's neglecting other attributes of a callable set.
+      toCallableSet = f: if isAttrs f then f else mirrorFunctionArgs f f;
+    in
     {
       splicePackages,
       newScope,
     }:
+    let
+      isNewScopeSpliced = removeAttrs (newScope.__spliced or { }) [ "hostTarget" ] != { };
+    in
     {
       otherSplices,
       # Attrs from `self` which won't be spliced.
@@ -728,27 +740,113 @@ rec {
       f,
     }:
     let
-      spliced0 = splicePackages {
-        pkgsBuildBuild = otherSplices.selfBuildBuild;
-        pkgsBuildHost = otherSplices.selfBuildHost;
-        pkgsBuildTarget = otherSplices.selfBuildTarget;
-        pkgsHostHost = otherSplices.selfHostHost;
-        pkgsHostTarget = self; # Not `otherSplices.selfHostTarget`;
-        pkgsTargetTarget = otherSplices.selfTargetTarget;
-      };
-      spliced = extra spliced0 // spliced0 // keep self;
-      self = f self // {
-        newScope = scope: newScope (spliced // scope);
-        callPackage = newScope spliced; # == self.newScope {};
-        # N.B. the other stages of the package set spliced in are *not*
-        # overridden.
-        overrideScope =
-          g:
-          (makeScopeWithSplicing' { inherit splicePackages newScope; } {
-            inherit otherSplices keep extra;
-            f = extends g f;
-          });
-        packages = f;
+      splicePackages' =
+        {
+          otherSplices,
+          self,
+          splitSelves,
+        }:
+        let
+          spliced0 = splicePackages {
+            pkgsBuildBuild = otherSplices.selfBuildBuild // splitSelves.buildBuild;
+            pkgsBuildHost = otherSplices.selfBuildHost // splitSelves.buildHost;
+            pkgsBuildTarget = otherSplices.selfBuildTarget // splitSelves.buildTarget;
+            pkgsHostHost = otherSplices.selfHostHost // splitSelves.hostHost;
+            pkgsHostTarget = self; # Not `otherSplices.selfHostTarget`;
+            pkgsTargetTarget = otherSplices.selfTargetTarget // splitSelves.targetTarget;
+          };
+        in
+        extra spliced0 // spliced0 // keep self;
+      getSelf =
+        {
+          newScope,
+          otherSplices,
+          self,
+          spliced,
+          splitSelves,
+        }:
+        f self
+        // {
+          # Fancy way to write `newScope = scope: newScope (spliced // scope)`
+          newScope = {
+            __functor = _: scope: newScope (spliced // scope);
+            ${if isNewScopeSpliced then "__spliced" else null} = filterAttrs (_: value: value != null) (
+              mapAttrs (name: _: splitSelves.${name}.newScope or null) newScope.__spliced or { }
+            );
+          };
+          callPackage = newScope spliced; # == self.newScope {};
+          # NOTE:
+          # If newScope.__spliced does not exist or doesn't provide all six cross indexes,
+          # some of the other stages of the package set spliced in may *not* be overridden.
+          overrideScope =
+            g:
+            (makeScopeWithSplicing' { inherit splicePackages newScope; } {
+              inherit otherSplices keep extra;
+              f = extends g f;
+            });
+          packages = f;
+        };
+      otherSplicesLower = renameCrossIndexFrom "self" otherSplices;
+      splitSpliced = lib.mapAttrs (
+        name1: value1:
+        splicePackages' {
+          otherSplices = mapAttrs (name2: value2: otherSplicesLower.${value2}) (
+            lib.renameCrossIndexTo "self" value1
+          );
+          splitSelves = mapAttrs (name2: value2: splitSelves.${value2}) value1;
+          self = splitSelves.${name1};
+        }
+      ) crossIndexSelection;
+      splitSelves =
+        lib.mapAttrs (
+          name1: value1:
+          if newScope ? __spliced.${name1} then
+            getSelf {
+              newScope = splitNewScopes.${name1};
+              otherSplices = mapAttrs (name2: value2: otherSplicesLower.${value2}) (
+                lib.renameCrossIndexTo "self" value1
+              );
+              splitSelves = mapAttrs (name2: value2: splitSelves.${value2}) value1;
+              self = splitSelves.${name1};
+              spliced = splitSpliced.${name1};
+            }
+          else
+            { }
+        ) (removeAttrs crossIndexSelection [ "hostTarget" ])
+        // {
+          hostTarget = self;
+        };
+      splitNewScopes =
+        lib.mapAttrs (
+          name1: value1:
+          toCallableSet newScope.__spliced.${name1}
+          // {
+            __spliced = filterAttrs (name2: value2: value2 != null) (
+              mapAttrs (name2: value2: splitNewScopes.${value2} or null) value1
+            );
+          }
+        ) (intersectAttrs newScope.__spliced or { } (removeAttrs crossIndexSelection [ "hostTarget" ]))
+        // {
+          hostTarget =
+            if newScope ? __spliced then
+              newScope
+              // {
+                __spliced = {
+                  inherit (splitNewScopes) hostTarget;
+                }
+                // newScope.__spliced or { };
+              }
+            else
+              newScope;
+        };
+      self = getSelf {
+        inherit
+          otherSplices
+          splitSelves
+          newScope
+          self
+          ;
+        spliced = splitSpliced.hostTarget;
       };
     in
     self;
@@ -1037,4 +1135,38 @@ rec {
       hostTarget = f hostTarget;
       targetTarget = f targetTarget;
     };
+
+  crossIndexSelection =
+    let
+      names = [
+        "Build"
+        "Host"
+        "Target"
+      ];
+    in
+    listToAttrs (
+      concatMap (
+        i:
+        (map (j: {
+          name = toLower (elemAt names i) + elemAt names j;
+          value =
+            let
+              indices = [
+                0
+                i
+                j
+              ];
+            in
+            listToAttrs (
+              concatMap (
+                k:
+                map (l: {
+                  name = toLower (elemAt names k) + elemAt names l;
+                  value = toLower (elemAt names (elemAt indices k)) + elemAt names (elemAt indices l);
+                }) (range k 2)
+              ) (range 0 2)
+            );
+        }) (range i 2))
+      ) (range 0 2)
+    );
 }
