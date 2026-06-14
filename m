From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Sun, 14 Jun 2026 16:08:35 +0000
Message-ID: <531707.patch.3ec4cd39b440@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/3ec4cd39b44085273194ab1e00670f0b19a4bd6c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix    | 29 ++++++++++++++++++
 .../fetchgitprovider/default.nix              | 30 +++++++++----------
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 46 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/build-support/fetchgithub/default.nix

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
new file mode 100644
index 000000000000..58f2765c1c5e
--- /dev/null
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitProvider,
+}:
+let
+  decorate =
+    f:
+    lib.makeOverridable (
+      lib.setFunctionArgs f (lib.functionArgs fetchFromGitProvider // lib.functionArgs f)
+    );
+in
+decorate (
+  {
+    githubBase ? "github.com",
+    ...
+  }@args:
+  fetchFromGitProvider (
+    removeAttrs args [
+      "githubBase"
+    ]
+    // {
+      domain = githubBase;
+      functionName = "fetchFromGitHub";
+      derivationArgs = {
+        inherit githubBase;
+      };
+    }
+  )
+)
diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index ed08d0ef7615..48edb5c5b0df 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -34,15 +34,13 @@ let
 
   faUseFetchGit = lib.mapAttrs (_: _: true) useFetchGitArgsDefault;
 
-  adjustFunctionArgs = f: lib.setFunctionArgs f (faUseFetchGit // lib.functionArgs f);
-
-  decorate = f: lib.makeOverridable (adjustFunctionArgs f);
+  mirrorArgs = f: lib.setFunctionArgs f (faUseFetchGit // lib.functionArgs f);
 
   # fetchzip may not be overridable when using external tools, for example nix-prefetch
   fetchzip =
     if args.fetchzip ? override then args.fetchzip.override { withUnzip = false; } else args.fetchzip;
 in
-decorate (
+mirrorArgs (
   {
     owner,
     repo,
@@ -52,10 +50,11 @@ decorate (
     # TODO(@ShamrockLee): Add back after reconstruction with lib.extendMkDerivation
     # name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github",
     private ? false,
-    githubBase ? "github.com",
+    domain,
     varPrefix ? null,
     passthru ? { },
     meta ? { },
+    derivationArgs ? { },
     ... # For hash agility and additional fetchgit arguments
   }@args:
 
@@ -84,14 +83,14 @@ decorate (
       else
         builtins.unsafeGetAttrPos "rev" args
     );
-    baseUrl = "https://${githubBase}/${owner}/${repo}";
+    baseUrl = "https://${domain}/${owner}/${repo}";
     newMeta =
       meta
       // {
         homepage = meta.homepage or baseUrl;
         identifiers = {
           purlParts =
-            if githubBase == "github.com" then
+            if domain == "github.com" then
               {
                 type = "github";
                 # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
@@ -118,8 +117,9 @@ decorate (
         "rev"
         "functionName"
         "private"
-        "githubBase"
+        "domain"
         "varPrefix"
+        "derivationArgs"
       ]
       ++ (if useFetchGit then excludeUseFetchGitArgNames else lib.attrNames faUseFetchGit)
     );
@@ -133,7 +133,7 @@ decorate (
         # - Fetching with git works using https://github.com but not with the GitHub API endpoint
         # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
         let
-          machineName = if githubBase == "github.com" && !useFetchGit then "api.github.com" else githubBase;
+          machineName = if domain == "github.com" && !useFetchGit then "api.github.com" else domain;
         in
         ''
           if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
@@ -164,9 +164,9 @@ decorate (
             inherit tag rev;
             url = gitRepoUrl;
             inherit passthru;
-            derivationArgs = {
+            derivationArgs = derivationArgs // {
               inherit
-                githubBase
+                domain
                 owner
                 repo
                 ;
@@ -187,16 +187,16 @@ decorate (
                 let
                   endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
                 in
-                if githubBase == "github.com" then
+                if domain == "github.com" then
                   "https://api.github.com${endpoint}"
                 else
-                  "https://${githubBase}/api/v3${endpoint}"
+                  "https://${domain}/api/v3${endpoint}"
               else
                 "${baseUrl}/archive/${revWithTag}.tar.gz";
             extension = "tar.gz";
-            derivationArgs = {
+            derivationArgs = derivationArgs // {
               inherit
-                githubBase
+                domain
                 owner
                 repo
                 tag
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67006642952f..6c58721bce57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -649,6 +649,8 @@ with pkgs;
 
   fetchFromGitHub = callPackage ../build-support/fetchgithub { };
 
+  fetchFromGitProvider = callPackage ../build-support/fetchgitprovider { };
+
   fetchFromHuggingFace = callPackage ../build-support/fetchhuggingface { };
 
   fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
