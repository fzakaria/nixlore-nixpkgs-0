From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] fetchFromGitProvider: format expression after restructured with lib.extendMkDerivation
Date: Sun, 14 Jun 2026 16:08:48 +0000
Message-ID: <531707.patch.55f57e14eb1c@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/55f57e14eb1c401294dc5215e7a662a715855c40
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchgitprovider/default.nix              | 301 +++++++++---------
 1 file changed, 156 insertions(+), 145 deletions(-)

diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 8815d5fbf828..a4bca67a2f70 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -40,7 +40,9 @@ let
 
   checkRevTag =
     rev: tag:
-    lib.throwIfNot (lib.xor (tag == null) (rev == null)) "fetchFromGitProvider requires one of either `rev` or `tag` to be provided (not both).";
+    lib.throwIfNot (lib.xor (tag == null) (
+      rev == null
+    )) "fetchFromGitProvider requires one of either `rev` or `tag` to be provided (not both).";
 
   nullIfNot = condition: if condition then v: v else v: null;
 in
@@ -58,13 +60,14 @@ lib.extendMkDerivation rec {
       in
       if useFetchGit then
         result.overrideAttrs (
-          finalAttrs: previousAttrs:
-          {
+          finalAttrs: previousAttrs: {
             # Check revWithTag for fetchgit-constructed result derivation.
-            rev = checkRevTag finalAttrs.revCustom finalAttrs.tag (fetchgit.getRevWithTag {
-              inherit (finalAttrs) tag;
-              rev = finalAttrs.revCustom;
-            });
+            rev = checkRevTag finalAttrs.revCustom finalAttrs.tag (
+              fetchgit.getRevWithTag {
+                inherit (finalAttrs) tag;
+                rev = finalAttrs.revCustom;
+              }
+            );
           }
         )
       else
@@ -92,157 +95,165 @@ lib.extendMkDerivation rec {
   ++ (lib.attrNames faUseFetchGit);
 
   extendDrvArgs =
-  finalAttrs:
-  {
-    owner,
-    repo,
-    tag ? null,
-    rev ? null,
-    providerName,
-    functionName ? "fetchFrom${finalAttrs.providerName}",
-    name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) (lib.toLower finalAttrs.providerName),
-    private ? false,
-    domain,
-    varPrefix ? null,
-    # For example, fetchFromGitHub's varBase defaults to
-    # NIX_GITHUB_PRIVATE if varPrefix == null, or otherwise
-    # NIX_${varPrefix}_GITHUB_PRIVATE
-    varBase ? "NIX${lib.optionalString (finalAttrs.varPrefix != null) "_${finalAttrs.varPrefix}"}_${lib.toUpper finalAttrs.providerName}_PRIVATE_",
-    netrcMachineName ? finalAttrs.domain,
-    browsableUrl ? null,
-    archiveUrl,
-    gitRepoUrl ? "https://${finalAttrs.domain}/${finalAttrs.owner}/${finalAttrs.repo}.git",
-    passthru ? { },
-    meta ? { },
-    derivationArgs ? { },
-    ... # For hash agility and additional fetchgit arguments
-  }@args:
-
-  assert (
-    lib.xor (tag == null) (rev == null)
-    || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both)."
-  );
-
-  let
-    useFetchGit =
-      lib.mapAttrs (
-        name: nonNullDefault:
-        if args ? ${name} && (useFetchGitArgsDefaultNullable ? ${name} -> args.${name} != null) then
-          args.${name}
-        else
-          nonNullDefault
-      ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
-
-    useFetchGitArgsWDPassing = lib.overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
+    finalAttrs:
+    {
+      owner,
+      repo,
+      tag ? null,
+      rev ? null,
+      providerName,
+      functionName ? "fetchFrom${finalAttrs.providerName}",
+      name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) (
+        lib.toLower finalAttrs.providerName
+      ),
+      private ? false,
+      domain,
+      varPrefix ? null,
+      # For example, fetchFromGitHub's varBase defaults to
+      # NIX_GITHUB_PRIVATE if varPrefix == null, or otherwise
+      # NIX_${varPrefix}_GITHUB_PRIVATE
+      varBase ? "NIX${
+        lib.optionalString (finalAttrs.varPrefix != null) "_${finalAttrs.varPrefix}"
+      }_${lib.toUpper finalAttrs.providerName}_PRIVATE_",
+      netrcMachineName ? finalAttrs.domain,
+      browsableUrl ? null,
+      archiveUrl,
+      gitRepoUrl ? "https://${finalAttrs.domain}/${finalAttrs.owner}/${finalAttrs.repo}.git",
+      passthru ? { },
+      meta ? { },
+      derivationArgs ? { },
+      ... # For hash agility and additional fetchgit arguments
+    }@args:
 
-    position = (
-      if args.meta.description or null != null then
-        builtins.unsafeGetAttrPos "description" args.meta
-      else if tag != null then
-        builtins.unsafeGetAttrPos "tag" args
-      else
-        builtins.unsafeGetAttrPos "rev" args
+    assert (
+      lib.xor (tag == null) (rev == null)
+      || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both)."
     );
-    newMeta =
-      meta
-      // {
-        ${if finalAttrs.browsableUrl != null then "homepage" else null} = meta.homepage or finalAttrs.browsableUrl;
-        identifiers = {
-          purlParts = {
-            type = "generic";
-            # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
-            spec = "${finalAttrs.repo}?vcs_url=${finalAttrs.gitRepoUrl}@${(lib.revOrTag finalAttrs.revCustom finalAttrs.tag)}";
-          };
-        }
-        // meta.identifiers or { };
-      }
-      // lib.optionalAttrs (position != null) {
-        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
-        position = "${position.file}:${toString position.line}";
-      };
-    privateAttrs = {
-      netrcPhase = args.netrcPhase or (
-        # When using private repos:
-        # - Fetching with git works using https://github.com but not with the GitHub API endpoint
-        # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
-        nullIfNot finalAttrs.private ''
-          if [ -z "''$${finalAttrs.varBase}USERNAME" -o -z "''$${finalAttrs.varBase}PASSWORD" ]; then
-            echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
-            exit 1
-          fi
-          cat > netrc <<EOF
-          machine $netrcMachineName
-                  login ''$${finalAttrs.varBase}USERNAME
-                  password ''$${finalAttrs.varBase}PASSWORD
-          EOF
-        ''
-      );
-      netrcImpureEnvVars = args.netrcImpureEnvVars or (lib.optionals finalAttrs.private [
-        "${finalAttrs.varBase}USERNAME"
-        "${finalAttrs.varBase}PASSWORD"
-      ]);
-    };
-
-    fetcherArgs =
-      (
-        if useFetchGit then
-          useFetchGitArgsWDPassing
-          // {
-            inherit tag rev;
-          }
+
+    let
+      useFetchGit =
+        lib.mapAttrs (
+          name: nonNullDefault:
+          if args ? ${name} && (useFetchGitArgsDefaultNullable ? ${name} -> args.${name} != null) then
+            args.${name}
+          else
+            nonNullDefault
+        ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
+
+      useFetchGitArgsWDPassing = lib.overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
+
+      position = (
+        if args.meta.description or null != null then
+          builtins.unsafeGetAttrPos "description" args.meta
+        else if tag != null then
+          builtins.unsafeGetAttrPos "tag" args
         else
-          {
-            extension = "tar.gz";
+          builtins.unsafeGetAttrPos "rev" args
+      );
+      newMeta =
+        meta
+        // {
+          ${if finalAttrs.browsableUrl != null then "homepage" else null} =
+            meta.homepage or finalAttrs.browsableUrl;
+          identifiers = {
+            purlParts = {
+              type = "generic";
+              # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
+              spec = "${finalAttrs.repo}?vcs_url=${finalAttrs.gitRepoUrl}@${(lib.revOrTag finalAttrs.revCustom finalAttrs.tag)}";
+            };
           }
-      )
-      // privateAttrs
-      // {
-        inherit
-          name
-          passthru
-          ;
-
-        derivationArgs = derivationArgs // {
+          // meta.identifiers or { };
+        }
+        // lib.optionalAttrs (position != null) {
+          # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
+          position = "${position.file}:${toString position.line}";
+        };
+      privateAttrs = {
+        netrcPhase =
+          args.netrcPhase or (
+            # When using private repos:
+            # - Fetching with git works using https://github.com but not with the GitHub API endpoint
+            # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
+            nullIfNot finalAttrs.private ''
+              if [ -z "''$${finalAttrs.varBase}USERNAME" -o -z "''$${finalAttrs.varBase}PASSWORD" ]; then
+                echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
+                exit 1
+              fi
+              cat > netrc <<EOF
+              machine $netrcMachineName
+                      login ''$${finalAttrs.varBase}USERNAME
+                      password ''$${finalAttrs.varBase}PASSWORD
+              EOF
+            ''
+          );
+        netrcImpureEnvVars =
+          args.netrcImpureEnvVars or (lib.optionals finalAttrs.private [
+            "${finalAttrs.varBase}USERNAME"
+            "${finalAttrs.varBase}PASSWORD"
+          ]);
+      };
+
+      fetcherArgs =
+        (
+          if useFetchGit then
+            useFetchGitArgsWDPassing
+            // {
+              inherit tag rev;
+            }
+          else
+            {
+              extension = "tar.gz";
+            }
+        )
+        // privateAttrs
+        // {
           inherit
-            archiveUrl
-            browsableUrl
-            domain
-            gitRepoUrl
-            netrcMachineName
-            owner
-            private
-            providerName
-            repo
-            tag
-            useFetchGit
-            varBase
-            varPrefix
+            name
+            passthru
             ;
 
-          # This rev is revWithTag
-          # The checked attribute will only survive in the fetchzip branch (useFetchGit == false)
-          # but will be shadowed in the fetchgit branch.
-          # Special care need to be taken for the fetchgit constructor.
-          rev = checkRevTag finalAttrs.revCustom finalAttrs.tag (fetchgit.getRevWithTag {
-            inherit (finalAttrs) tag;
-            rev = finalAttrs.revCustom;
-          });
-          revCustom = rev;
-        };
+          derivationArgs = derivationArgs // {
+            inherit
+              archiveUrl
+              browsableUrl
+              domain
+              gitRepoUrl
+              netrcMachineName
+              owner
+              private
+              providerName
+              repo
+              tag
+              useFetchGit
+              varBase
+              varPrefix
+              ;
 
-        url = if finalAttrs.useFetchGit then finalAttrs.gitRepoUrl else finalAttrs.archiveUrl;
+            # This rev is revWithTag
+            # The checked attribute will only survive in the fetchzip branch (useFetchGit == false)
+            # but will be shadowed in the fetchgit branch.
+            # Special care need to be taken for the fetchgit constructor.
+            rev = checkRevTag finalAttrs.revCustom finalAttrs.tag (
+              fetchgit.getRevWithTag {
+                inherit (finalAttrs) tag;
+                rev = finalAttrs.revCustom;
+              }
+            );
+            revCustom = rev;
+          };
 
-        meta = newMeta;
-      };
-  in
-  fetcherArgs // { inherit useFetchGit; };
+          url = if finalAttrs.useFetchGit then finalAttrs.gitRepoUrl else finalAttrs.archiveUrl;
+
+          meta = newMeta;
+        };
+    in
+    fetcherArgs // { inherit useFetchGit; };
 
   transformDrv =
     drv:
     drv.overrideAttrs (
-      finalAttrs: previousAttrs:
-      {
-        passthru =  removeAttrs previousAttrs.passthru [ "gitRepoUrl" ];
+      finalAttrs: previousAttrs: {
+        passthru = removeAttrs previousAttrs.passthru [ "gitRepoUrl" ];
       }
     );
 }
