From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] fetchFromGitLab: use fetchFromGitProvider
Date: Sun, 14 Jun 2026 16:08:50 +0000
Message-ID: <531707.patch.0195f58c44da@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/0195f58c44da7eeb2c401db8da68d4a324f80d10
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitlab/default.nix | 215 ++++++++-------------
 1 file changed, 80 insertions(+), 135 deletions(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index 5122e82b4939..461f58314b22 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -1,151 +1,96 @@
 {
   lib,
-  repoRevToNameMaybe,
-  fetchgit,
-  fetchzip,
+  fetchFromGitProvider,
 }:
 
+let
+  nullIfNot = condition: if !condition then v: null else v: v;
+in
 lib.makeOverridable (
-  # gitlab example
-  {
-    owner,
-    repo,
-    rev ? null,
-    tag ? null,
-    name ? repoRevToNameMaybe repo (lib.revOrTag rev tag) "gitlab",
-    protocol ? "https",
-    domain ? "gitlab.com",
-    group ? null,
-    fetchSubmodules ? false,
-    leaveDotGit ? false,
-    deepClone ? false,
-    forceFetchGit ? false,
-    sparseCheckout ? [ ],
-    private ? false,
-    varPrefix ? null,
-    ... # For hash agility
-  }@args:
+  lib.extendMkDerivation {
+    constructDrv = fetchFromGitProvider;
 
-  assert (
-    lib.xor (tag == null) (rev == null)
-    || throw "fetchFromGitLab requires one of either `rev` or `tag` to be provided (not both)."
-  );
-
-  let
-    slug = lib.concatStringsSep "/" (
-      (lib.optional (group != null) group)
-      ++ [
-        owner
-        repo
-      ]
-    );
-    revWithTag = if tag != null then "refs/tags/" + tag else rev;
-    escapedSlug = lib.replaceStrings [ "." "/" ] [ "%2E" "%2F" ] slug;
-    escapedRevWithTag = lib.replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ] revWithTag;
-    passthruAttrs = removeAttrs args [
+    excludeDrvArgNames = [
       "protocol"
-      "domain"
-      "owner"
       "group"
-      "repo"
-      "rev"
-      "tag"
-      "fetchSubmodules"
-      "forceFetchGit"
-      "private"
-      "varPrefix"
-      "leaveDotGit"
-      "deepClone"
     ];
 
-    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITLAB_PRIVATE_";
-    useFetchGit =
-      fetchSubmodules || leaveDotGit || deepClone || forceFetchGit || (sparseCheckout != [ ]);
-    fetcher = if useFetchGit then fetchgit else fetchzip;
-
-    privateAttrs = lib.optionalAttrs private (
-      if protocol != "https" then
-        throw "private token login is only supported for https"
-      else
-        {
-          netrcPhase = ''
-            if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
-              echo "Error: Private fetchFromGitLab requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
-              exit 1
-            fi
-          ''
-          + (
-            if useFetchGit then
-              # GitLab supports HTTP Basic Authentication only when Git is used:
-              # https://docs.gitlab.com/ee/user/project/settings/project_access_tokens.html#project-access-tokens
-              ''
-                cat > netrc <<EOF
-                machine ${domain}
-                        login ''$${varBase}USERNAME
-                        password ''$${varBase}PASSWORD
-                EOF
-              ''
-            else
-              # Access via the GitLab API requires a custom header and does not work
-              # with HTTP Basic Authentication:
-              # https://docs.gitlab.com/ee/api/#personalprojectgroup-access-tokens
-              ''
-                # needed because fetchurl always sets --netrc-file if a netrcPhase is present
-                touch netrc
+    extendDrvArgs =
+      finalAttrs:
+      let
+        slug = lib.concatStringsSep "/" (
+          (lib.optional (finalAttrs.group != null) finalAttrs.group)
+          ++ [
+            finalAttrs.owner
+            finalAttrs.repo
+          ]
+        );
+        revWithTag = finalAttrs.rev;
+        escapedSlug = lib.replaceStrings [ "." "/" ] [ "%2E" "%2F" ] slug;
+        escapedRevWithTag = lib.replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ] revWithTag;
+      in
+      {
+        providerName ? "GitLab",
+        functionName ? "fetchFrom${finalAttrs.providerName}",
+        protocol ? "https",
+        domain ? "gitlab.com",
+        group ? null,
+        browsableUrl ? "${finalAttrs.protocol}://${finalAttrs.domain}/${slug}/",
+        archiveUrl ? "${finalAttrs.protocol}://${finalAttrs.domain}/api/v4/projects/${escapedSlug}/repository/archive.tar.gz?sha=${escapedRevWithTag}",
+        gitRepoUrl ? "${finalAttrs.protocol}://${finalAttrs.domain}/${slug}.git",
+        ...
+      }@args:
+      {
+        inherit
+          archiveUrl
+          browsableUrl
+          domain
+          functionName
+          gitRepoUrl
+          providerName
+          ;
 
-                cat > private-token <<EOF
-                PRIVATE-TOKEN: ''$${varBase}PASSWORD
-                EOF
-                curlOpts="$curlOpts --header @./private-token"
-              ''
-          );
-          netrcImpureEnvVars = [
-            "${varBase}USERNAME"
-            "${varBase}PASSWORD"
-          ];
-        }
-    );
+        netrcPhase =
+          args.netrcPhase or (nullIfNot finalAttrs.private (
+            lib.throwIfNot (protocol == "https") "private token login is only supported for https" ''
+              if [ -z "''$${finalAttrs.varBase}USERNAME" -o -z "''$${finalAttrs.varBase}PASSWORD" ]; then
+                echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${finalAttrs.varBase}USERNAME and ${finalAttrs.varBase}PASSWORD env vars set." >&2
+                exit 1
+              fi
+            ''
+            + (
+              if finalAttrs.useFetchGit then
+                # GitLab supports HTTP Basic Authentication only when Git is used:
+                # https://docs.gitlab.com/ee/user/project/settings/project_access_tokens.html#project-access-tokens
+                ''
+                  cat > netrc <<EOF
+                  machine $netrcMachineName
+                          login ''$${finalAttrs.varBase}USERNAME
+                          password ''$${finalAttrs.varBase}PASSWORD
+                  EOF
+                ''
+              else
+                # Access via the GitLab API requires a custom header and does not work
+                # with HTTP Basic Authentication:
+                # https://docs.gitlab.com/ee/api/#personalprojectgroup-access-tokens
+                ''
+                  # needed because fetchurl always sets --netrc-file if a netrcPhase is present
+                  touch netrc
 
-    gitRepoUrl = "${protocol}://${domain}/${slug}.git";
+                  cat > private-token <<EOF
+                  PRIVATE-TOKEN: ''$${finalAttrs.varBase}PASSWORD
+                  EOF
+                  curlOpts="$curlOpts --header @./private-token"
+                ''
+            )
+          ));
 
-    fetcherArgs =
-      (
-        if useFetchGit then
-          {
-            inherit
-              rev
-              deepClone
-              tag
-              fetchSubmodules
-              sparseCheckout
-              leaveDotGit
-              ;
-            url = gitRepoUrl;
-          }
-        else
-          {
-            url = "${protocol}://${domain}/api/v4/projects/${escapedSlug}/repository/archive.tar.gz?sha=${escapedRevWithTag}";
-
-            passthru = {
-              inherit gitRepoUrl;
-            };
-          }
-      )
-      // privateAttrs
-      // passthruAttrs
-      // {
-        inherit name;
+        derivationArgs = {
+          inherit
+            group
+            protocol
+            ;
+        };
       };
-  in
-
-  fetcher fetcherArgs
-  // {
-    meta.homepage = "${protocol}://${domain}/${slug}/";
-    inherit
-      tag
-      owner
-      repo
-      ;
-    rev = revWithTag;
   }
 )
