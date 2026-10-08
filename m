From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: remove dev outputs from requisites
Date: Thu, 08 Oct 2026 11:53:18 +0000
Message-ID: <571694.patch.cc9c073bd139@nixpkgs.nixlore.dev>
In-Reply-To: <571694@nixpkgs.nixlore.dev>
References: <571694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571694/commits/cc9c073bd1393ea898d6e35b77ed7f128e8b2d37
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin
---
 pkgs/development/web/nodejs/nodejs.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 5d5f8d45efd6..f83086d2dafa 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -187,6 +187,8 @@ let
     inherit zstd;
   });
 
+  sharedLibInputs = [ icu ] ++ builtins.attrValues sharedLibDeps;
+
   copyLibHeaders = map (name: "${lib.getDev sharedLibDeps.${name}}/include/*") (
     builtins.attrNames sharedLibDeps
   );
@@ -252,6 +254,14 @@ let
         # Note: do not set TERM=dumb environment variable globally, it is used in
         # test-ci-js test suite to skip tests that otherwise run fine.
         NINJA = "TERM=dumb ninja";
+
+        # configure.py queries pkg-config for every --shared-* lib (and needs it
+        # for system-icu and shared abseil), then embeds the resulting -I/-L flags
+        # in config.gypi, i.e. process.config in bin/node, which would keep the
+        # -dev outputs in the runtime closure. The cc wrapper already passes these
+        # paths, so have pkgconf treat them as system paths and omit them.
+        PKG_CONFIG_SYSTEM_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" sharedLibInputs;
+        PKG_CONFIG_SYSTEM_LIBRARY_PATH = lib.makeSearchPathOutput "dev" "lib" sharedLibInputs;
       }
       // lib.optionalAttrs (!canExecute && !canEmulate) {
         # these are used in the --cross-compiling case. see comment at postConfigure.
@@ -263,11 +273,7 @@ let
       # NB: technically, we do not need bash in build inputs since all scripts are
       # wrappers over the corresponding JS scripts. There are some packages though
       # that use bash wrappers, e.g. polaris-web.
-      buildInputs = [
-        bash
-        icu
-      ]
-      ++ builtins.attrValues sharedLibDeps;
+      buildInputs = [ bash ] ++ sharedLibInputs;
 
       nativeBuildInputs = [
         installShellFiles
@@ -325,14 +331,6 @@ let
       ++ lib.concatMap (name: [
         "--shared-${name}"
         "--shared-${name}-libpath=${lib.getLib sharedLibDeps.${name}}/lib"
-        /**
-          Closure notes: we explicitly avoid specifying --shared-*-includes,
-          as that would put the paths into bin/nodejs.
-          Including pkg-config in build inputs would also have the same effect!
-
-          FIXME: the statement above is outdated, we have to include pkg-config
-          in build inputs for system-icu.
-        */
       ]) (builtins.attrNames sharedLibDeps);
 
       configurePlatforms = [ ];
@@ -554,6 +552,8 @@ let
             "npm"
           ]
           ++ lib.optional bundlesCorepack "corepack";
+          # See PKG_CONFIG_SYSTEM_INCLUDE_PATH.
+          disallowedRequisites = map (dep: dep.dev) (lib.filter (dep: dep ? dev) sharedLibInputs);
         };
         corepack = {
           disallowedReferences = [
