From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] fetchgithub: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:55 +0000
Message-ID: <519141.patch.421e2b73b98b@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/421e2b73b98b0c7fd788e4830f08982cfd3457a1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 38 ++++++++++++++--------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 27a19b53b18d..7a30ec4b5e15 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -5,6 +5,18 @@
   fetchzip,
 }@args:
 let
+  inherit (lib)
+    attrNames
+    functionArgs
+    makeOverridable
+    mapAttrs
+    optionalAttrs
+    optionalString
+    overrideExisting
+    revOrTag
+    setFunctionArgs
+    xor
+    ;
   # Here defines fetchFromGitHub arguments that determines useFetchGit,
   # The attribute value is their default values.
   # As fetchFromGitHub prefers fetchzip for hash stability,
@@ -32,11 +44,11 @@ let
     "forceFetchGit"
   ];
 
-  faUseFetchGit = lib.mapAttrs (_: _: true) useFetchGitArgsDefault;
+  faUseFetchGit = mapAttrs (_: _: true) useFetchGitArgsDefault;
 
-  adjustFunctionArgs = f: lib.setFunctionArgs f (faUseFetchGit // lib.functionArgs f);
+  adjustFunctionArgs = f: setFunctionArgs f (faUseFetchGit // functionArgs f);
 
-  decorate = f: lib.makeOverridable (adjustFunctionArgs f);
+  decorate = f: makeOverridable (adjustFunctionArgs f);
 
   # fetchzip may not be overridable when using external tools, for example nix-prefetch
   fetchzip =
@@ -60,13 +72,13 @@ decorate (
   }@args:
 
   assert (
-    lib.xor (tag == null) (rev == null)
+    xor (tag == null) (rev == null)
     || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both)."
   );
 
   let
     useFetchGit =
-      lib.mapAttrs (
+      mapAttrs (
         name: nonNullDefault:
         if args ? ${name} && (useFetchGitArgsDefaultNullable ? ${name} -> args.${name} != null) then
           args.${name}
@@ -74,7 +86,7 @@ decorate (
           nonNullDefault
       ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
 
-    useFetchGitArgsWDPassing = lib.overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
+    useFetchGitArgsWDPassing = overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
 
     position = (
       if args.meta.description or null != null then
@@ -95,18 +107,18 @@ decorate (
               {
                 type = "github";
                 # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
-                spec = "${owner}/${repo}@${(lib.revOrTag rev tag)}";
+                spec = "${owner}/${repo}@${(revOrTag rev tag)}";
               }
             else
               {
                 type = "generic";
                 # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
-                spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(lib.revOrTag rev tag)}";
+                spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(revOrTag rev tag)}";
               };
         }
         // meta.identifiers or { };
       }
-      // lib.optionalAttrs (position != null) {
+      // optionalAttrs (position != null) {
         # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
         position = "${position.file}:${toString position.line}";
       };
@@ -121,13 +133,13 @@ decorate (
         "githubBase"
         "varPrefix"
       ]
-      ++ (if useFetchGit then excludeUseFetchGitArgNames else lib.attrNames faUseFetchGit)
+      ++ (if useFetchGit then excludeUseFetchGitArgNames else attrNames faUseFetchGit)
     );
-    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
+    varBase = "NIX${optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
     # We prefer fetchzip in cases we don't need submodules as the hash
     # is more stable in that case.
     fetcher = if useFetchGit then fetchgit else fetchzip;
-    privateAttrs = lib.optionalAttrs private {
+    privateAttrs = optionalAttrs private {
       netrcPhase =
         # When using private repos:
         # - Fetching with git works using https://github.com but not with the GitHub API endpoint
@@ -218,7 +230,7 @@ decorate (
         # TODO(@ShamrockLee): Change back to `inherit name;` after reconstruction with lib.extendMkDerivation
         name =
           args.name
-            or (repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
+            or (repoRevToNameMaybe finalAttrs.repo (revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
         meta = newMeta;
       };
   in
