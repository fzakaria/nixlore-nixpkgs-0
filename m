From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] splice: init callScopeWithSplicing
Date: Tue, 08 Dec 2026 19:50:58 +0000
Message-ID: <599551.patch.8777eb1e49b6@nixpkgs.nixlore.dev>
In-Reply-To: <599551@nixpkgs.nixlore.dev>
References: <599551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599551/commits/8777eb1e49b68a54683162c06e2b119b7d486644
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `callScopeWithSplicing`, which provides a standard way for packages in
pkgs/by-name/ or out-of-tree packages to create scopes with cross-compilation
support.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/splice.nix | 84 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index e68815df0a51..05899cfcf24f 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -132,6 +132,90 @@ in
     inherit (pkgs) newScope;
   };
 
+  /**
+    Build a spliced scope that has no attribute path in `pkgs`, such as one
+    built by a `pkgs/by-name` package or defined outside nixpkgs.
+
+    `makeScopeWithSplicing'` needs `otherSplices`: the same scope built in each
+    adjacent package set (`pkgsBuildBuild`, `pkgsBuildHost`, and so on).
+    This function builds them by calling `scope` once in every package set
+    reachable from `pkgs`, and passing those results as `otherSplices`.
+
+    # Inputs
+
+    `scope`
+    : A function or file that `callPackage` can call. It receives
+      `otherSplices` and must pass it to `makeScopeWithSplicing'`.
+
+    `args`
+    : Extra arguments. Every package set receives the same `args`, so do not
+      pass packages or other values taken from a particular package set.
+
+    # Example
+
+    ```nix
+    # pkgs/by-name/fo/foo/package.nix
+    { callScopeWithSplicing }:
+    (callScopeWithSplicing ./scope.nix { }).foo
+
+    # pkgs/by-name/fo/foo/scope.nix
+    { makeScopeWithSplicing', otherSplices }:
+    makeScopeWithSplicing' {
+      inherit otherSplices;
+      f = self: {
+        foo = self.callPackage ./foo.nix { };
+        foo-tools = self.callPackage ./foo-tools.nix { };
+      };
+    }
+    ```
+  */
+  callScopeWithSplicing =
+    let
+      # The final cross stage's pkgsTargetTarget is a stub with only `stdenv`.
+      isStage = stage: stage ? callPackage;
+
+      adjacentOfStage = stage: {
+        selfBuildBuild = stage.pkgsBuildBuild;
+        selfBuildHost = stage.pkgsBuildHost;
+        selfBuildTarget = stage.pkgsBuildTarget;
+        selfHostHost = stage.pkgsHostHost;
+        selfTargetTarget = stage.pkgsTargetTarget;
+      };
+
+      stages =
+        let
+          nodeOfStage = stage: {
+            key = stage.stageId;
+            inherit stage;
+          };
+        in
+        # Compute a list of all stages reachable from `pkgs`. For each entry in
+        # the array, `key` is `stage.stageId`.
+        builtins.genericClosure {
+          startSet = [ (nodeOfStage pkgs) ];
+          operator =
+            { stage, ... }:
+            map nodeOfStage (lib.filter isStage (lib.attrValues (adjacentOfStage stage)));
+        };
+    in
+    scope: args:
+    let
+      # Use `stages` to compute a memoized instance of `scope` per stage with
+      # `otherSplices` as an argument.
+      scopes = lib.listToAttrs (
+        map (
+          { key, stage }:
+          let
+            otherSplices = lib.mapAttrs (_: stage: lookupScopeForStage stage) (adjacentOfStage stage);
+          in
+          lib.nameValuePair (toString key) (stage.callPackage scope (args // { inherit otherSplices; }))
+        ) stages
+      );
+
+      lookupScopeForStage = stage: if isStage stage then scopes.${toString stage.stageId} else { };
+    in
+    lookupScopeForStage pkgs;
+
   # generate 'otherSplices' for 'makeScopeWithSplicing'
   generateSplicesForMkScope =
     attrs:
