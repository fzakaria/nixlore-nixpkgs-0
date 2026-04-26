From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] stdenv.mkDerivation: define dependencies and propagatedDependencies as separate variables
Date: Sun, 26 Apr 2026 16:15:57 +0000
Message-ID: <513729.patch.6926e99cffd7@nixpkgs.nixlore.dev>
In-Reply-To: <513729@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729/commits/6926e99cffd71462f9b44c9d748a18674af2ea9c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 129 ++++++++++++------------
 1 file changed, 65 insertions(+), 64 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a5cdbafa1a66..ffed9e197ff4 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -491,54 +491,61 @@ let
 
         outputs = outputs';
 
-        dependencies = [
-          [
-            (map (drv: getDev drv.__spliced.buildBuild or drv) (
-              checkDependencyList "depsBuildBuild" depsBuildBuild
-            ))
-            (map (drv: getDev drv.__spliced.buildHost or drv) (
-              checkDependencyList "nativeBuildInputs" nativeBuildInputs'
-            ))
-            (map (drv: getDev drv.__spliced.buildTarget or drv) (
-              checkDependencyList "depsBuildTarget" depsBuildTarget
-            ))
-          ]
-          [
-            (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
-            (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
-          ]
-          [
-            (map (drv: getDev drv.__spliced.targetTarget or drv) (
-              checkDependencyList "depsTargetTarget" depsTargetTarget
-            ))
-          ]
+        buildDependencies = [
+          (map (drv: getDev drv.__spliced.buildBuild or drv) (
+            checkDependencyList "depsBuildBuild" depsBuildBuild
+          ))
+          (map (drv: getDev drv.__spliced.buildHost or drv) (
+            checkDependencyList "nativeBuildInputs" nativeBuildInputs'
+          ))
+          (map (drv: getDev drv.__spliced.buildTarget or drv) (
+            checkDependencyList "depsBuildTarget" depsBuildTarget
+          ))
         ];
-        propagatedDependencies = [
-          [
-            (map (drv: getDev drv.__spliced.buildBuild or drv) (
-              checkDependencyList "depsBuildBuildPropagated" depsBuildBuildPropagated
-            ))
-            (map (drv: getDev drv.__spliced.buildHost or drv) (
-              checkDependencyList "propagatedNativeBuildInputs" propagatedNativeBuildInputs
-            ))
-            (map (drv: getDev drv.__spliced.buildTarget or drv) (
-              checkDependencyList "depsBuildTargetPropagated" depsBuildTargetPropagated
-            ))
-          ]
-          [
-            (map (drv: getDev drv.__spliced.hostHost or drv) (
-              checkDependencyList "depsHostHostPropagated" depsHostHostPropagated
-            ))
-            (map (drv: getDev drv.__spliced.hostTarget or drv) (
-              checkDependencyList "propagatedBuildInputs" propagatedBuildInputs
-            ))
-          ]
-          [
-            (map (drv: getDev drv.__spliced.targetTarget or drv) (
-              checkDependencyList "depsTargetTargetPropagated" depsTargetTargetPropagated
-            ))
-          ]
+        hostDependencies = [
+          (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
+          (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
         ];
+        targetDependencies = [
+          (map (drv: getDev drv.__spliced.targetTarget or drv) (
+            checkDependencyList "depsTargetTarget" depsTargetTarget
+          ))
+        ];
+        allDependencies = concatLists (concatLists [
+          buildDependencies
+          hostDependencies
+          targetDependencies
+        ]);
+
+        propagatedBuildDependencies = [
+          (map (drv: getDev drv.__spliced.buildBuild or drv) (
+            checkDependencyList "depsBuildBuildPropagated" depsBuildBuildPropagated
+          ))
+          (map (drv: getDev drv.__spliced.buildHost or drv) (
+            checkDependencyList "propagatedNativeBuildInputs" propagatedNativeBuildInputs
+          ))
+          (map (drv: getDev drv.__spliced.buildTarget or drv) (
+            checkDependencyList "depsBuildTargetPropagated" depsBuildTargetPropagated
+          ))
+        ];
+        propagatedHostDependencies = [
+          (map (drv: getDev drv.__spliced.hostHost or drv) (
+            checkDependencyList "depsHostHostPropagated" depsHostHostPropagated
+          ))
+          (map (drv: getDev drv.__spliced.hostTarget or drv) (
+            checkDependencyList "propagatedBuildInputs" propagatedBuildInputs
+          ))
+        ];
+        propagatedTargetDependencies = [
+          (map (drv: getDev drv.__spliced.targetTarget or drv) (
+            checkDependencyList "depsTargetTargetPropagated" depsTargetTargetPropagated
+          ))
+        ];
+        allPropagatedDependencies = concatLists (concatLists [
+          propagatedBuildDependencies
+          propagatedHostDependencies
+          propagatedTargetDependencies
+        ]);
 
         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
@@ -589,19 +596,19 @@ let
           __ignoreNulls = true;
           inherit __structuredAttrs strictDeps;
 
-          depsBuildBuild = head (head dependencies);
-          nativeBuildInputs = elemAt (head dependencies) 1;
-          depsBuildTarget = elemAt (head dependencies) 2;
-          depsHostHost = head (elemAt dependencies 1);
-          buildInputs = elemAt (elemAt dependencies 1) 1;
-          depsTargetTarget = head (elemAt dependencies 2);
+          depsBuildBuild = head buildDependencies;
+          nativeBuildInputs = elemAt buildDependencies 1;
+          depsBuildTarget = elemAt buildDependencies 2;
+          depsHostHost = head hostDependencies;
+          buildInputs = elemAt hostDependencies 1;
+          depsTargetTarget = head targetDependencies;
 
-          depsBuildBuildPropagated = head (head propagatedDependencies);
-          propagatedNativeBuildInputs = elemAt (head propagatedDependencies) 1;
-          depsBuildTargetPropagated = elemAt (head propagatedDependencies) 2;
-          depsHostHostPropagated = head (elemAt propagatedDependencies 1);
-          propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
-          depsTargetTargetPropagated = head (elemAt propagatedDependencies 2);
+          depsBuildBuildPropagated = head propagatedBuildDependencies;
+          propagatedNativeBuildInputs = elemAt propagatedBuildDependencies 1;
+          depsBuildTargetPropagated = elemAt propagatedBuildDependencies 2;
+          depsHostHostPropagated = head propagatedHostDependencies;
+          propagatedBuildInputs = elemAt propagatedHostDependencies 1;
+          depsTargetTargetPropagated = head propagatedTargetDependencies;
 
           # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
           configureFlags =
@@ -654,8 +661,6 @@ let
           ${if buildIsDarwin then "__darwinAllowLocalNetworking" else null} = __darwinAllowLocalNetworking;
           ${if buildIsDarwin then "__sandboxProfile" else null} =
             let
-              allDependencies = concatLists (concatLists dependencies);
-              allPropagatedDependencies = concatLists (concatLists propagatedDependencies);
               computedSandboxProfile = concatMap (input: input.__propagatedSandboxProfile or [ ]) (
                 extraNativeBuildInputs ++ extraBuildInputs ++ allDependencies
               );
@@ -676,7 +681,6 @@ let
             concatStringsSep "\n" (filter (x: x != "") (unique profiles));
           ${if buildIsDarwin then "__propagatedSandboxProfile" else null} =
             let
-              allPropagatedDependencies = concatLists (concatLists propagatedDependencies);
               computedPropagatedSandboxProfile = concatMap (
                 input: input.__propagatedSandboxProfile or [ ]
               ) allPropagatedDependencies;
@@ -684,8 +688,6 @@ let
             unique (computedPropagatedSandboxProfile ++ [ propagatedSandboxProfile ]);
           ${if buildIsDarwin then "__impureHostDeps" else null} =
             let
-              allDependencies = concatLists (concatLists dependencies);
-              allPropagatedDependencies = concatLists (concatLists propagatedDependencies);
               computedImpureHostDeps = unique (
                 concatMap (input: input.__propagatedImpureHostDeps or [ ]) (
                   extraNativeBuildInputs ++ extraBuildInputs ++ allDependencies
@@ -708,7 +710,6 @@ let
             ];
           ${if buildIsDarwin then "__propagatedImpureHostDeps" else null} =
             let
-              allPropagatedDependencies = concatLists (concatLists propagatedDependencies);
               computedPropagatedImpureHostDeps = unique (
                 concatMap (input: input.__propagatedImpureHostDeps or [ ]) allPropagatedDependencies
               );
