From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] mkPackage: rename 'setup' to 'stdenvArgs'
Date: Sat, 11 Apr 2026 15:42:05 +0000
Message-ID: <509008.patch.6958ba7e5006@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/6958ba7e5006976ef2db9141d4b76276795b2a94
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'setup' attribute holds the arguments forwarded to
stdenv.makeDerivationArgument (equivalent to mkDerivation's argument
set). Calling it 'setup' was ambiguous with stdenv's setup.sh and the
shell-level 'setup' concept. 'stdenvArgs' describes exactly what it
contains: the args passed to stdenv's derivation-argument builder.

Mechanical rename across make-package.nix, the fileset and npm layers,
the hello and netlify-cli examples, and the docker examples test that
pokes at internals. Drv paths are unchanged.
---
 pkgs/build-support/docker/examples.nix        | 32 ++++++++++---------
 .../node/build-npm-package/layer.nix          | 10 +++---
 pkgs/build-support/package/layers/fileset.nix | 23 ++++++-------
 pkgs/build-support/package/make-package.nix   | 10 +++---
 pkgs/by-name/he/hello/package.nix             |  4 +--
 pkgs/by-name/ne/netlify-cli/package.nix       |  2 +-
 6 files changed, 42 insertions(+), 39 deletions(-)

diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 4a760bf7d28a..be348e75acdc 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -60,7 +60,7 @@ let
     drvPkg
     // {
       inherit (drvPkg.internals) drvAttrs;
-      outputs = drvPkg.internals.setup.outputs or [ "out" ];
+      outputs = drvPkg.internals.stdenvArgs.outputs or [ "out" ];
     };
 
   nginxArguments =
@@ -710,21 +710,23 @@ rec {
     fakeRootCommands = ''
       mkdir -p ./home/alice
       chown 1000 ./home/alice
-      ln -s ${getGuts (
-        pkgs.hello.overrideAttrs (
-          finalAttrs: prevAttrs: {
-            # A unique `hello` to make sure that it isn't included via another mechanism by accident.
-            configureFlags = prevAttrs.configureFlags or [ ] ++ [
-              " --program-prefix=layeredImageWithFakeRootCommands-"
-            ];
-            doCheck = false;
-            versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
-            meta = prevAttrs.meta // {
-              mainProgram = "layeredImageWithFakeRootCommands-hello";
-            };
-          }
+      ln -s ${
+        getGuts (
+          pkgs.hello.overrideAttrs (
+            finalAttrs: prevAttrs: {
+              # A unique `hello` to make sure that it isn't included via another mechanism by accident.
+              configureFlags = prevAttrs.configureFlags or [ ] ++ [
+                " --program-prefix=layeredImageWithFakeRootCommands-"
+              ];
+              doCheck = false;
+              versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+              meta = prevAttrs.meta // {
+                mainProgram = "layeredImageWithFakeRootCommands-hello";
+              };
+            }
+          )
         )
-      )} ./hello
+      } ./hello
     '';
   };
 
diff --git a/pkgs/build-support/node/build-npm-package/layer.nix b/pkgs/build-support/node/build-npm-package/layer.nix
index ca1c96a9db01..83a676be48e1 100644
--- a/pkgs/build-support/node/build-npm-package/layer.nix
+++ b/pkgs/build-support/node/build-npm-package/layer.nix
@@ -48,15 +48,15 @@ in
       postPatch = "";
       prePatch = "";
     }
-    // builtins.intersectAttrs fetchInherited this.setup
+    // builtins.intersectAttrs fetchInherited this.stdenvArgs
     // old.npmFetch;
-  setup = old.setup or { } // {
+  stdenvArgs = old.stdenvArgs or { } // {
     inherit (deps) nodejs;
     npmDeps = fetchNpmDeps this.npmFetch;
-    npmPruneFlags = old.setup.npmPruneFlags or this.setup.npmInstallFlags or [ ];
+    npmPruneFlags = old.stdenvArgs.npmPruneFlags or this.stdenvArgs.npmInstallFlags or [ ];
     npmBuildScript = "build";
     nativeBuildInputs =
-      old.setup.nativeBuildInputs
+      old.stdenvArgs.nativeBuildInputs
       ++ [
         deps.nodejs
         deps.npmConfigHook
@@ -65,7 +65,7 @@ in
         deps.nodejs.python
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
-    buildInputs = old.setup.buildInputs or [ ] ++ [ deps.nodejs ];
+    buildInputs = old.stdenvArgs.buildInputs or [ ] ++ [ deps.nodejs ];
     strictDeps = true;
     # Stripping takes way too long with the amount of files required by a typical Node.js project.
     dontStrip = old.dontStrip or true;
diff --git a/pkgs/build-support/package/layers/fileset.nix b/pkgs/build-support/package/layers/fileset.nix
index 59e1dfe9760d..fec35f089be9 100644
--- a/pkgs/build-support/package/layers/fileset.nix
+++ b/pkgs/build-support/package/layers/fileset.nix
@@ -15,7 +15,7 @@
     (this: old: {
       name = "my-package";
       version = "0.1";
-      setup = old.setup or { } // {
+      stdenvArgs = old.stdenvArgs or { } // {
         # no need to set src — the fileset layer fills it in
       };
     })
@@ -23,7 +23,7 @@
   ```
 
   Unlike `layers.derivation`, this layer does not require you to clear out any
-  derivation attributes first: it simply populates `this.setup.src` from the
+  derivation attributes first: it simply populates `this.stdenvArgs.src` from the
   fileset. It also validates at evaluation time that every path referenced by
   the fileset actually exists under `root`, surfacing typos early.
 */
@@ -35,14 +35,15 @@
   name ? null,
 }:
 
-this: old:
-{
-  setup = old.setup or { } // {
-    src = lib.fileset.toSource {
-      inherit root fileset;
+this: old: {
+  stdenvArgs =
+    old.stdenvArgs or { }
+    // {
+      src = lib.fileset.toSource {
+        inherit root fileset;
+      };
+    }
+    // lib.optionalAttrs (name != null) {
+      name = name;
     };
-  }
-  // lib.optionalAttrs (name != null) {
-    name = name;
-  };
 }
diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 70bb4f31767e..a6951303f0d7 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -92,14 +92,14 @@ let
           f:
           this.extend (
             this: old: {
-              setup =
-                old.setup
+              stdenvArgs =
+                old.stdenvArgs
                 // (lib.toExtension f) (
-                  this.setup or { }
+                  this.stdenvArgs or { }
                   // {
                     finalPackage = this.public;
                   }
-                ) old.setup or { };
+                ) old.stdenvArgs or { };
             }
           );
       };
@@ -134,7 +134,7 @@ let
               inherit (this) name;
             }
         )
-        // this.setup
+        // this.stdenvArgs
       );
       drvOutAttrs = builtins.derivationStrict this.drvAttrs;
       public =
diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 56f7ba183393..984220fed6a2 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -16,7 +16,7 @@ mkPackage (
       name = "hello";
       version = "2.12.3";
 
-      setup = old.setup or { } // {
+      stdenvArgs = old.stdenvArgs or { } // {
         src = fetchurl {
           url = "mirror://gnu/hello/hello-${this.version}.tar.gz";
           hash = "sha256-DV9gFUOC/uELEUocNOeF2LH0kgc64tOm97FHaHs2aqA=";
@@ -53,7 +53,7 @@ mkPackage (
         /**
           Fetched sources of GNU hello
         */
-        inherit (this.setup) src;
+        inherit (this.stdenvArgs) src;
       };
 
       meta = {
diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index 81e61d1189bd..4bc0db0d8c95 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -20,7 +20,7 @@ mkPackage (
 
       npmFetch.hash = "sha256-yKDLaNIofYLsoWvxaZUfY+LyVd/s4NGD+LEmd9Y7CAA=";
 
-      setup = {
+      stdenvArgs = {
         buildInputs = [ vips ];
         nativeBuildInputs = [ pkg-config ];
         src = fetchFromGitHub {
