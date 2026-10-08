From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: do not copy headers in the output
Date: Thu, 08 Oct 2026 15:07:17 +0000
Message-ID: <571764.patch.440348bef2bb@nixpkgs.nixlore.dev>
In-Reply-To: <571764@nixpkgs.nixlore.dev>
References: <571764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571764/commits/440348bef2bb264dcb02ce57f58e5e1e056e14b4
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 04bdf05fa421..d0d7b0f4e500 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -189,9 +189,13 @@ let
 
   sharedLibInputs = [ icu ] ++ builtins.attrValues sharedLibDeps;
 
-  copyLibHeaders = map (name: "${lib.getDev sharedLibDeps.${name}}/include/*") (
-    builtins.attrNames sharedLibDeps
-  );
+  # node-gyp expects headers for the following libs (the list is maintained upstream in tools/install.py)
+  # to be at the path given by `process.config.variables.node_prefix`, which is set to $out.
+  libHeadersForGYP = [
+    libuv
+    openssl
+    zlib
+  ];
 
   bundlesCorepack = !lib.versionAtLeast version "25.0.0";
 
@@ -551,7 +555,9 @@ let
           ]
           ++ lib.optional bundlesCorepack "corepack";
           # See PKG_CONFIG_SYSTEM_INCLUDE_PATH.
-          disallowedRequisites = map (dep: dep.dev) (lib.filter (dep: dep ? dev) sharedLibInputs);
+          disallowedRequisites = map (dep: dep.dev) (
+            lib.filter (dep: !(builtins.elem dep libHeadersForGYP) && dep ? dev) sharedLibInputs
+          );
         };
         corepack = {
           disallowedReferences = [
@@ -620,9 +626,9 @@ let
           ln -s $npm/lib/node_modules/npm/lib/utils/completion.sh \
             $npm/share/bash-completion/completions/npm
 
-          # install the missing headers for node-gyp
-          # TODO: use propagatedBuildInputs instead of copying headers.
-          cp -r ${lib.concatStringsSep " " copyLibHeaders} $out/include/node
+          ln -s ${
+            lib.concatStringsSep " " (map (dep: "${lib.getDev dep}/include/*") libHeadersForGYP)
+          } $out/include/node/
 
           # assemble a static v8 library and put it in the 'libv8' output
           mkdir -p $libv8/lib
