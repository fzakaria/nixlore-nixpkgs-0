From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] meta.problems: pass hostPlatform into automatic problem checks
Date: Fri, 24 Jul 2026 13:02:17 +0000
Message-ID: <545234.patch.ac56dbf1db19@nixpkgs.nixlore.dev>
In-Reply-To: <545234@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234/commits/ac56dbf1db1924349a12798e7333ff5cbc7d9702
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is helpful to make errors depend on the hostPlatform and the
attributes in a package. One famous candidate is the `unsupported`
platforms attribute that needs both the knowledge of the current
nixpkgs hostPlatform and the packages meta.platforms attribute.
---
 pkgs/stdenv/generic/check-meta.nix |  5 +++--
 pkgs/stdenv/generic/problems.nix   | 31 +++++++++++++++++++-----------
 2 files changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 9e2317d49ad7..461837e1e792 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -653,7 +653,7 @@ let
       unsupported = hasUnsupportedPlatform' attrs;
       insecure = isMarkedInsecure attrs;
 
-      problems = completeMetaProblems config attrs;
+      problems = completeMetaProblems config hostPlatform attrs;
 
       available =
         validity.valid != "no"
@@ -701,11 +701,12 @@ let
     hostPlatform:
     let
       checkValidity' = checkValidity hostPlatform;
+      checkProblems' = checkProblems hostPlatform;
     in
     { meta, attrs }:
     let
       invalid = checkValidity' attrs;
-      problems = checkProblems attrs;
+      problems = checkProblems' attrs;
     in
     if invalid == null then
       if problems == null then
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 32592909f146..3beac52841fd 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -52,6 +52,14 @@ rec {
     unique
     ;
 
+  inherit (lib.meta)
+    platformMatch
+    ;
+
+  inherit (builtins)
+    getEnv
+    ;
+
   handlers = rec {
     # Ordered from less to more
     levels = [
@@ -87,13 +95,13 @@ rec {
           # If `description` is not defined, the derivation is probably not a package.
           # Simply checking whether `meta` is defined is insufficient,
           # as some fetchers and trivial builders do define meta.
-          config: attrs:
+          config: _hostPlatform: attrs:
           # Order of checks optimised for short-circuiting the common case of having maintainers
           (attrs.meta.maintainers or [ ] == [ ])
           && (attrs.meta.teams or [ ] == [ ])
           && (!attrs ? outputHash)
           && (attrs ? meta.description);
-        value = _config: _attrs: {
+        value = _config: _hostPlatform: _attrs: {
           message = "This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.";
         };
       };
@@ -114,13 +122,14 @@ rec {
                 "config.allowBrokenPredicate is deprecated, use config.problems.handlers.myPackage.broken = \"warn\" for individual packages instead."
                 config.allowBrokenPredicate;
           in
+          _hostPlatform:
           if allowBroken then
             attrs: false
           else if config ? allowBrokenPredicate then
             attrs: attrs ? meta.broken && attrs.meta.broken && !allowBrokenPredicate attrs
           else
             attrs: attrs ? meta.broken && attrs.meta.broken;
-        value = _config: _attrs: {
+        value = _config: _hostPlatform: _attrs: {
           message = "This package is broken.";
         };
       };
@@ -153,10 +162,10 @@ rec {
   );
 
   genAutomaticProblems =
-    config: attrs:
+    config: hostPlatform: attrs:
     listToAttrs (
-      map (problem: lib.nameValuePair problem.kindName (problem.value config attrs)) (
-        filter (problem: problem.condition config attrs) automaticProblems
+      map (problem: lib.nameValuePair problem.kindName (problem.value config hostPlatform attrs)) (
+        filter (problem: problem.condition config hostPlatform attrs) automaticProblems
       )
     );
 
@@ -473,7 +482,7 @@ rec {
     };
 
   genCheckProblems =
-    config:
+    config: hostPlatform:
     let
       # This is here so that it gets cached for a (checkProblems config) thunk
       inherit (genHandlerSwitch config)
@@ -490,7 +499,7 @@ rec {
       automaticProblemsConfigCache = concatMap (
         problem:
         optional (elem problem.kindName configuredProblems) {
-          condition = problem.condition config;
+          condition = problem.condition config hostPlatform;
           handler = handlerForProblem problem.kindName problem.kindName;
         }
       ) automaticProblems;
@@ -515,7 +524,7 @@ rec {
       # Slow path, only here we actually figure out which problems we need to handle
       let
         pname = getName attrs;
-        problems = attrs.meta.problems or { } // genAutomaticProblems config attrs;
+        problems = attrs.meta.problems or { } // genAutomaticProblems config hostPlatform attrs;
         problemsToHandle = filter (v: v.handler != "ignore") (
           mapAttrsToList (name: problem: rec {
             inherit name;
@@ -529,9 +538,9 @@ rec {
       processProblems pname problemsToHandle;
 
   completeMetaProblems =
-    config: attrs:
+    config: hostPlatform: attrs:
     mapAttrs (name: problem: { kind = name; } // problem) (
-      (attrs.meta.problems or { }) // genAutomaticProblems config attrs
+      (attrs.meta.problems or { }) // genAutomaticProblems config hostPlatform attrs
     );
 
   processProblems =
