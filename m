From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] meta: Introduce requiresMaintainers
Date: Fri, 12 Jun 2026 23:05:33 +0000
Message-ID: <531180.patch.90a8757f6b39@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/90a8757f6b391fd523c048155c53af4d59b63a66
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix      | 45 ++++++++++++++++++++++---
 pkgs/stdenv/generic/make-derivation.nix |  2 +-
 pkgs/stdenv/generic/problems.nix        | 33 +++++++++---------
 3 files changed, 58 insertions(+), 22 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 42bffbc33de4..b44bab6f988a 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -28,6 +28,8 @@ let
     warn
     all
     groupBy
+    substring
+    stringLength
     ;
 
   inherit (lib.lists)
@@ -61,7 +63,7 @@ let
     genCheckProblems
     completeMetaProblems
     ;
-  checkProblems = genCheckProblems config;
+  checkProblems = genCheckProblems config defaultRequiresMaintainers;
 
   inherit (import ./remediations.nix { inherit lib; })
     remediateOutputsToInstall
@@ -321,6 +323,8 @@ let
       teamsPosition = any;
 
       identifiers = attrs;
+
+      requiresMaintainers = bool;
     };
 
   checkMeta = config.checkMeta;
@@ -445,6 +449,30 @@ let
     })
   ];
 
+  # TODO: Improve comment
+  # To get usable output, we want to avoid flagging "internal" derivations.
+  # Because we do not have a way to reliably decide between internal or
+  # external derivation, some heuristics are required to decide.
+  #
+  # Simply checking whether `meta` is defined is insufficient,
+  # as some fetchers and trivial builders do define meta.
+  defaultRequiresMaintainers =
+    let
+      inNixpkgs =
+        let
+          nixpkgsRoot = toString ../../.. + "/";
+          nixpkgsRootLength = stringLength nixpkgsRoot;
+        in
+        path: substring 0 nixpkgsRootLength path == nixpkgsRoot;
+    in
+    attrs: pos:
+    # If `outputHash` is defined, the derivation is a FOD, such as the output of a fetcher.
+    !(attrs ? outputHash)
+    # If `description` is not defined, the derivation is probably not a package.
+    && (attrs ? meta.description)
+    # If the position is outside Nixpkgs, we don't want to give maintainerless problems
+    && (pos != null -> inNixpkgs pos.file);
+
   # The meta attribute is passed in the resulting attribute set,
   # but it's not part of the actual derivation, i.e., it's not
   # passed to the builder and is not a dependency.  But since we
@@ -472,7 +500,10 @@ let
       maintainersPosition = unsafeGetAttrPos "maintainers" (attrs.meta or { });
       teamsPosition = unsafeGetAttrPos "teams" (attrs.meta or { });
 
-      problems = completeMetaProblems' attrs;
+      # TODO: Duduplicate with below defined requiresMaintainers value
+      problems = completeMetaProblems' attrs (
+        attrs.meta.requiresMaintainers or (defaultRequiresMaintainers attrs pos)
+      );
       problemsGroupedByKind = groupBy (p: p.problem.kind) (
         mapAttrsToList (name: problem: {
           inherit name;
@@ -533,6 +564,8 @@ let
       # Prefer nonTeamMaintainers in case meta is copied from another package
       nonTeamMaintainers = attrs.meta.nonTeamMaintainers or attrs.meta.maintainers or [ ];
 
+      requiresMaintainers = attrs.meta.requiresMaintainers or (defaultRequiresMaintainers attrs pos);
+
       identifiers =
         let
           # nix-env writes a warning for each derivation that has null in its meta values, so
@@ -661,10 +694,14 @@ let
     let
       checkValidity' = checkValidity hostPlatform;
     in
-    { meta, attrs }:
+    {
+      meta,
+      attrs,
+      pos ? null,
+    }:
     let
       invalid = checkValidity' attrs;
-      problems = checkProblems attrs;
+      problems = checkProblems attrs pos;
     in
     if invalid == null then
       if problems == null then
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..5115f173a81c 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -980,7 +980,7 @@ let
           ++ attrs.propagatedNativeBuildInputs or [ ]
           ++ attrs.propagatedBuildInputs or [ ];
       };
-      validity = assertValidity { inherit meta attrs; };
+      validity = assertValidity { inherit meta attrs pos; };
 
       checkedEnv =
         let
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index ae2ef4a59e22..3cfd6d8525fc 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -87,12 +87,8 @@ rec {
           # If `description` is not defined, the derivation is probably not a package.
           # Simply checking whether `meta` is defined is insufficient,
           # as some fetchers and trivial builders do define meta.
-          config: attrs:
-          # Order of checks optimised for short-circuiting the common case of having maintainers
-          (attrs.meta.maintainers or [ ] == [ ])
-          && (attrs.meta.teams or [ ] == [ ])
-          && (!attrs ? outputHash)
-          && (attrs ? meta.description);
+          config: attrs: requiresMaintainers:
+          requiresMaintainers && (attrs.meta.maintainers or [ ] == [ ]) && (attrs.meta.teams or [ ] == [ ]);
         value.message = "This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.";
       };
     };
@@ -113,11 +109,11 @@ rec {
                 config.allowBrokenPredicate;
           in
           if allowBroken then
-            attrs: false
+            attrs: requiresMaintainers: false
           else if config ? allowBrokenPredicate then
-            attrs: attrs ? meta.broken && attrs.meta.broken && !allowBrokenPredicate attrs
+            attrs: requiresMaintainers: attrs ? meta.broken && attrs.meta.broken && !allowBrokenPredicate attrs
           else
-            attrs: attrs ? meta.broken && attrs.meta.broken;
+            attrs: requiresMaintainers: attrs ? meta.broken && attrs.meta.broken;
         value.message = "This package is broken.";
       };
     };
@@ -149,10 +145,10 @@ rec {
   );
 
   genAutomaticProblems =
-    config: attrs:
+    config: attrs: requiresMaintainers:
     listToAttrs (
       map (problem: lib.nameValuePair problem.kindName problem.value) (
-        filter (problem: problem.condition config attrs) automaticProblems
+        filter (problem: problem.condition config attrs requiresMaintainers) automaticProblems
       )
     );
 
@@ -469,7 +465,7 @@ rec {
     };
 
   genCheckProblems =
-    config:
+    config: defaultRequiresMaintainers:
     let
       # This is here so that it gets cached for a (checkProblems config) thunk
       inherit (genHandlerSwitch config)
@@ -491,11 +487,14 @@ rec {
         }
       ) automaticProblems;
     in
-    attrs:
+    attrs: pos:
+    let
+      requiresMaintainers = attrs.meta.requiresMaintainers or (defaultRequiresMaintainers attrs pos);
+    in
     if
       # Fast path for when there's no problem that needs to be handled
       all (
-        problem: problem.condition attrs -> problem.handler (getName attrs) == "ignore"
+        problem: problem.condition attrs requiresMaintainers -> problem.handler (getName attrs) == "ignore"
       ) automaticProblemsConfigCache
       && (
         # No manual problems
@@ -511,7 +510,7 @@ rec {
       # Slow path, only here we actually figure out which problems we need to handle
       let
         pname = getName attrs;
-        problems = attrs.meta.problems or { } // genAutomaticProblems config attrs;
+        problems = attrs.meta.problems or { } // genAutomaticProblems config attrs requiresMaintainers;
         problemsToHandle = filter (v: v.handler != "ignore") (
           mapAttrsToList (name: problem: rec {
             inherit name;
@@ -529,9 +528,9 @@ rec {
     let
       automaticProblems = genAutomaticProblems config;
     in
-    attrs:
+    attrs: requiresMaintainers:
     mapAttrs (name: problem: { kind = name; } // problem) (
-      (attrs.meta.problems or { }) // automaticProblems attrs
+      (attrs.meta.problems or { }) // automaticProblems attrs requiresMaintainers
     );
 
   processProblems =
