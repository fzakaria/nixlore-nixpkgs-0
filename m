From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] treewide: More complicated hasNoMaintainersButDependents = true additions
Date: Fri, 12 Jun 2026 23:05:38 +0000
Message-ID: <531180.patch.cf79fad822cd@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/cf79fad822cd752117e0f22b81f6f766fbae83b8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jupyter/default.nix  |  7 ++++++-
 .../plugins/non-generated/vim-clap/default.nix |  6 +++++-
 .../ap/apple-sdk/common/propagate-inputs.nix   |  1 +
 pkgs/by-name/go/gopeed/package.nix             |  4 +++-
 pkgs/by-name/mo/monaspace/package.nix          |  4 +++-
 pkgs/by-name/op/optifine/default.nix           |  4 +++-
 pkgs/by-name/op/optifine/generic.nix           |  4 ++++
 .../compilers/elm/packages/ghc9_8/default.nix  | 18 ++++++++++++------
 .../haskell-modules/generic-builder.nix        |  4 +++-
 pkgs/servers/dict/dictd-db.nix                 | 11 ++++++++++-
 pkgs/top-level/all-packages.nix                |  8 +++++++-
 11 files changed, 57 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
index a11b606907e9..9d4b39beb081 100644
--- a/pkgs/applications/editors/jupyter/default.nix
+++ b/pkgs/applications/editors/jupyter/default.nix
@@ -7,7 +7,12 @@
 }:
 
 let
-  jupyterPath = (jupyter-kernel.create { inherit definitions; });
+  jupyterPath = (
+    jupyter-kernel.create {
+      inherit definitions;
+      meta.hasNoMaintainersButDependents = true;
+    }
+  );
   jupyter-notebook =
     (python3.buildEnv.override {
       extraLibs = [ python3.pkgs.notebook ];
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
index f0fa376413c5..06b4c0bdc723 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
@@ -33,7 +33,7 @@ let
 
   maple = rustPlatform.buildRustPackage {
     pname = "maple";
-    inherit version src meta;
+    inherit version src;
 
     strictDeps = false;
 
@@ -58,6 +58,10 @@ let
       rust-jemalloc-sys
       zlib
     ];
+
+    meta = meta // {
+      hasNoMaintainersButDependents = true;
+    };
   };
 in
 
diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
index f6e9cf4e2ef2..29711335a635 100644
--- a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
@@ -40,6 +40,7 @@ let
         description
         license
         maintainers
+        hasNoMaintainersButDependents
         platforms
         ;
     };
diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index 1b3a4ddae1d5..5e8e94034d5e 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -42,7 +42,9 @@ let
       runHook postBuild
     '';
 
-    meta = metaCommon;
+    meta = metaCommon // {
+      hasNoMaintainersButDependents = true;
+    };
   };
 in
 flutter338.buildFlutterApplication {
diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
index c14cb94d37ac..a8e395f949e8 100644
--- a/pkgs/by-name/mo/monaspace/package.nix
+++ b/pkgs/by-name/mo/monaspace/package.nix
@@ -61,7 +61,9 @@ let
 
         runHook postInstall
       '';
-      inherit meta;
+      meta = meta // {
+        hasNoMaintainersButDependents = true;
+      };
     };
 
   makePackages =
diff --git a/pkgs/by-name/op/optifine/default.nix b/pkgs/by-name/op/optifine/default.nix
index 6e2057d631c0..bca01b943621 100644
--- a/pkgs/by-name/op/optifine/default.nix
+++ b/pkgs/by-name/op/optifine/default.nix
@@ -11,5 +11,7 @@
 # $ nix-shell ./maintainers/scripts/update.nix --argstr package optifinePackages.optifine-latest --arg commit true
 
 lib.recurseIntoAttrs (
-  lib.mapAttrs (name: value: callPackage ./generic.nix value) (lib.importJSON ./versions.json)
+  lib.mapAttrs (attr: value: callPackage ./generic.nix (value // { inherit attr; })) (
+    lib.importJSON ./versions.json
+  )
 )
diff --git a/pkgs/by-name/op/optifine/generic.nix b/pkgs/by-name/op/optifine/generic.nix
index 2d8778987d3a..93d9a3bd9608 100644
--- a/pkgs/by-name/op/optifine/generic.nix
+++ b/pkgs/by-name/op/optifine/generic.nix
@@ -1,4 +1,5 @@
 {
+  attr,
   version,
   sha256,
   lib,
@@ -45,6 +46,9 @@ runCommand "optifine-${mcVersion}"
       maintainers = [ ];
       platforms = lib.platforms.unix;
       mainProgram = "optifine";
+    }
+    // lib.optionalAttrs (attr == "optifine-latest") {
+      hasNoMaintainersButDependents = true;
     };
   }
   ''
diff --git a/pkgs/development/compilers/elm/packages/ghc9_8/default.nix b/pkgs/development/compilers/elm/packages/ghc9_8/default.nix
index 6a8f7fcea6f1..2c9d2c6054cd 100644
--- a/pkgs/development/compilers/elm/packages/ghc9_8/default.nix
+++ b/pkgs/development/compilers/elm/packages/ghc9_8/default.nix
@@ -84,14 +84,20 @@ pkgs.haskell.packages.ghc98.override {
 
       # Needed for elm-format
 
-      avh4-lib = self.callPackage ./elm-format/avh4-lib.nix { };
+      avh4-lib = overrideCabal (oldAttrs: {
+        hasNoMaintainersButDependents = true;
+      }) (self.callPackage ./elm-format/avh4-lib.nix { });
       # jailbreak required due to optparse-applicative bounds
       # optparse-applicative >=0.17.0.0 && <0.19
       # upstream PR https://github.com/avh4/elm-format/pull/841
-      elm-format-lib = pkgs.haskell.lib.doJailbreak (
-        self.callPackage ./elm-format/elm-format-lib.nix { }
-      );
-      elm-format-test-lib = self.callPackage ./elm-format/elm-format-test-lib.nix { };
-      elm-format-markdown = self.callPackage ./elm-format/elm-format-markdown.nix { };
+      elm-format-lib = overrideCabal (oldAttrs: {
+        hasNoMaintainersButDependents = true;
+      }) (pkgs.haskell.lib.doJailbreak (self.callPackage ./elm-format/elm-format-lib.nix { }));
+      elm-format-test-lib = overrideCabal (oldAttrs: {
+        hasNoMaintainersButDependents = true;
+      }) (self.callPackage ./elm-format/elm-format-test-lib.nix { });
+      elm-format-markdown = overrideCabal (oldAttrs: {
+        hasNoMaintainersButDependents = true;
+      }) (self.callPackage ./elm-format/elm-format-markdown.nix { });
     };
 }
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 7a30e8a128a6..5a546bbd217b 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -157,6 +157,7 @@ in
   license ? null,
   enableParallelBuilding ? true,
   maintainers ? null,
+  hasNoMaintainersButDependents ? false,
   teams ? null,
   changelog ? null,
   mainProgram ? null,
@@ -1113,7 +1114,8 @@ lib.fix (
       // optionalAttrs (pos.file == toString ./hackage-packages.nix) {
         # Because generated
         requiresMaintainers = false;
-      };
+      }
+      // optionalAttrs (args ? hasNoMaintainersButDependents) { inherit hasNoMaintainersButDependents; };
 
     }
     // optionalAttrs (args ? sourceRoot) { inherit sourceRoot; }
diff --git a/pkgs/servers/dict/dictd-db.nix b/pkgs/servers/dict/dictd-db.nix
index daac0b708698..deabd0bb8683 100644
--- a/pkgs/servers/dict/dictd-db.nix
+++ b/pkgs/servers/dict/dictd-db.nix
@@ -32,7 +32,16 @@ let
       meta = {
         description = "Dictd-db dictionary for dictd";
         platforms = lib.platforms.linux;
-      };
+      }
+      //
+        lib.optionalAttrs
+          (lib.elem _name [
+            "eng-jpn"
+            "jpn-eng"
+          ])
+          {
+            hasNoMaintainersButDependents = true;
+          };
     };
 in
 rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4af4a46ce200..94aef5a8c389 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1279,7 +1279,13 @@ with pkgs;
 
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
-  bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
+  bucklespring-x11 =
+    (callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; }).overrideAttrs
+      (old: {
+        meta = old.meta // {
+          hasNoMaintainersButDependents = true;
+        };
+      });
   bucklespring = bucklespring-x11;
 
   buildbotPackages = recurseIntoAttrs (
