From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] config: add npmRegistryOverrides option
Date: Tue, 30 Sep 2025 11:24:17 +0000
Message-ID: <447451.patch.c3a465a6dea8@nixpkgs.nixlore.dev>
In-Reply-To: <447451@nixpkgs.nixlore.dev>
References: <447451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447451/commits/c3a465a6dea8232bd5f1fcc68177ca00f9eb3f66
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds npmRegistryOverrides, to be passed through to `fetchNpmDeps`.
---
 .../node/fetch-npm-deps/default.nix           | 15 +++++------
 pkgs/top-level/config.nix                     | 27 +++++++++++++++++++
 2 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
index 3e89a1a3b29d..1f5ea5a5f17b 100644
--- a/pkgs/build-support/node/fetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-npm-deps/default.nix
@@ -12,6 +12,7 @@
   cacert,
   prefetch-npm-deps,
   fetchNpmDeps,
+  config,
 }:
 
 {
@@ -68,7 +69,7 @@
             hash,
             forceGitDeps ? false,
             forceEmptyCache ? false,
-            npmRegistryOverrides ? { },
+            npmRegistryOverridesString ? "{}",
           }:
           testers.invalidateFetcherByDrvHash fetchNpmDeps {
             inherit
@@ -76,7 +77,7 @@
               hash
               forceGitDeps
               forceEmptyCache
-              npmRegistryOverrides
+              npmRegistryOverridesString
               ;
 
             src = makeTestSrc { inherit name src; };
@@ -188,7 +189,7 @@
             hash = "sha256-Qo24ei1d9Ql4zCLjQJ04zVgS4qhBUpew9NZrhrsBds4=";
           };
 
-          npmRegistryOverrides = builtins.toJSON {
+          npmRegistryOverridesString = builtins.toJSON {
             "broken.link" = "https://registry.npmjs.org";
           };
 
@@ -213,7 +214,7 @@
       nativeBuildInputs ? [ ],
       # A string with a JSON attrset specifying registry mirrors, for example
       #   {"registry.example.org": "my-mirror.local/registry.example.org"}
-      npmRegistryOverrides ? null,
+      npmRegistryOverridesString ? config.npmRegistryOverridesString,
       ...
     }@args:
     let
@@ -230,9 +231,6 @@
 
       forceGitDeps_ = lib.optionalAttrs forceGitDeps { FORCE_GIT_DEPS = true; };
       forceEmptyCache_ = lib.optionalAttrs forceEmptyCache { FORCE_EMPTY_CACHE = true; };
-      npmRegistryOverrides_ = lib.optionalAttrs (!isNull npmRegistryOverrides) {
-        NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverrides;
-      };
     in
     stdenvNoCC.mkDerivation (
       args
@@ -268,6 +266,8 @@
         # `{ "registry.example.com": "example-registry-bearer-token", ... }`
         impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];
 
+        NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverridesString;
+
         SSL_CERT_FILE =
           if
             (
@@ -286,6 +286,5 @@
       // hash_
       // forceGitDeps_
       // forceEmptyCache_
-      // npmRegistryOverrides_
     );
 }
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 09d31a2d117c..ca445f9c0ab7 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -139,6 +139,33 @@ let
           null;
     };
 
+    npmRegistryOverrides = mkOption {
+      type = types.attrsOf types.str;
+      description = ''
+        The default NPM registry overrides for all `fetchNpmDeps` calls, as an attribute set.
+
+        For each attribute, all files fetched from the host corresponding to the name will instead be fetched from the host (and sub-path) specified in the value.
+
+        For example, an override like `"registry.npmjs.org" = "my-mirror.local/registry.npmjs.org"` will replace a URL like `https://registry.npmjs.org/foo.tar.gz` with `https://my-mirror.local/registry.npmjs.org/foo.tar.gz`.
+
+        To set the string directly, see [`npmRegistryOverridesString`)](#opt-npmRegistryOverridesString).
+      '';
+      default = { };
+      example = {
+        "registry.npmjs.org" = "my-mirror.local/registry.npmjs.org";
+      };
+    };
+
+    npmRegistryOverridesString = mkOption {
+      type = types.nullOr types.str;
+      description = ''
+        A string containing a string with a JSON representation of NPM registry overrides for `fetchNpmDeps`.
+
+        This overrides the [`npmRegistryOverrides`](#opt-npmRegistryOverrides) option, see its documentation for more details.
+      '';
+      default = builtins.toJSON config.npmRegistryOverrides;
+    };
+
     doCheckByDefault = mkMassRebuild {
       feature = "run `checkPhase` by default";
     };
