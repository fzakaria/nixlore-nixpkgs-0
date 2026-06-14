From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] fetchFromGitProvider: make privateAttrs's key invariant and value overridable
Date: Sun, 14 Jun 2026 16:08:41 +0000
Message-ID: <531707.patch.6af5031e28bf@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/6af5031e28bf3e47468ea2bc689a3e0c435899ff
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchgitprovider/default.nix              | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 1516173ead19..9c3393091ece 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -41,6 +41,8 @@ let
   checkRevTag =
     rev: tag:
     lib.throwIfNot (lib.xor (tag == null) (rev == null)) "fetchFromGitProvider requires one of either `rev` or `tag` to be provided (not both).";
+
+  nullIfNot = condition: if condition then v: v else v: null;
 in
 lib.extendMkDerivation rec {
   constructDrv = {
@@ -154,16 +156,16 @@ lib.extendMkDerivation rec {
         # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
         position = "${position.file}:${toString position.line}";
       };
-    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
-    privateAttrs = lib.optionalAttrs private {
-      netrcPhase =
+    varBase = "NIX${lib.optionalString (finalAttrs.varPrefix != null) "_${finalAttrs.varPrefix}"}_GITHUB_PRIVATE_";
+    privateAttrs = {
+      netrcPhase = args.netrcPhase or (
         # When using private repos:
         # - Fetching with git works using https://github.com but not with the GitHub API endpoint
         # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
         let
           machineName = if domain == "github.com" && !useFetchGit then "api.github.com" else domain;
         in
-        ''
+        nullIfNot finalAttrs.private ''
           if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
             echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
             exit 1
@@ -173,11 +175,12 @@ lib.extendMkDerivation rec {
                   login ''$${varBase}USERNAME
                   password ''$${varBase}PASSWORD
           EOF
-        '';
-      netrcImpureEnvVars = [
+        ''
+      );
+      netrcImpureEnvVars = args.netrcImpureEnvVars or (lib.optionals finalAttrs.private [
         "${varBase}USERNAME"
         "${varBase}PASSWORD"
-      ];
+      ]);
     };
 
     gitRepoUrl = "${baseUrl}.git";
@@ -202,7 +205,7 @@ lib.extendMkDerivation rec {
             # Use the archive URI for non-private repos, as the API endpoint has
             # relatively restrictive rate limits for unauthenticated users.
             url =
-              if private then
+              if finalAttrs.private then
                 let
                   endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
                 in
@@ -229,10 +232,12 @@ lib.extendMkDerivation rec {
           inherit
             domain
             owner
+            private
             providerName
             repo
             tag
             useFetchGit
+            varPrefix
             ;
 
           # This rev is revWithTag
