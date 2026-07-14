From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] rocqPackages.rocq-core: introduce withPackages
Date: Tue, 14 Jul 2026 13:28:45 +0000
Message-ID: <541797.patch.5c53c37c3fae@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/5c53c37c3fae1a17f1063979955a016cfcfa18f7
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rocq.section.md           | 14 ++++++++------
 .../science/logic/coq/with-packages.nix            |  7 ++++---
 pkgs/top-level/rocq-packages.nix                   | 12 +++++++++++-
 3 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/doc/languages-frameworks/rocq.section.md b/doc/languages-frameworks/rocq.section.md
index 4133a3dee8a3..ebdda5bb617b 100644
--- a/doc/languages-frameworks/rocq.section.md
+++ b/doc/languages-frameworks/rocq.section.md
@@ -18,18 +18,18 @@ The Rocq derivation is overridable through the `rocq-core.override overrides`, w
 * `customOCamlPackages` (optional, defaults to `null`, which lets Rocq choose a version automatically), which can be set to any of the ocaml packages attribute of `ocaml-ng` (such as `ocaml-ng.ocamlPackages_4_14` which is the default for Rocq 9.1 for example).
 * `rocq-version` (optional, defaults to the short version e.g. "9.1"), is a version number of the form "x.y" that indicates which Rocq's version build behavior to mimic when using a source which is not a release. E.g. `rocq-core.override { version = "40be8435e132aab2231a79091f011ebc3e64a753"; rocq-version = "9.1"; }`.
 
-## Creating custom Coq environments with `coq.withPackages` {#coq-withPackages}
+## Creating custom Coq environments with `rocq-core.withPackages` {#coq-withPackages}
 
-The `coq.withPackages` function provides a convenient way to create a Coq environment that includes additional Coq packages. This is similar to how `python.withPackages` works for Python environments.
+The `rocq-core.withPackages` function provides a convenient way to create a Rocq environment that includes additional Rocq packages. This is similar to how `python.withPackages` works for Python environments.
 
-The function takes a function that receives the Coq package set and returns a list of packages. It returns a wrapped Coq environment where all Coq binaries (`coqtop`, `coqc`, `coqdep`, `coqchk`, `coqide`, etc.) are configured with the appropriate environment variables to find the packages.
+The function takes a function that receives the Rocq package set and returns a list of packages. It returns a wrapped Rocq environment where the Rocq binaries (`rocq`, etc.) are configured with the appropriate environment variables to find the packages.
 
 ### Usage {#coq-withPackages-usage}
 
-Here is an example of creating a Coq environment with specific packages.
+Here is an example of creating a Rocq environment with specific packages.
 
 ```nix
-coq.withPackages (
+rocq-core.withPackages (
   ps: with ps; [
     mathcomp
     bignums
@@ -37,7 +37,9 @@ coq.withPackages (
 )
 ```
 
-If you install the `vsrocq-language-server` or `rocq-lsp` server, make sure to list them as part of the above `coq.withPackages` expression instead of installing them separately if you want them to find your Coq/Rocq packages.
+If you install the `vsrocq-language-server` or `rocq-lsp` server, make sure to list them as part of the above `rocq-core.withPackages` expression instead of installing them separately if you want them to find your Rocq packages.
+
+For versions prior to Rocq 9.0, a similar `coq.withPackages` function is available.
 
 ## Rocq packages attribute sets: `rocqPackages` {#rocq-packages-attribute-sets-rocqpackages}
 
diff --git a/pkgs/applications/science/logic/coq/with-packages.nix b/pkgs/applications/science/logic/coq/with-packages.nix
index 62a95c927f84..64a85328b15a 100644
--- a/pkgs/applications/science/logic/coq/with-packages.nix
+++ b/pkgs/applications/science/logic/coq/with-packages.nix
@@ -11,7 +11,8 @@ packages:
 let
   # At version 9.0, Coq underwent a name change to Rocq.
   # A couple paths and environment variables need to change at this point.
-  isRocq = lib.versionAtLeast coq.coq-version "9.0";
+  isRocq = coq ? rocq-version && lib.versionAtLeast coq.rocq-version "9.0";
+  rocq-version = if isRocq then coq.rocq-version else coq.coq-version;
 
   collectPropagated =
     pkg:
@@ -21,9 +22,9 @@ let
 
   allPackages = lib.unique (lib.concatMap collectPropagated packages);
 
-  coqPath = lib.makeSearchPath "/lib/coq/${coq.coq-version}/user-contrib" allPackages;
+  coqPath = lib.makeSearchPath "/lib/coq/${rocq-version}/user-contrib" allPackages;
 
-  ocamlPath = lib.makeSearchPath "/lib/ocaml/${coq.ocaml.version}/site-lib" (
+  ocamlPath = lib.makeSearchPath "/lib/ocaml/${coq.ocamlPackages.ocaml.version}/site-lib" (
     [ coq.ocamlPackages.findlib ] ++ allPackages
   );
 
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index ec75c9eafc7e..8a8fd3fcaf55 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -21,7 +21,7 @@ let
       callPackage = self.callPackage;
     in
     {
-      inherit rocq-core lib;
+      inherit lib;
       rocqPackages = self // {
         __attrsFailEvaluation = true;
         recurseForDerivations = false;
@@ -55,6 +55,16 @@ let
           // args
         );
 
+      rocq-core = rocq-core.overrideAttrs (oldAttrs: {
+        passthru = (oldAttrs.passthru or { }) // {
+          withPackages =
+            f:
+            (callPackage ../applications/science/logic/coq/with-packages.nix {
+              coq = rocq-core;
+            })
+              (f self);
+        };
+      });
 
       contribs = lib.recurseIntoAttrs (callPackage ../development/rocq-modules/contribs { });
 
