From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] pkgs/fetchgithub: inherit lib functions
Date: Tue, 17 Nov 2026 00:17:49 +0000
Message-ID: <589252.patch.4dfb80817d7d@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/4dfb80817d7dbf438f55344bbe151297368ef8b1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 46 ++++++++++++++--------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 27a19b53b18d..22694aa44a33 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -5,6 +5,20 @@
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
+    unsafeGetAttrPos
+    xor
+    ;
+
   # Here defines fetchFromGitHub arguments that determines useFetchGit,
   # The attribute value is their default values.
   # As fetchFromGitHub prefers fetchzip for hash stability,
@@ -32,11 +46,11 @@ let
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
@@ -60,13 +74,13 @@ decorate (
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
@@ -74,15 +88,15 @@ decorate (
           nonNullDefault
       ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
 
-    useFetchGitArgsWDPassing = lib.overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
+    useFetchGitArgsWDPassing = overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
 
     position = (
       if args.meta.description or null != null then
-        builtins.unsafeGetAttrPos "description" args.meta
+        unsafeGetAttrPos "description" args.meta
       else if tag != null then
-        builtins.unsafeGetAttrPos "tag" args
+        unsafeGetAttrPos "tag" args
       else
-        builtins.unsafeGetAttrPos "rev" args
+        unsafeGetAttrPos "rev" args
     );
     baseUrl = "https://${githubBase}/${owner}/${repo}";
     newMeta =
@@ -95,18 +109,18 @@ decorate (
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
@@ -121,13 +135,13 @@ decorate (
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
@@ -218,7 +232,7 @@ decorate (
         # TODO(@ShamrockLee): Change back to `inherit name;` after reconstruction with lib.extendMkDerivation
         name =
           args.name
-            or (repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
+            or (repoRevToNameMaybe finalAttrs.repo (revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
         meta = newMeta;
       };
   in
