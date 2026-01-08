From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNpmPackage: derive default inputs for `npmDeps` from `finalAttrs`
Date: Thu, 08 Jan 2026 12:57:03 +0000
Message-ID: <478060.patch.55e96a0ecce1@nixpkgs.nixlore.dev>
In-Reply-To: <478060@nixpkgs.nixlore.dev>
References: <478060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478060/commits/55e96a0ecce16af4a3f82a83f5be0233d4d34a22
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/default.nix        | 32 +++++++------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 747043e3d12a..03e86dedcc11 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -13,14 +13,7 @@ lib.extendMkDerivation {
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
+      name ? "${finalAttrs.pname}-${finalAttrs.version}",
       nativeBuildInputs ? [ ],
       buildInputs ? [ ],
       # The output hash of the dependencies for this project.
@@ -53,19 +46,18 @@ lib.extendMkDerivation {
       npmWorkspace ? null,
       nodejs ? topLevelArgs.nodejs,
       npmDeps ? fetchNpmDeps {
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
         name = "${name}-npm-deps";
-        hash = npmDepsHash;
+        hash = finalAttrs.npmDepsHash;
+
+        forceEmptyCache = finalAttrs.forceEmptyCache or false;
+        forceGitDeps = finalAttrs.forceGitDeps or false;
+        patchFlags = finalAttrs.patchFlags or [ ];
+        patches = finalAttrs.patches or [ ];
+        postPatch = finalAttrs.postPatch or "";
+        prePatch = finalAttrs.prePatch or "";
+        sourceRoot = finalAttrs.sourceRoot or null;
+        src = finalAttrs.src or null;
+        srcs = finalAttrs.srcs or null;
       },
       # Custom npmConfigHook
       npmConfigHook ? null,
