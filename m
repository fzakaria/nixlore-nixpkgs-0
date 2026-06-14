From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] fetchFromGitHub: move implementation to pkgs/build-support/fetchgitprovider
Date: Sun, 14 Jun 2026 16:08:34 +0000
Message-ID: <531707.patch.cacc5497d252@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/cacc5497d252e61f0b755dd6e7503c75311d6243
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix    | 227 ------------------
 .../fetchgitprovider/default.nix              | 227 ++++++++++++++++++
 2 files changed, 227 insertions(+), 227 deletions(-)
 delete mode 100644 pkgs/build-support/fetchgithub/default.nix
 create mode 100644 pkgs/build-support/fetchgitprovider/default.nix

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
deleted file mode 100644
index ed08d0ef7615..000000000000
--- a/pkgs/build-support/fetchgithub/default.nix
+++ /dev/null
@@ -1,227 +0,0 @@
-{
-  lib,
-  repoRevToNameMaybe,
-  fetchgit,
-  fetchzip,
-}@args:
-let
-  # Here defines fetchFromGitHub arguments that determines useFetchGit,
-  # The attribute value is their default values.
-  # As fetchFromGitHub prefers fetchzip for hash stability,
-  # `defaultFetchGitArgs` attributes should lead to `useFetchGit = false`.
-  useFetchGitArgsDefault = {
-    deepClone = false;
-    fetchSubmodules = false; # This differs from fetchgit's default
-    fetchLFS = false;
-    forceFetchGit = false;
-    leaveDotGit = null;
-    postCheckout = "";
-    rootDir = "";
-    sparseCheckout = null;
-  };
-  useFetchGitArgsDefaultNullable = {
-    leaveDotGit = false;
-    sparseCheckout = [ ];
-  };
-
-  useFetchGitargsDefaultNonNull = useFetchGitArgsDefault // useFetchGitArgsDefaultNullable;
-
-  # useFetchGitArgsWD to exclude from automatic passing.
-  # Other useFetchGitArgsWD will pass down to fetchgit.
-  excludeUseFetchGitArgNames = [
-    "forceFetchGit"
-  ];
-
-  faUseFetchGit = lib.mapAttrs (_: _: true) useFetchGitArgsDefault;
-
-  adjustFunctionArgs = f: lib.setFunctionArgs f (faUseFetchGit // lib.functionArgs f);
-
-  decorate = f: lib.makeOverridable (adjustFunctionArgs f);
-
-  # fetchzip may not be overridable when using external tools, for example nix-prefetch
-  fetchzip =
-    if args.fetchzip ? override then args.fetchzip.override { withUnzip = false; } else args.fetchzip;
-in
-decorate (
-  {
-    owner,
-    repo,
-    tag ? null,
-    rev ? null,
-    functionName ? "fetchFromGitHub",
-    # TODO(@ShamrockLee): Add back after reconstruction with lib.extendMkDerivation
-    # name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github",
-    private ? false,
-    githubBase ? "github.com",
-    varPrefix ? null,
-    passthru ? { },
-    meta ? { },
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
-
-    position = (
-      if args.meta.description or null != null then
-        builtins.unsafeGetAttrPos "description" args.meta
-      else if tag != null then
-        builtins.unsafeGetAttrPos "tag" args
-      else
-        builtins.unsafeGetAttrPos "rev" args
-    );
-    baseUrl = "https://${githubBase}/${owner}/${repo}";
-    newMeta =
-      meta
-      // {
-        homepage = meta.homepage or baseUrl;
-        identifiers = {
-          purlParts =
-            if githubBase == "github.com" then
-              {
-                type = "github";
-                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
-                spec = "${owner}/${repo}@${(lib.revOrTag rev tag)}";
-              }
-            else
-              {
-                type = "generic";
-                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
-                spec = "${repo}?vcs_url=${gitRepoUrl}@${(lib.revOrTag rev tag)}";
-              };
-        }
-        // meta.identifiers or { };
-      }
-      // lib.optionalAttrs (position != null) {
-        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
-        position = "${position.file}:${toString position.line}";
-      };
-    passthruAttrs = removeAttrs args (
-      [
-        "owner"
-        "repo"
-        "tag"
-        "rev"
-        "functionName"
-        "private"
-        "githubBase"
-        "varPrefix"
-      ]
-      ++ (if useFetchGit then excludeUseFetchGitArgNames else lib.attrNames faUseFetchGit)
-    );
-    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
-    # We prefer fetchzip in cases we don't need submodules as the hash
-    # is more stable in that case.
-    fetcher = if useFetchGit then fetchgit else fetchzip;
-    privateAttrs = lib.optionalAttrs private {
-      netrcPhase =
-        # When using private repos:
-        # - Fetching with git works using https://github.com but not with the GitHub API endpoint
-        # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
-        let
-          machineName = if githubBase == "github.com" && !useFetchGit then "api.github.com" else githubBase;
-        in
-        ''
-          if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
-            echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
-            exit 1
-          fi
-          cat > netrc <<EOF
-          machine ${machineName}
-                  login ''$${varBase}USERNAME
-                  password ''$${varBase}PASSWORD
-          EOF
-        '';
-      netrcImpureEnvVars = [
-        "${varBase}USERNAME"
-        "${varBase}PASSWORD"
-      ];
-    };
-
-    gitRepoUrl = "${baseUrl}.git";
-
-    fetcherArgs =
-      finalAttrs:
-      passthruAttrs
-      // (
-        if useFetchGit then
-          useFetchGitArgsWDPassing
-          // {
-            inherit tag rev;
-            url = gitRepoUrl;
-            inherit passthru;
-            derivationArgs = {
-              inherit
-                githubBase
-                owner
-                repo
-                ;
-            };
-          }
-        else
-          let
-            revWithTag = finalAttrs.rev;
-          in
-          {
-            # Use the API endpoint for private repos, as the archive URI doesn't
-            # support access with GitHub's fine-grained access tokens.
-            #
-            # Use the archive URI for non-private repos, as the API endpoint has
-            # relatively restrictive rate limits for unauthenticated users.
-            url =
-              if private then
-                let
-                  endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
-                in
-                if githubBase == "github.com" then
-                  "https://api.github.com${endpoint}"
-                else
-                  "https://${githubBase}/api/v3${endpoint}"
-              else
-                "${baseUrl}/archive/${revWithTag}.tar.gz";
-            extension = "tar.gz";
-            derivationArgs = {
-              inherit
-                githubBase
-                owner
-                repo
-                tag
-                ;
-              rev = fetchgit.getRevWithTag {
-                inherit (finalAttrs) tag;
-                rev = finalAttrs.revCustom;
-              };
-              revCustom = rev;
-            };
-            passthru = {
-              inherit gitRepoUrl;
-            }
-            // passthru;
-          }
-      )
-      // privateAttrs
-      // {
-        # TODO(@ShamrockLee): Change back to `inherit name;` after reconstruction with lib.extendMkDerivation
-        name =
-          args.name
-            or (repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
-        meta = newMeta;
-      };
-  in
-
-  fetcher fetcherArgs
-)
diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
new file mode 100644
index 000000000000..ed08d0ef7615
--- /dev/null
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -0,0 +1,227 @@
+{
+  lib,
+  repoRevToNameMaybe,
+  fetchgit,
+  fetchzip,
+}@args:
+let
+  # Here defines fetchFromGitHub arguments that determines useFetchGit,
+  # The attribute value is their default values.
+  # As fetchFromGitHub prefers fetchzip for hash stability,
+  # `defaultFetchGitArgs` attributes should lead to `useFetchGit = false`.
+  useFetchGitArgsDefault = {
+    deepClone = false;
+    fetchSubmodules = false; # This differs from fetchgit's default
+    fetchLFS = false;
+    forceFetchGit = false;
+    leaveDotGit = null;
+    postCheckout = "";
+    rootDir = "";
+    sparseCheckout = null;
+  };
+  useFetchGitArgsDefaultNullable = {
+    leaveDotGit = false;
+    sparseCheckout = [ ];
+  };
+
+  useFetchGitargsDefaultNonNull = useFetchGitArgsDefault // useFetchGitArgsDefaultNullable;
+
+  # useFetchGitArgsWD to exclude from automatic passing.
+  # Other useFetchGitArgsWD will pass down to fetchgit.
+  excludeUseFetchGitArgNames = [
+    "forceFetchGit"
+  ];
+
+  faUseFetchGit = lib.mapAttrs (_: _: true) useFetchGitArgsDefault;
+
+  adjustFunctionArgs = f: lib.setFunctionArgs f (faUseFetchGit // lib.functionArgs f);
+
+  decorate = f: lib.makeOverridable (adjustFunctionArgs f);
+
+  # fetchzip may not be overridable when using external tools, for example nix-prefetch
+  fetchzip =
+    if args.fetchzip ? override then args.fetchzip.override { withUnzip = false; } else args.fetchzip;
+in
+decorate (
+  {
+    owner,
+    repo,
+    tag ? null,
+    rev ? null,
+    functionName ? "fetchFromGitHub",
+    # TODO(@ShamrockLee): Add back after reconstruction with lib.extendMkDerivation
+    # name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github",
+    private ? false,
+    githubBase ? "github.com",
+    varPrefix ? null,
+    passthru ? { },
+    meta ? { },
+    ... # For hash agility and additional fetchgit arguments
+  }@args:
+
+  assert (
+    lib.xor (tag == null) (rev == null)
+    || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both)."
+  );
+
+  let
+    useFetchGit =
+      lib.mapAttrs (
+        name: nonNullDefault:
+        if args ? ${name} && (useFetchGitArgsDefaultNullable ? ${name} -> args.${name} != null) then
+          args.${name}
+        else
+          nonNullDefault
+      ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
+
+    useFetchGitArgsWDPassing = lib.overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
+
+    position = (
+      if args.meta.description or null != null then
+        builtins.unsafeGetAttrPos "description" args.meta
+      else if tag != null then
+        builtins.unsafeGetAttrPos "tag" args
+      else
+        builtins.unsafeGetAttrPos "rev" args
+    );
+    baseUrl = "https://${githubBase}/${owner}/${repo}";
+    newMeta =
+      meta
+      // {
+        homepage = meta.homepage or baseUrl;
+        identifiers = {
+          purlParts =
+            if githubBase == "github.com" then
+              {
+                type = "github";
+                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
+                spec = "${owner}/${repo}@${(lib.revOrTag rev tag)}";
+              }
+            else
+              {
+                type = "generic";
+                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
+                spec = "${repo}?vcs_url=${gitRepoUrl}@${(lib.revOrTag rev tag)}";
+              };
+        }
+        // meta.identifiers or { };
+      }
+      // lib.optionalAttrs (position != null) {
+        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
+        position = "${position.file}:${toString position.line}";
+      };
+    passthruAttrs = removeAttrs args (
+      [
+        "owner"
+        "repo"
+        "tag"
+        "rev"
+        "functionName"
+        "private"
+        "githubBase"
+        "varPrefix"
+      ]
+      ++ (if useFetchGit then excludeUseFetchGitArgNames else lib.attrNames faUseFetchGit)
+    );
+    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
+    # We prefer fetchzip in cases we don't need submodules as the hash
+    # is more stable in that case.
+    fetcher = if useFetchGit then fetchgit else fetchzip;
+    privateAttrs = lib.optionalAttrs private {
+      netrcPhase =
+        # When using private repos:
+        # - Fetching with git works using https://github.com but not with the GitHub API endpoint
+        # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
+        let
+          machineName = if githubBase == "github.com" && !useFetchGit then "api.github.com" else githubBase;
+        in
+        ''
+          if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
+            echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
+            exit 1
+          fi
+          cat > netrc <<EOF
+          machine ${machineName}
+                  login ''$${varBase}USERNAME
+                  password ''$${varBase}PASSWORD
+          EOF
+        '';
+      netrcImpureEnvVars = [
+        "${varBase}USERNAME"
+        "${varBase}PASSWORD"
+      ];
+    };
+
+    gitRepoUrl = "${baseUrl}.git";
+
+    fetcherArgs =
+      finalAttrs:
+      passthruAttrs
+      // (
+        if useFetchGit then
+          useFetchGitArgsWDPassing
+          // {
+            inherit tag rev;
+            url = gitRepoUrl;
+            inherit passthru;
+            derivationArgs = {
+              inherit
+                githubBase
+                owner
+                repo
+                ;
+            };
+          }
+        else
+          let
+            revWithTag = finalAttrs.rev;
+          in
+          {
+            # Use the API endpoint for private repos, as the archive URI doesn't
+            # support access with GitHub's fine-grained access tokens.
+            #
+            # Use the archive URI for non-private repos, as the API endpoint has
+            # relatively restrictive rate limits for unauthenticated users.
+            url =
+              if private then
+                let
+                  endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
+                in
+                if githubBase == "github.com" then
+                  "https://api.github.com${endpoint}"
+                else
+                  "https://${githubBase}/api/v3${endpoint}"
+              else
+                "${baseUrl}/archive/${revWithTag}.tar.gz";
+            extension = "tar.gz";
+            derivationArgs = {
+              inherit
+                githubBase
+                owner
+                repo
+                tag
+                ;
+              rev = fetchgit.getRevWithTag {
+                inherit (finalAttrs) tag;
+                rev = finalAttrs.revCustom;
+              };
+              revCustom = rev;
+            };
+            passthru = {
+              inherit gitRepoUrl;
+            }
+            // passthru;
+          }
+      )
+      // privateAttrs
+      // {
+        # TODO(@ShamrockLee): Change back to `inherit name;` after reconstruction with lib.extendMkDerivation
+        name =
+          args.name
+            or (repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
+        meta = newMeta;
+      };
+  in
+
+  fetcher fetcherArgs
+)
