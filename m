From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: remove remaining dev outputs from requisites
Date: Fri, 09 Oct 2026 09:29:05 +0000
Message-ID: <572073.patch.55af393a5580@nixpkgs.nixlore.dev>
In-Reply-To: <572073@nixpkgs.nixlore.dev>
References: <572073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572073/commits/55af393a558028215f759119f009e22203be0712
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous approach consisted on using links to allow reusing the
potentially cached dev outputs. Unfortunately, I failed to consider that
it would mean the `-bin` and `-static` outputs would be dragged along,
so copying ends up being less expensive.
---
 pkgs/development/web/nodejs/nodejs.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index d0d7b0f4e500..2eff6e368935 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -189,14 +189,6 @@ let
 
   sharedLibInputs = [ icu ] ++ builtins.attrValues sharedLibDeps;
 
-  # node-gyp expects headers for the following libs (the list is maintained upstream in tools/install.py)
-  # to be at the path given by `process.config.variables.node_prefix`, which is set to $out.
-  libHeadersForGYP = [
-    libuv
-    openssl
-    zlib
-  ];
-
   bundlesCorepack = !lib.versionAtLeast version "25.0.0";
 
   # Currently stdenv sets CC/LD/AR/etc environment variables to program names
@@ -555,9 +547,7 @@ let
           ]
           ++ lib.optional bundlesCorepack "corepack";
           # See PKG_CONFIG_SYSTEM_INCLUDE_PATH.
-          disallowedRequisites = map (dep: dep.dev) (
-            lib.filter (dep: !(builtins.elem dep libHeadersForGYP) && dep ? dev) sharedLibInputs
-          );
+          disallowedRequisites = map (dep: dep.dev) (lib.filter (dep: dep ? dev) sharedLibInputs);
         };
         corepack = {
           disallowedReferences = [
@@ -626,9 +616,15 @@ let
           ln -s $npm/lib/node_modules/npm/lib/utils/completion.sh \
             $npm/share/bash-completion/completions/npm
 
-          ln -s ${
-            lib.concatStringsSep " " (map (dep: "${lib.getDev dep}/include/*") libHeadersForGYP)
-          } $out/include/node/
+          ${
+            # node-gyp expects these headers in node_prefix (i.e. $out); the list matches
+            # upstream's tools/install.py. Copied rather than linked so $out does
+            # not depend on the -dev outputs (and through them zlib-static, openssl-bin).
+            ''
+              cp -R ${lib.getDev libuv}/include/* $out/include/node/
+              cp -R ${lib.getDev openssl}/include/openssl $out/include/node/
+              cp ${lib.getDev zlib}/include/{zconf,zlib}.h $out/include/node/
+            ''}
 
           # assemble a static v8 library and put it in the 'libv8' output
           mkdir -p $libv8/lib
