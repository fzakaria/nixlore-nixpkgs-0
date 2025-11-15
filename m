From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] fetchFromGitProvider: init with a <pkg.overrideAttrs> that switches fetchers
Date: Sat, 15 Nov 2025 20:12:32 +0000
Message-ID: <462034.patch.008c95833870@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034/commits/008c9583387065c2e05c2a8ec7890b809484eb67
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix    | 229 +-------
 .../fetchgitprovider/default.nix              | 514 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 521 insertions(+), 224 deletions(-)
 create mode 100644 pkgs/build-support/fetchgitprovider/default.nix

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 27a19b53b18d..d53d85003f05 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -1,227 +1,8 @@
 {
   lib,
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
+  fetchFromGitProvider,
+}:
 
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
-                spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(lib.revOrTag rev tag)}";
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
+# As fetchFromGitHub is the most widely-used fetcher derived from fetchFromGitProvider,
+# fetchFromGitProvider comes with GitHub defaults for performance reasons.
+lib.makeOverridable fetchFromGitProvider
diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
new file mode 100644
index 000000000000..c1b3a7cc40d9
--- /dev/null
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -0,0 +1,514 @@
+{
+  lib,
+  repoRevToNameMaybe,
+  stdenvNoCC,
+  fetchgit,
+  fetchzip,
+  # Whether the fetchzip backend should come with unzip
+  withUnzip ? false,
+  # Extra expectDrvArgs for possible derivationArgs
+  # to saves attrset allocation for known derivationArgs from downstream builders.
+  # This doesn't affect fetchFromGitProvider.expectDrvArgs
+  extraExpectDrvArgs ? {
+    githubBase = true;
+  },
+}:
+let
+  fetchzipWithUnzip =
+    # fetchzip may not be overridable when using external tools, for example nix-prefetch
+    if fetchzip ? override then
+      fetchzip.override {
+        inherit withUnzip;
+      }
+    else
+      fetchzip;
+in
+let
+  fetchzip = fetchzipWithUnzip;
+
+  excludeDrvArgNamesShared = [
+    "archiveUrl"
+    "domain"
+    "functionName"
+    "githubBase"
+    "gitRepoUrl"
+    "owner"
+    "pos"
+    "private"
+    "providerName"
+    "repo"
+    "rev"
+    "tag"
+    "useFetchGit"
+    "varPrefix"
+  ];
+
+  # Here defines fetchFromGitProvider arguments that determines useFetchGit,
+  # The attribute value is their default values.
+  # As fetchFromGitProvider prefers fetchzip for hash stability,
+  # `defaultFetchGitArgs` attributes should lead to `useFetchGit = false`.
+  useFetchGitArgsDefault = {
+    deepClone = false;
+    fetchLFS = false;
+    fetchSubmodules = false; # This differs from fetchgit's default
+    fetchTags = false;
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
+  useFetchGitArgsDefaultNonNull = useFetchGitArgsDefault // useFetchGitArgsDefaultNullable;
+  useFetchGitArgsDefaultPassing = removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames;
+
+  excludeUseFetchGitArgNames = [
+    "forceFetchGit"
+  ];
+
+  # Add rev xor tag assertion
+  checkRevTag =
+    rev: tag:
+    lib.throwIfNot (lib.xor (rev == null) (tag == null)) ''
+      fetchFromGitProvider requires one of either `rev` or `tag` to be provided (not both).
+        For `rev` overriding, override `revCustom` in `<pkg>.overrideAttrs`.
+    '';
+
+  # extendDrvArgsShared forms arguments to pass down to either of the backend fetchers.
+  # Its set pattern shows other argumenst (aside from useFetchGitArgs) accept by fetchFromGitProvider.
+  extendDrvArgsShared =
+    finalAttrs:
+    let
+      revWithTag = finalAttrs.rev;
+    in
+    {
+      name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) (
+        lib.toLower providerName
+      ),
+      derivationArgs ? { },
+      passthru ? { },
+      meta ? { },
+      pos ? null,
+      functionName ? "fetchFrom${providerName}",
+      providerName ? "GitHub",
+      # fetchFromGitHub backward compatibility
+      domain ?
+        if providerName == "GitHub" then
+          args.githubBase or "github.com"
+        else
+          throw "fetchFromGitProvider: domain argument missing",
+      owner,
+      repo,
+      rev ? null,
+      tag ? null,
+      archiveUrl ? (
+        if finalAttrs.private then
+          let
+            endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
+          in
+          if finalAttrs.domain == "github.com" then
+            "https://api.github.com${endpoint}"
+          else
+            "https://${finalAttrs.domain}/api/v3${endpoint}"
+        else
+          "https://${finalAttrs.domain}/${finalAttrs.owner}/${finalAttrs.repo}/archive/${revWithTag}.tar.gz"
+      ),
+      extension ? "tar.gz",
+      gitRepoUrl ? "https://${finalAttrs.domain}/${finalAttrs.owner}/${finalAttrs.repo}.git",
+      private ? false,
+      varPrefix ? null,
+      ...
+    }@args:
+    let
+      varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
+    in
+    lib.overrideExisting useFetchGitArgsDefaultPassing args
+    // {
+      inherit
+        name
+        rev
+        tag
+        ;
+      derivationArgs = derivationArgs // {
+        inherit
+          domain
+          extension
+          owner
+          private
+          repo
+          varPrefix
+          ;
+
+        # fetchFromGitHub backward compatibility
+        githubBase = if providerName == "GitHub" then finalAttrs.domain else null;
+
+        inherit tag;
+        # Pass rev as revWithTag.
+        # Attach inital value rev/tag check to it.
+        rev = checkRevTag finalAttrs.revCustom finalAttrs.tag fetchgit.getRevWithTag {
+          inherit (finalAttrs) tag;
+          rev = finalAttrs.revCustom;
+        };
+        revCustom = rev;
+
+        pos =
+          if pos != null then
+            pos
+          else if args.meta.description or null != null then
+            builtins.unsafeGetAttrPos "description" args.meta
+          else if tag != null then
+            builtins.unsafeGetAttrPos "tag" args
+          else
+            builtins.unsafeGetAttrPos "rev" args;
+      };
+
+      url = if finalAttrs.useFetchGit then gitRepoUrl else archiveUrl;
+
+      netrcPhase =
+        if !finalAttrs.private then
+          null
+        else
+          let
+            netrcMachineName =
+              # When using private repos:
+              # - Fetching with git works using https://github.com but not with the GitHub API endpoint
+              # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
+              if finalAttrs.domain == "github.com" && !finalAttrs.useFetchGit then
+                "api.github.com"
+              else
+                finalAttrs.domain;
+          in
+          ''
+            if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
+              echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
+              exit 1
+            fi
+            cat > netrc <<EOF
+            machine ${netrcMachineName}
+                    login ''$${varBase}USERNAME
+                    password ''$${varBase}PASSWORD
+            EOF
+          '';
+      netrcImpureEnvVars = lib.optionals finalAttrs.private [
+        "${varBase}USERNAME"
+        "${varBase}PASSWORD"
+      ];
+
+      passthru = {
+        inherit gitRepoUrl;
+      }
+      // passthru;
+
+      meta = meta // {
+        homepage = meta.homepage or "https://${finalAttrs.domain}/${finalAttrs.owner}/${finalAttrs.repo}";
+        identifiers = meta.identifiers or { } // {
+          purlParts =
+            meta.identifiers.purlParts or (
+              if finalAttrs.domain == "github.com" then
+                {
+                  type = "github";
+                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/github-definition.md
+                  spec = "${finalAttrs.owner}/${finalAttrs.repo}@${(lib.revOrTag finalAttrs.revCustom finalAttrs.tag)}";
+                }
+              else
+                {
+                  type = "generic";
+                  # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/generic-definition.md
+                  spec = "${finalAttrs.repo}?vcs_url=${gitRepoUrl}@${(lib.revOrTag finalAttrs.revCustom finalAttrs.tag)}";
+                }
+            );
+        };
+      };
+    };
+
+  accumulateConstructorMetadata =
+    constructDrv:
+    let
+      f =
+        cM1:
+        {
+          excludeDrvArgNames,
+          extendDrvArgs,
+          transformDrv,
+          ...
+        }@cfg:
+        if cM1 ? constructDrv then
+          cfg
+          // f cM1.constructDrv {
+            excludeDrvArgNames = excludeDrvArgNames ++ cM1.excludeDrvArgNames;
+            extendDrvArgs =
+              finalAttrs: args:
+              let
+                args' = extendDrvArgs finalAttrs args;
+              in
+              # Also let extendDrvArgs complete the original work of excludeDrvArgNames,
+              # making the performance close to direct-composition.
+              removeAttrs args' cM1.excludeDrvArgNames // cM1.extendDrvArgs finalAttrs args';
+            transformDrv = drv: transformDrv (cM1.transformDrv drv);
+          }
+        else
+          cfg;
+    in
+    f constructDrv.constructDrv (
+      constructDrv
+      // {
+        extendDrvArgs =
+          finalAttrs: args:
+          removeAttrs args constructDrv.excludeDrvArgNames // constructDrv.extendDrvArgs finalAttrs args;
+      }
+    );
+
+  expectDrvArgsNew = lib.zipAttrsWith (_: lib.any lib.id) [
+    {
+      useFetchGit = true;
+    }
+    (
+      let
+        derivationArgsNewChoices =
+          lib.mapAttrs
+            (
+              n: useFetchGit:
+              (extendDrvArgsShared (pseudoFinalAttrs // { inherit useFetchGit; }) (
+                removeAttrs faExtendDrvArgsShared [ "derivationArgs" ]
+              )).derivationArgs
+            )
+            {
+              fetchgit = true;
+              fetchzip = false;
+            };
+      in
+      lib.mapAttrs (
+        n: v: derivationArgsNewChoices.fetchgit ? ${n} && derivationArgsNewChoices.fetchzip ? ${n}
+      ) (derivationArgsNewChoices.fetchgit // derivationArgsNewChoices.fetchzip)
+    )
+    faUseFetchGit
+  ];
+
+  expectDrvArgsSimple = lib.zipAttrsWith (_: lib.any lib.id) [
+    expectDrvArgsNew
+    (lib.zipAttrsWith (_: lib.all lib.id) [
+      fetchgit.expectDrvArgs
+      fetchzip.expectDrvArgs
+    ])
+  ];
+
+  expectDrvArgsDynamic = lib.zipAttrsWith (_: lib.any lib.id) [
+    expectDrvArgsNew
+    fetchgit.expectDrvArgs
+    fetchzip.expectDrvArgs
+  ];
+
+  expectDrvArgs = expectDrvArgsSimple;
+
+  expectDrvArgsExtended = lib.zipAttrsWith (_: lib.any lib.id) [
+    extraExpectDrvArgs
+    expectDrvArgs
+  ];
+
+  faUseFetchGit = lib.mapAttrs (_: _: true) useFetchGitArgsDefault;
+
+  faFetchGitSpecific = removeAttrs (lib.functionArgs fetchgit) (
+    lib.attrNames (
+      # faUseFetchGit //
+      lib.functionArgs fetchzip
+    )
+    ++ [
+      "sha256"
+      "outputHash"
+      "outputHashAlgo"
+    ]
+  );
+  faFetchZipSpecific = removeAttrs (lib.functionArgs fetchzip) (
+    lib.attrNames (
+      # faUseFetchGit //
+      lib.functionArgs fetchgit
+    )
+    ++ [
+      "sha256"
+      "outputHash"
+      "outputHashAlgo"
+    ]
+  );
+
+  faExtendDrvArgsShared = lib.functionArgs (extendDrvArgsShared { });
+
+  mirrorArgs = f: lib.setFunctionArgs f (faExtendDrvArgsShared // faUseFetchGit);
+
+  reapplyExtendMkDerivation =
+    let
+      faExtendMkDerivation = lib.functionArgs lib.extendMkDerivation;
+    in
+    cfg: lib.extendMkDerivation (lib.intersectAttrs faExtendMkDerivation cfg);
+
+  # We prefer fetchzip in cases we don't need submodules as the hash
+  # is more stable in that case.
+  choices = {
+    fetchgit = accumulateConstructorMetadata fetchgitChoiceRawChecked;
+    fetchzip = accumulateConstructorMetadata fetchzipChoiceRaw;
+  };
+
+  fetchgitChoiceRaw = lib.extendMkDerivation {
+    constructDrv = fetchgit;
+    excludeDrvArgNames =
+      excludeUseFetchGitArgNames ++ lib.attrNames faFetchZipSpecific ++ excludeDrvArgNamesShared;
+    extendDrvArgs =
+      finalAttrs: args:
+      removeAttrs (extendDrvArgsShared finalAttrs args) (lib.attrNames faFetchZipSpecific);
+  };
+
+  fetchzipChoiceRaw = lib.extendMkDerivation {
+    constructDrv = fetchzip;
+    excludeDrvArgNames =
+      lib.attrNames (useFetchGitArgsDefault // faFetchGitSpecific) ++ excludeDrvArgNamesShared;
+    extendDrvArgs =
+      finalAttrs: args:
+      removeAttrs (extendDrvArgsShared finalAttrs args) (lib.attrNames faFetchGitSpecific);
+  };
+
+  fetchgitChoiceRawChecked = reapplyExtendMkDerivation (
+    fetchgitChoiceRaw
+    // {
+      constructDrv = reapplyExtendMkDerivation (
+        fetchgit
+        // {
+          constructDrv = lib.extendMkDerivation {
+            inherit (fetchgit) constructDrv;
+            extendDrvArgs = finalAttrs: args: {
+              rev = checkRevTag finalAttrs.revCustom finalAttrs.tag args.rev;
+            };
+          };
+        }
+      );
+    }
+  );
+
+  excludeDrvArgNamesUnion = lib.uniqueStrings (
+    choices.fetchgit.excludeDrvArgNames ++ choices.fetchzip.excludeDrvArgNames
+  );
+
+  fetchFromGitProviderDynamic = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+
+    excludeDrvArgNames = excludeDrvArgNamesUnion;
+
+    extendDrvArgs =
+      finalAttrs:
+      mirrorArgs (
+        args:
+        let
+          expectDrvArgsDownstream =
+            if lib.all (n: expectDrvArgsExtended ? ${n}) (lib.attrNames args.derivationArgs or { }) then
+              expectDrvArgsExtended
+            else
+              lib.mapAttrs (n: v: false) args.derivationArgs or { } // expectDrvArgs;
+          # accumulateConstructorMetadata make `extendDrvArgs` also produce
+          # the `removeAttrs args excludeDrvArgNames` result,
+          # so we don't need to do it again.
+          fetchgitDerivationArgs = choices.fetchgit.extendDrvArgs (
+            finalAttrs // { useFetchGit = true; }
+          ) args;
+          fetchzipDerivationArgs = choices.fetchzip.extendDrvArgs (
+            finalAttrs // { useFetchGit = false; }
+          ) args;
+          newDerivationArgsChosen =
+            if finalAttrs.useFetchGit then fetchgitDerivationArgs else fetchzipDerivationArgs;
+          useFetchGitArgsWD = lib.overrideExisting useFetchGitArgsDefault args;
+          useFetchGitArgsResolved =
+            useFetchGitArgsWD // fetchgit.resolveNullableFetchGitArgs finalAttrs useFetchGitArgsWD;
+          useFetchGit =
+            (lib.mapAttrs (n: _: finalAttrs.${n}) useFetchGitArgsDefaultNonNull)
+            != useFetchGitArgsDefaultNonNull;
+        in
+        # The final useFetchGitArgs extracted from fetchgitDerivationArgs
+        # causes FODs that uses the `fetchzip` backend
+        # to allocate both fetchgitDerivationArgs and fetchzipDerivationArgs
+        # due to the attribute names being always stict.
+        # This is why statically determining newDerivationArgsMixed does not optimise the evaluation.
+        #
+        # If we land the Nix features proposed in PR NixOS/nix#4090,
+        # that unstrict `a` in `(a // b).<b_key>`,
+        # we could adjust `fetchgit` to group the attributes needed by `useFetchGitArgs` after the rest of attributes.
+        # Together with the static determination of newDerivationArgsMixed,
+        # we could make the performance overhead of aggressive dynamic switching negligible
+        # and enable it by default.
+        lib.mapAttrs (
+          n: _:
+          if n == "useFetchGit" then
+            useFetchGit
+          else if useFetchGitArgsDefault ? ${n} then
+            # The final useFetchGitArgs produced by fetchgit.
+            useFetchGitArgsResolved.${n}
+          else
+            newDerivationArgsChosen.${n} or args.derivationArgs.${n} or (if n == "env" then { } else null)
+        ) expectDrvArgsDownstream
+      );
+
+    expectDrvArgs = expectDrvArgsDynamic;
+  };
+  pseudoFinalAttrs =
+    lib.mapAttrs (n: v: throw "fetchFromGitProviderSimple: useFetchGitArgs references finalAttrs.${n}")
+      (
+        expectDrvArgs
+        // {
+          finalAttrs = true;
+          overrideAttrs = true;
+        }
+      );
+  fetchFromGitProviderSimple =
+    fpArgs:
+    let
+      args = if lib.isFunction fpArgs then fpArgs pseudoFinalAttrs else fpArgs;
+      useFetchGit =
+        (lib.mapAttrs (n: v: args.${n} or v) useFetchGitArgsDefaultNonNull)
+        != useFetchGitArgsDefaultNonNull;
+      useFetchGitArgsWD = lib.overrideExisting useFetchGitArgsDefault args;
+      useFetchGitArgsResolved =
+        useFetchGitArgsWD
+        // fetchgit.resolveNullableFetchGitArgs (args // useFetchGitArgsWD) useFetchGitArgsWD;
+      drvArgsKept = useFetchGitArgsResolved // {
+        inherit useFetchGit;
+      };
+      choice = if useFetchGit then fetchgitChoiceRawChecked else fetchzipChoiceRaw;
+    in
+    if lib.isFunction fpArgs then
+      choice (
+        finalAttrs:
+        let
+          args = fpArgs finalAttrs;
+        in
+        args // { derivationArgs = args.derivationArgs or { } // drvArgsKept; }
+      )
+    else
+      let
+        args = fpArgs;
+      in
+      choice (args // { derivationArgs = args.derivationArgs or { } // drvArgsKept; });
+in
+fetchFromGitProviderDynamic
+// {
+  __functor =
+    _: fpArgs:
+    let
+      resultSimple = fetchFromGitProviderSimple fpArgs;
+      resultDynamic = fetchFromGitProviderDynamic fpArgs;
+    in
+    resultSimple
+    // {
+      inherit (resultDynamic)
+        drvAttrs
+        overrideAttrs
+        overrideDerivation
+        ;
+      realDrvAttrs = resultSimple.drvAttrs;
+    };
+  __functionArgs = lib.functionArgs fetchFromGitProviderDynamic;
+  inherit
+    expectDrvArgs
+    fetchFromGitProviderDynamic
+    fetchFromGitProviderSimple
+    ;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08435f876070..69de3f2a6b60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -634,6 +634,8 @@ with pkgs;
 
   fetchCrate = callPackage ../build-support/rust/fetchcrate.nix { };
 
+  fetchFromGitProvider = callPackage ../build-support/fetchgitprovider { };
+
   fetchFromGitea = callPackage ../build-support/fetchgitea { };
 
   fetchFromForgejo = fetchFromGitea;
