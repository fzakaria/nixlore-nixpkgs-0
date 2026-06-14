From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] fetchFromGitProvider: take varBase
Date: Sun, 14 Jun 2026 16:08:43 +0000
Message-ID: <531707.patch.596e14ca6dd8@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/596e14ca6dd82efb7ab71ce23946c02a318c0bdb
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitprovider/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 52b11fde19d4..7dbe0d09777f 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -82,6 +82,7 @@ lib.extendMkDerivation rec {
     "private"
     "domain"
     "netrcMachineName"
+    "varBase"
     "varPrefix"
     "derivationArgs"
   ]
@@ -100,6 +101,10 @@ lib.extendMkDerivation rec {
     private ? false,
     domain,
     varPrefix ? null,
+    # For example, fetchFromGitHub's varBase defaults to
+    # NIX_GITHUB_PRIVATE if varPrefix == null, or otherwise
+    # NIX_${varPrefix}_GITHUB_PRIVATE
+    varBase ? "NIX${lib.optionalString (finalAttrs.varPrefix != null) "_${finalAttrs.varPrefix}"}_${lib.toUpper finalAttrs.providerName}_PRIVATE_",
     netrcMachineName ? finalAttrs.domain,
     passthru ? { },
     meta ? { },
@@ -158,27 +163,26 @@ lib.extendMkDerivation rec {
         # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
         position = "${position.file}:${toString position.line}";
       };
-    varBase = "NIX${lib.optionalString (finalAttrs.varPrefix != null) "_${finalAttrs.varPrefix}"}_GITHUB_PRIVATE_";
     privateAttrs = {
       netrcPhase = args.netrcPhase or (
         # When using private repos:
         # - Fetching with git works using https://github.com but not with the GitHub API endpoint
         # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
         nullIfNot finalAttrs.private ''
-          if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
+          if [ -z "''$${finalAttrs.varBase}USERNAME" -o -z "''$${finalAttrs.varBase}PASSWORD" ]; then
             echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
             exit 1
           fi
           cat > netrc <<EOF
           machine $netrcMachineName
-                  login ''$${varBase}USERNAME
-                  password ''$${varBase}PASSWORD
+                  login ''$${finalAttrs.varBase}USERNAME
+                  password ''$${finalAttrs.varBase}PASSWORD
           EOF
         ''
       );
       netrcImpureEnvVars = args.netrcImpureEnvVars or (lib.optionals finalAttrs.private [
-        "${varBase}USERNAME"
-        "${varBase}PASSWORD"
+        "${finalAttrs.varBase}USERNAME"
+        "${finalAttrs.varBase}PASSWORD"
       ]);
     };
 
@@ -237,6 +241,7 @@ lib.extendMkDerivation rec {
             repo
             tag
             useFetchGit
+            varBase
             varPrefix
             ;
 
