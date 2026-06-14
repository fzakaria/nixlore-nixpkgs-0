From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] fetchFromGitProvider: abstract out archiveUrl, browsableUrl and gitRepoUrl
Date: Sun, 14 Jun 2026 16:08:45 +0000
Message-ID: <531707.patch.eaf2fb303693@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/eaf2fb30369347040ba81f258b53638613d75e63
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix    | 25 +++++++++++++
 .../fetchgitprovider/default.nix              | 35 ++++++-------------
 2 files changed, 36 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 932d79d20e01..c601cbe3edce 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -10,7 +10,12 @@ lib.makeOverridable (
     ];
     extendDrvArgs =
       finalAttrs:
+      let
+        baseUrl = "https://${finalAttrs.domain}/${finalAttrs.owner}/${finalAttrs.repo}";
+        revWithTag = finalAttrs.rev;
+      in
       {
+        browsableUrl ? baseUrl,
         domain ? finalAttrs.githubBase,
         functionName ? "fetchFrom${finalAttrs.providerName}",
         githubBase ? "github.com",
@@ -19,6 +24,7 @@ lib.makeOverridable (
       }@args:
       {
         inherit
+          browsableUrl
           domain
           functionName
           providerName
@@ -32,6 +38,25 @@ lib.makeOverridable (
               finalAttrs.domain
           );
 
+        archiveUrl =
+          args.archiveUrl or (
+            # Use the API endpoint for private repos, as the archive URI doesn't
+            # support access with GitHub's fine-grained access tokens.
+            #
+            # Use the archive URI for non-private repos, as the API endpoint has
+            # relatively restrictive rate limits for unauthenticated users.
+            if finalAttrs.private then
+              let
+                endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
+              in
+              if finalAttrs.domain == "github.com" then
+                "https://api.github.com${endpoint}"
+              else
+                "https://${finalAttrs.domain}/api/v3${endpoint}"
+            else
+              "${baseUrl}/archive/${revWithTag}.tar.gz"
+          );
+
         derivationArgs = {
           inherit githubBase;
         };
diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 835e33dac2c5..f519370e93ce 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -84,6 +84,9 @@ lib.extendMkDerivation rec {
     "netrcMachineName"
     "varBase"
     "varPrefix"
+    "browsableUrl"
+    "archiveUrl"
+    "gitRepoUrl"
     "derivationArgs"
   ]
   ++ (lib.attrNames faUseFetchGit);
@@ -106,6 +109,9 @@ lib.extendMkDerivation rec {
     # NIX_${varPrefix}_GITHUB_PRIVATE
     varBase ? "NIX${lib.optionalString (finalAttrs.varPrefix != null) "_${finalAttrs.varPrefix}"}_${lib.toUpper finalAttrs.providerName}_PRIVATE_",
     netrcMachineName ? finalAttrs.domain,
+    browsableUrl ? null,
+    archiveUrl,
+    gitRepoUrl ? "https://${finalAttrs.domain}/${finalAttrs.owner}/${finalAttrs.repo}.git",
     passthru ? { },
     meta ? { },
     derivationArgs ? { },
@@ -137,11 +143,10 @@ lib.extendMkDerivation rec {
       else
         builtins.unsafeGetAttrPos "rev" args
     );
-    baseUrl = "https://${domain}/${owner}/${repo}";
     newMeta =
       meta
       // {
-        homepage = meta.homepage or baseUrl;
+        ${if finalAttrs.browsableUrl != null then "homepage" else null} = meta.homepage or finalAttrs.browsableUrl;
         identifiers = {
           purlParts =
             if domain == "github.com" then
@@ -186,37 +191,15 @@ lib.extendMkDerivation rec {
       ]);
     };
 
-    gitRepoUrl = "${baseUrl}.git";
-
     fetcherArgs =
       (
         if useFetchGit then
           useFetchGitArgsWDPassing
           // {
             inherit tag rev;
-            url = finalAttrs.gitRepoUrl;
           }
         else
-          let
-            revWithTag = finalAttrs.rev;
-          in
           {
-            # Use the API endpoint for private repos, as the archive URI doesn't
-            # support access with GitHub's fine-grained access tokens.
-            #
-            # Use the archive URI for non-private repos, as the API endpoint has
-            # relatively restrictive rate limits for unauthenticated users.
-            url =
-              if finalAttrs.private then
-                let
-                  endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
-                in
-                if domain == "github.com" then
-                  "https://api.github.com${endpoint}"
-                else
-                  "https://${domain}/api/v3${endpoint}"
-              else
-                "${baseUrl}/archive/${revWithTag}.tar.gz";
             extension = "tar.gz";
           }
       )
@@ -229,6 +212,8 @@ lib.extendMkDerivation rec {
 
         derivationArgs = derivationArgs // {
           inherit
+            archiveUrl
+            browsableUrl
             domain
             gitRepoUrl
             netrcMachineName
@@ -253,6 +238,8 @@ lib.extendMkDerivation rec {
           revCustom = rev;
         };
 
+        url = if finalAttrs.useFetchGit then finalAttrs.gitRepoUrl else finalAttrs.archiveUrl;
+
         meta = newMeta;
       };
   in
