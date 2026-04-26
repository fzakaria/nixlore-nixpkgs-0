From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] stdenv.mkDerivation: fully expand out dependency variables
Date: Sun, 26 Apr 2026 16:16:01 +0000
Message-ID: <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
In-Reply-To: <513729@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729/commits/9c56dc667093e1ed2c873991fb55a7da037091a8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 131 ++++++++++++------------
 1 file changed, 64 insertions(+), 67 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 4bb75a46fbf2..c178f82aaa01 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -20,7 +20,6 @@ let
     concatMapStrings
     concatStringsSep
     elem
-    elemAt
     extendDerivation
     filter
     filterAttrs
@@ -476,61 +475,59 @@ let
 
         outputs = outputs';
 
-        buildDependencies = [
-          (map (drv: getDev drv.__spliced.buildBuild or drv) (
-            checkDependencyList "depsBuildBuild" depsBuildBuild
-          ))
-          (map (drv: getDev drv.__spliced.buildHost or drv) (
-            checkDependencyList "nativeBuildInputs" nativeBuildInputs'
-          ))
-          (map (drv: getDev drv.__spliced.buildTarget or drv) (
-            checkDependencyList "depsBuildTarget" depsBuildTarget
-          ))
-        ];
-        hostDependencies = [
-          (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
-          (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
-        ];
-        targetDependencies = [
-          (map (drv: getDev drv.__spliced.targetTarget or drv) (
-            checkDependencyList "depsTargetTarget" depsTargetTarget
-          ))
-        ];
-        allDependencies = concatLists (concatLists [
-          buildDependencies
-          hostDependencies
-          targetDependencies
-        ]);
-
-        propagatedBuildDependencies = [
-          (map (drv: getDev drv.__spliced.buildBuild or drv) (
-            checkDependencyList "depsBuildBuildPropagated" depsBuildBuildPropagated
-          ))
-          (map (drv: getDev drv.__spliced.buildHost or drv) (
-            checkDependencyList "propagatedNativeBuildInputs" propagatedNativeBuildInputs
-          ))
-          (map (drv: getDev drv.__spliced.buildTarget or drv) (
-            checkDependencyList "depsBuildTargetPropagated" depsBuildTargetPropagated
-          ))
-        ];
-        propagatedHostDependencies = [
-          (map (drv: getDev drv.__spliced.hostHost or drv) (
-            checkDependencyList "depsHostHostPropagated" depsHostHostPropagated
-          ))
-          (map (drv: getDev drv.__spliced.hostTarget or drv) (
-            checkDependencyList "propagatedBuildInputs" propagatedBuildInputs
-          ))
+        buildBuildOutputs = map (drv: getDev drv.__spliced.buildBuild or drv) (
+          checkDependencyList "depsBuildBuild" depsBuildBuild
+        );
+        buildHostOutputs = map (drv: getDev drv.__spliced.buildHost or drv) (
+          checkDependencyList "nativeBuildInputs" nativeBuildInputs'
+        );
+        buildTargetOutputs = map (drv: getDev drv.__spliced.buildTarget or drv) (
+          checkDependencyList "depsBuildTarget" depsBuildTarget
+        );
+        hostHostOutputs = map (drv: getDev drv.__spliced.hostHost or drv) (
+          checkDependencyList "depsHostHost" depsHostHost
+        );
+        hostTargetOutputs = map (drv: getDev drv.__spliced.hostTarget or drv) (
+          checkDependencyList "buildInputs" buildInputs'
+        );
+        targetTargetOutputs = map (drv: getDev drv.__spliced.targetTarget or drv) (
+          checkDependencyList "depsTargetTarget" depsTargetTarget
+        );
+        allDependencies = concatLists [
+          buildBuildOutputs
+          buildHostOutputs
+          buildTargetOutputs
+          hostHostOutputs
+          hostTargetOutputs
+          targetTargetOutputs
         ];
-        propagatedTargetDependencies = [
-          (map (drv: getDev drv.__spliced.targetTarget or drv) (
-            checkDependencyList "depsTargetTargetPropagated" depsTargetTargetPropagated
-          ))
+
+        propagatedBuildBuildOutputs = map (drv: getDev drv.__spliced.buildBuild or drv) (
+          checkDependencyList "depsBuildBuildPropagated" depsBuildBuildPropagated
+        );
+        propagatedBuildHostOutputs = map (drv: getDev drv.__spliced.buildHost or drv) (
+          checkDependencyList "propagatedNativeBuildInputs" propagatedNativeBuildInputs
+        );
+        propagatedBuildTargetOutputs = map (drv: getDev drv.__spliced.buildTarget or drv) (
+          checkDependencyList "depsBuildTargetPropagated" depsBuildTargetPropagated
+        );
+        propagatedHostHostOutputs = map (drv: getDev drv.__spliced.hostHost or drv) (
+          checkDependencyList "depsHostHostPropagated" depsHostHostPropagated
+        );
+        propagatedHostTargetOutputs = map (drv: getDev drv.__spliced.hostTarget or drv) (
+          checkDependencyList "propagatedBuildInputs" propagatedBuildInputs
+        );
+        propagatedTargetTargetOutputs = map (drv: getDev drv.__spliced.targetTarget or drv) (
+          checkDependencyList "depsTargetTargetPropagated" depsTargetTargetPropagated
+        );
+        allPropagatedDependencies = concatLists [
+          propagatedBuildBuildOutputs
+          propagatedBuildHostOutputs
+          propagatedBuildTargetOutputs
+          propagatedHostHostOutputs
+          propagatedHostTargetOutputs
+          propagatedTargetTargetOutputs
         ];
-        allPropagatedDependencies = concatLists (concatLists [
-          propagatedBuildDependencies
-          propagatedHostDependencies
-          propagatedTargetDependencies
-        ]);
 
         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
@@ -581,19 +578,19 @@ let
           __ignoreNulls = true;
           inherit __structuredAttrs strictDeps;
 
-          depsBuildBuild = head buildDependencies;
-          nativeBuildInputs = elemAt buildDependencies 1;
-          depsBuildTarget = elemAt buildDependencies 2;
-          depsHostHost = head hostDependencies;
-          buildInputs = elemAt hostDependencies 1;
-          depsTargetTarget = head targetDependencies;
-
-          depsBuildBuildPropagated = head propagatedBuildDependencies;
-          propagatedNativeBuildInputs = elemAt propagatedBuildDependencies 1;
-          depsBuildTargetPropagated = elemAt propagatedBuildDependencies 2;
-          depsHostHostPropagated = head propagatedHostDependencies;
-          propagatedBuildInputs = elemAt propagatedHostDependencies 1;
-          depsTargetTargetPropagated = head propagatedTargetDependencies;
+          depsBuildBuild = buildBuildOutputs;
+          nativeBuildInputs = buildHostOutputs;
+          depsBuildTarget = buildTargetOutputs;
+          depsHostHost = hostHostOutputs;
+          buildInputs = hostTargetOutputs;
+          depsTargetTarget = targetTargetOutputs;
+
+          depsBuildBuildPropagated = propagatedBuildBuildOutputs;
+          propagatedNativeBuildInputs = propagatedBuildHostOutputs;
+          depsBuildTargetPropagated = propagatedBuildTargetOutputs;
+          depsHostHostPropagated = propagatedHostHostOutputs;
+          propagatedBuildInputs = propagatedHostTargetOutputs;
+          depsTargetTargetPropagated = propagatedTargetTargetOutputs;
 
           # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
           configureFlags =
