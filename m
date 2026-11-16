From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] pkgs/fetchgithub: base variable names off fetchzip
Date: Mon, 16 Nov 2026 14:53:01 +0000
Message-ID: <589054.patch.0fd8ab583900@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/0fd8ab583900226cc843656d765d1c54cb482283
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchzip is the one that's used for most derivations, when fetchgit
specific attributes aren't set. To align better with this, base our
variable names on fetchzip. Also generally make names clearer.
---
 pkgs/build-support/fetchgithub/default.nix | 85 +++++++++++-----------
 1 file changed, 42 insertions(+), 43 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 146d974dbabc..bfadc9253410 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -6,7 +6,7 @@
 }@args:
 let
   inherit (lib)
-    any
+    all
     attrNames
     functionArgs
     intersectAttrs
@@ -31,38 +31,37 @@ let
   ];
   # useFetchGitArgsWD to exclude from automatic passing.
   # Other useFetchGitArgsWD will pass down to fetchgit.
-  excludeUseFetchGitArgNames = [
+  excludedFetchGitArgs = [
     "forceFetchGit"
   ];
 
-  removedPassthruFetchGitNames = removedPassthruBaseNames ++ excludeUseFetchGitArgNames;
-  removedPassthruFetchZipNames = removedPassthruBaseNames ++ attrNames useFetchGitArgsDefault;
+  removedPassthruFetchGitNames = removedPassthruBaseNames ++ excludedFetchGitArgs;
+  removedPassthruFetchZipNames = removedPassthruBaseNames ++ attrNames fetchZipDefaults;
 
-  # Here defines fetchFromGitHub arguments that determines useFetchGit,
+  # Here defines fetchFromGitHub arguments that determines useFetchZip,
   # The attribute value is their default values.
   # As fetchFromGitHub prefers fetchzip for hash stability,
-  # `defaultFetchGitArgs` attributes should lead to `useFetchGit = false`.
-  useFetchGitArgsDefault = {
+  # `fetchZipDefaults` attributes should lead to `useFetchGit = true`.
+  fetchZipDefaults = {
     deepClone = false;
     fetchSubmodules = false; # This differs from fetchgit's default
     fetchLFS = false;
     forceFetchGit = false;
-    leaveDotGit = null;
+    leaveDotGit = false;
     postCheckout = "";
     rootDir = "";
-    sparseCheckout = null;
-  };
-  useFetchGitArgsDefaultNullable = {
-    leaveDotGit = false;
     sparseCheckout = [ ];
   };
+  fetchZipNullableArgs = {
+    leaveDotGit = null;
+    sparseCheckout = null;
+  };
+  fetchZipDefaultsNulled = fetchZipDefaults // fetchZipNullableArgs;
 
-  useFetchGitArgsExcluded = removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames;
-  useFetchGitargsDefaultNonNull = useFetchGitArgsDefault // useFetchGitArgsDefaultNullable;
-
-  faUseFetchGit = mapAttrs (_: _: true) useFetchGitArgsDefault;
+  fetchGitDefaults = removeAttrs fetchZipDefaultsNulled excludedFetchGitArgs;
+  fetchGitFunctionArgs = mapAttrs (_: _: true) fetchZipDefaults;
 
-  adjustFunctionArgs = f: setFunctionArgs f (faUseFetchGit // functionArgs f);
+  adjustFunctionArgs = f: setFunctionArgs f (fetchGitFunctionArgs // functionArgs f);
 
   decorate = f: makeOverridable (adjustFunctionArgs f);
 
@@ -92,14 +91,14 @@ decorate (
     || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both).";
 
   let
-    useFetchGit = any (
+    useFetchZip = all (
       arg:
-      # this argument determines whether to use fetchzip
-      useFetchGitargsDefaultNonNull ? ${arg}
-      # it's different from the fetchzip default
-      && useFetchGitargsDefaultNonNull.${arg} != args.${arg}
-      # and it's not a null attribute that's allowed to be null
-      && !(args.${arg} == null && useFetchGitArgsDefaultNullable ? ${arg})
+      # this argument doesn't matter for choosing fetchzip/fetchgit
+      !fetchZipDefaults ? ${arg}
+      # or it's equal to the fetchzip default
+      || fetchZipDefaults.${arg} == args.${arg}
+      # or it's null and therefore ignored
+      || (args.${arg} == null && fetchZipNullableArgs ? ${arg})
     ) (attrNames args);
 
     position = (
@@ -115,28 +114,13 @@ decorate (
   in
   # We prefer fetchzip in cases we don't need submodules as the hash
   # is more stable in that case.
-  (if useFetchGit then fetchgit else fetchzip) (
+  (if useFetchZip then fetchzip else fetchgit) (
     finalAttrs:
     removeAttrs args (
-      if useFetchGit then removedPassthruFetchGitNames else removedPassthruFetchZipNames
+      if useFetchZip then removedPassthruFetchZipNames else removedPassthruFetchGitNames
     )
     // (
-      if useFetchGit then
-        useFetchGitArgsExcluded
-        // intersectAttrs useFetchGitArgsExcluded args
-        // {
-          inherit tag rev;
-          url = "${baseUrl}.git";
-          inherit passthru;
-          derivationArgs = {
-            inherit
-              githubBase
-              owner
-              repo
-              ;
-          };
-        }
-      else
+      if useFetchZip then
         let
           revWithTag = finalAttrs.rev;
         in
@@ -176,6 +160,21 @@ decorate (
           }
           // passthru;
         }
+      else
+        fetchGitDefaults
+        // intersectAttrs fetchGitDefaults args
+        // {
+          inherit tag rev;
+          url = "${baseUrl}.git";
+          inherit passthru;
+          derivationArgs = {
+            inherit
+              githubBase
+              owner
+              repo
+              ;
+          };
+        }
     )
     // optionalAttrs private {
       netrcPhase =
@@ -183,7 +182,7 @@ decorate (
         # - Fetching with git works using https://github.com but not with the GitHub API endpoint
         # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
         let
-          machineName = if githubBase == "github.com" && !useFetchGit then "api.github.com" else githubBase;
+          machineName = if githubBase == "github.com" && useFetchZip then "api.github.com" else githubBase;
         in
         ''
           if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
