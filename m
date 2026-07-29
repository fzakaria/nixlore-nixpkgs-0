From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchNpmDeps: use extendMkDerivation and makeOverridable
Date: Wed, 29 Jul 2026 17:46:12 +0000
Message-ID: <547157.patch.7acd7b2835e0@nixpkgs.nixlore.dev>
In-Reply-To: <547157@nixpkgs.nixlore.dev>
References: <547157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547157/commits/7acd7b2835e0c9e68f8a86336d78f4cc1f376eac
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makeOverridable allows us to override npmDeps (primarily the hash) more
easily. extendMkDerivation reduces derivation complexity.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/prefetch-npm-deps/default.nix        | 212 +++++++++---------
 1 file changed, 108 insertions(+), 104 deletions(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
index 2875c9291dec..20d635bf7de2 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/prefetch-npm-deps/default.nix
@@ -227,111 +227,115 @@
     };
   };
 
-  fetchNpmDeps =
-    {
-      name ? "npm-deps",
-      hash ? "",
-      forceGitDeps ? false,
-      forceEmptyCache ? false,
-      nativeBuildInputs ? [ ],
-      # A string with a JSON attrset specifying registry mirrors, for example
-      #   {"registry.example.org": "my-mirror.local/registry.example.org"}
-      npmRegistryOverridesString ? config.npmRegistryOverridesString,
-      # Fetcher format version. Bump this to invalidate all existing hashes.
-      # Version 1: original format (tarballs only)
-      # Version 2: includes packuments for workspace support
-      fetcherVersion ? 1,
-      ...
-    }@args:
-    let
-      hash_ =
-        if hash != "" then
-          {
-            outputHash = hash;
-          }
-        else
-          {
-            outputHash = "";
-            outputHashAlgo = "sha256";
-          };
+  fetchNpmDeps = lib.makeOverridable (
+    lib.extendMkDerivation {
+      constructDrv = stdenvNoCC.mkDerivation;
+
+      extendDrvArgs =
+        finalAttrs:
+        {
+          name ? "npm-deps",
+          hash ? "",
+          forceGitDeps ? false,
+          forceEmptyCache ? false,
+          nativeBuildInputs ? [ ],
+          # A string with a JSON attrset specifying registry mirrors, for example
+          #   {"registry.example.org": "my-mirror.local/registry.example.org"}
+          npmRegistryOverridesString ? config.npmRegistryOverridesString,
+          # Fetcher format version. Bump this to invalidate all existing hashes.
+          # Version 1: original format (tarballs only)
+          # Version 2: includes packuments for workspace support
+          fetcherVersion ? 1,
+          ...
+        }:
+        let
+          hash_ =
+            if hash != "" then
+              {
+                outputHash = hash;
+              }
+            else
+              {
+                outputHash = "";
+                outputHashAlgo = "sha256";
+              };
+
+          forceGitDeps_ = lib.optionalAttrs forceGitDeps { FORCE_GIT_DEPS = true; };
+          forceEmptyCache_ = lib.optionalAttrs forceEmptyCache { FORCE_EMPTY_CACHE = true; };
+        in
+        {
+          inherit name;
+
+          nativeBuildInputs = nativeBuildInputs ++ [ prefetch-npm-deps ];
 
-      forceGitDeps_ = lib.optionalAttrs forceGitDeps { FORCE_GIT_DEPS = true; };
-      forceEmptyCache_ = lib.optionalAttrs forceEmptyCache { FORCE_EMPTY_CACHE = true; };
-    in
-    stdenvNoCC.mkDerivation (
-      args
-      // {
-        inherit name;
-
-        nativeBuildInputs = nativeBuildInputs ++ [ prefetch-npm-deps ];
-
-        buildPhase = ''
-          runHook preBuild
-
-          if [[ -f npm-shrinkwrap.json ]]; then
-            local -r srcLockfile="npm-shrinkwrap.json"
-          elif [[ -f package-lock.json ]]; then
-            local -r srcLockfile="package-lock.json"
-          else
-            echo
-            echo "ERROR: No lock file!"
-            echo
-            echo "package-lock.json or npm-shrinkwrap.json is required to make sure"
-            echo "that npmDepsHash doesn't change when packages are updated on npm."
-            echo
-            echo "Hint: You can copy a vendored package-lock.json file via postPatch."
-            echo
-
-            exit 1
-          fi
-
-          outputHash="${hash_.outputHash}" prefetch-npm-deps $srcLockfile $out
-
-          runHook postBuild
-        '';
-
-        dontInstall = true;
-
-        # NIX_NPM_TOKENS environment variable should be a JSON mapping in the shape of:
-        # `{ "registry.example.com": "example-registry-bearer-token", ... }`
-        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];
-
-        env = {
-          NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverridesString;
-
-          # Fetcher version controls which features are enabled in prefetch-npm-deps
-          NPM_FETCHER_VERSION =
-            let
-              # Increment when we introduce a new version.
-              validFetcherVersions = [
-                1 # Initial version
-                2 # enables packument fetching for workspace support
-              ];
-            in
-            assert lib.assertMsg (lib.elem fetcherVersion validFetcherVersions)
-              "fetchNpmDeps: fetcher version must be one of: ${
-                lib.concatMapStringsSep ", " toString validFetcherVersions
-              }.";
-            (toString fetcherVersion);
-
-          SSL_CERT_FILE =
-            if
-              (
-                hash_.outputHash == ""
-                || hash_.outputHash == lib.fakeSha256
-                || hash_.outputHash == lib.fakeSha512
-                || hash_.outputHash == lib.fakeHash
-              )
-            then
-              "${cacert}/etc/ssl/certs/ca-bundle.crt"
+          buildPhase = ''
+            runHook preBuild
+
+            if [[ -f npm-shrinkwrap.json ]]; then
+              local -r srcLockfile="npm-shrinkwrap.json"
+            elif [[ -f package-lock.json ]]; then
+              local -r srcLockfile="package-lock.json"
             else
-              "/no-cert-file.crt";
-        }
-        // forceGitDeps_
-        // forceEmptyCache_;
+              echo
+              echo "ERROR: No lock file!"
+              echo
+              echo "package-lock.json or npm-shrinkwrap.json is required to make sure"
+              echo "that npmDepsHash doesn't change when packages are updated on npm."
+              echo
+              echo "Hint: You can copy a vendored package-lock.json file via postPatch."
+              echo
+
+              exit 1
+            fi
+
+            outputHash="${hash_.outputHash}" prefetch-npm-deps $srcLockfile $out
+
+            runHook postBuild
+          '';
+
+          dontInstall = true;
+
+          # NIX_NPM_TOKENS environment variable should be a JSON mapping in the shape of:
+          # `{ "registry.example.com": "example-registry-bearer-token", ... }`
+          impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];
+
+          env = {
+            NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverridesString;
+
+            # Fetcher version controls which features are enabled in prefetch-npm-deps
+            NPM_FETCHER_VERSION =
+              let
+                # Increment when we introduce a new version.
+                validFetcherVersions = [
+                  1 # Initial version
+                  2 # enables packument fetching for workspace support
+                ];
+              in
+              assert lib.assertMsg (lib.elem fetcherVersion validFetcherVersions)
+                "fetchNpmDeps: fetcher version must be one of: ${
+                  lib.concatMapStringsSep ", " toString validFetcherVersions
+                }.";
+              (toString fetcherVersion);
+
+            SSL_CERT_FILE =
+              if
+                (
+                  hash_.outputHash == ""
+                  || hash_.outputHash == lib.fakeSha256
+                  || hash_.outputHash == lib.fakeSha512
+                  || hash_.outputHash == lib.fakeHash
+                )
+              then
+                "${cacert}/etc/ssl/certs/ca-bundle.crt"
+              else
+                "/no-cert-file.crt";
+          }
+          // forceGitDeps_
+          // forceEmptyCache_;
 
-        outputHashMode = "recursive";
-      }
-      // hash_
-    );
+          outputHashMode = "recursive";
+        }
+        // hash_;
+    }
+  );
 }
