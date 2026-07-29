From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildNpmPackage: call fetchNpmDeps using finalAttrs
Date: Wed, 29 Jul 2026 17:46:11 +0000
Message-ID: <547157.patch.4920e5204514@nixpkgs.nixlore.dev>
In-Reply-To: <547157@nixpkgs.nixlore.dev>
References: <547157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547157/commits/4920e5204514663022bb04094a061b9a1c2df455
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchNpmDeps args would not be updated when overriding a derivation
created by buildNpmPackage. By passing args to fetchNpmDeps from
finalAttrs, instead of just args, we can support use cases that involve
overriding derivation attributes. This can be used to for example change
the version of a package using an override.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/build-npm-package/default.nix        | 48 +++++++++----------
 1 file changed, 23 insertions(+), 25 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 1e316d1be9c6..e7c915ff385b 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -13,14 +13,6 @@ lib.extendMkDerivation {
   extendDrvArgs =
     finalAttrs:
     {
-      name ? "${args.pname}-${args.version}",
-      src ? null,
-      srcs ? null,
-      sourceRoot ? null,
-      prePatch ? "",
-      patches ? [ ],
-      postPatch ? "",
-      patchFlags ? [ ],
       nativeBuildInputs ? [ ],
       buildInputs ? [ ],
       # The output hash of the dependencies for this project.
@@ -55,22 +47,6 @@ lib.extendMkDerivation {
       # Value for npm `--workspace` flag and directory in which the files to be installed are found.
       npmWorkspace ? null,
       nodejs ? topLevelArgs.nodejs,
-      npmDeps ? fetchNpmDeps {
-        inherit
-          forceGitDeps
-          forceEmptyCache
-          src
-          srcs
-          sourceRoot
-          prePatch
-          patches
-          postPatch
-          patchFlags
-          ;
-        name = "${name}-npm-deps";
-        hash = npmDepsHash;
-        fetcherVersion = npmDepsFetcherVersion;
-      },
       # Custom npmConfigHook
       npmConfigHook ? null,
       # Custom npmBuildHook
@@ -87,7 +63,29 @@ lib.extendMkDerivation {
       };
     in
     {
-      inherit npmDeps npmBuildScript;
+      inherit npmBuildScript;
+
+      npmDeps =
+        args.npmDeps or (fetchNpmDeps {
+          name = "${finalAttrs.name}-npm-deps";
+
+          src = finalAttrs.src or null;
+          srcs = finalAttrs.srcs or null;
+          sourceRoot = finalAttrs.sourceRoot or null;
+          prePatch = finalAttrs.prePatch or "";
+          patches = finalAttrs.patches or [ ];
+          postPatch = finalAttrs.postPatch or "";
+          patchFlags = finalAttrs.patchFlags or [ ];
+
+          inherit
+            forceGitDeps
+            forceEmptyCache
+            ;
+
+          fetcherVersion = npmDepsFetcherVersion;
+
+          hash = npmDepsHash;
+        });
 
       env = (args.env or { }) // {
         NIX_NPM_FETCHER_VERSION = npmDepsFetcherVersion;
