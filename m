From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] tests.mk-package-package-set-deps: init
Date: Sat, 11 Apr 2026 15:42:09 +0000
Message-ID: <509008.patch.da2e635dbe96@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/da2e635dbe96d7dbac3e285e5ec7052e559659c4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A regression test locking in that `mkPackage`'s package functions can
take whole package sets (`pkgsBuildHost`, `pkgsHostTarget`) as
dependency arguments, not only individual spliced packages. The two
styles produce bit-identical drvPaths under both native and cross
compilation, which this test asserts for:

  - native equivalence between traditional splicing and package-set
    style
  - cross equivalence under `pkgsCross.aarch64-multiplatform`
  - cross compilation actually changing the drvPath
  - overriding at the `pkgsBuildHost` granularity changing the drvPath

Also add a short doc comment on `layers.withDeps` pointing at this
file so anyone reading the source finds the supported pattern.
---
 pkgs/build-support/package/make-package.nix |  12 ++
 pkgs/test/default.nix                       |   2 +
 pkgs/test/mk-package-package-set-deps.nix   | 172 ++++++++++++++++++++
 3 files changed, 186 insertions(+)
 create mode 100644 pkgs/test/mk-package-package-set-deps.nix

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index d790217dcf09..6145f7fab1ae 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -403,6 +403,18 @@ let
         // outputs;
     };
 
+  /**
+    Resolve the dependency function arguments of a package function and
+    run it to produce a layer (or list of layers) for the mkPackage
+    fixpoint.
+
+    Because each function-arg name is looked up via `callPackage`, the
+    function may mix traditional spliced single-package arguments
+    (e.g. `pkg-config`, `zlib`) with whole package-set arguments
+    (e.g. `pkgsBuildHost`, `pkgsHostTarget`). The two styles produce
+    bit-identical drvPaths under both native and cross compilation; see
+    `pkgs/test/mk-package-package-set-deps.nix` for the regression test.
+  */
   layers.withDeps =
     f: externalArgs: this: old:
     let
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 8045878b3daf..85b726a6927c 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -193,6 +193,8 @@ in
 
   mk-derivation-as-package = callPackage ./mk-derivation-as-package.nix { };
 
+  mk-package-package-set-deps = callPackage ./mk-package-package-set-deps.nix { };
+
   mk-package-override-layers = callPackage ./mk-package-override-layers.nix { };
 
   mk-package-with-defaults = callPackage ./mk-package-with-defaults.nix { };
diff --git a/pkgs/test/mk-package-package-set-deps.nix b/pkgs/test/mk-package-package-set-deps.nix
new file mode 100644
index 000000000000..669ac42d4199
--- /dev/null
+++ b/pkgs/test/mk-package-package-set-deps.nix
@@ -0,0 +1,172 @@
+/**
+  Regression test for https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2435763707.
+
+  The comment argues that a truly usable cross-compilation interface
+  requires moving away from the "dependencies-as-function-arguments"
+  style toward taking whole package sets as arguments, in the spirit of
+  https://github.com/NixOS/nixpkgs/issues/227327.
+
+  This test demonstrates (and locks in) that mkPackage already
+  supports both styles, and that they produce bit-identical drvPaths in
+  both native and cross-compilation configurations. Concretely:
+
+    # Traditional splicing style
+    mkPackage ({ layers, stdenv, pkg-config, zlib, ... }: [...])
+
+    # Package-set style
+    mkPackage ({ layers, stdenv, pkgsBuildHost, pkgsHostTarget, ... }: [
+      (this: old: { stdenvArgs = {
+        nativeBuildInputs = [ pkgsBuildHost.pkg-config ];
+        buildInputs = [ pkgsHostTarget.zlib ];
+        ...
+      }; })
+    ])
+
+  Both shapes flow through the same `layers.derivation` and
+  `stdenv.makeDerivationArgument`, so splicing does the right thing in
+  either case. Regressions in mkPackage's `layers.withDeps` function-
+  argument handling, or in callPackage splicing behavior when asked for
+  `pkgsBuildHost` / `pkgsHostTarget`, will surface here.
+*/
+{
+  lib,
+  pkgs,
+  stdenvNoCC,
+}:
+
+let
+  src = ../build-support/package;
+
+  mkPkgSet =
+    p:
+    p.mkPackage (
+      {
+        layers,
+        stdenv,
+        pkgsBuildHost,
+        pkgsHostTarget,
+        ...
+      }:
+      [
+        (layers.derivation { inherit stdenv; })
+        (this: old: {
+          name = "mk-package-pkgset";
+          version = "0.1";
+          meta = {
+            description = "package-set-style deps test";
+            platforms = p.lib.platforms.all;
+          };
+          stdenvArgs = {
+            inherit src;
+            dontUnpack = true;
+            installPhase = "mkdir -p $out";
+            nativeBuildInputs = [ pkgsBuildHost.pkg-config ];
+            buildInputs = [ pkgsHostTarget.zlib ];
+          };
+        })
+      ]
+    );
+
+  mkTraditional =
+    p:
+    p.mkPackage (
+      {
+        layers,
+        stdenv,
+        pkg-config,
+        zlib,
+        ...
+      }:
+      [
+        (layers.derivation { inherit stdenv; })
+        (this: old: {
+          name = "mk-package-pkgset";
+          version = "0.1";
+          meta = {
+            description = "package-set-style deps test";
+            platforms = p.lib.platforms.all;
+          };
+          stdenvArgs = {
+            inherit src;
+            dontUnpack = true;
+            installPhase = "mkdir -p $out";
+            nativeBuildInputs = [ pkg-config ];
+            buildInputs = [ zlib ];
+          };
+        })
+      ]
+    );
+
+  pkgsCross = pkgs.pkgsCross.aarch64-multiplatform;
+
+  nativePkgSet = mkPkgSet pkgs;
+  nativeTrad = mkTraditional pkgs;
+  crossPkgSet = mkPkgSet pkgsCross;
+  crossTrad = mkTraditional pkgsCross;
+
+  # Override pkgsBuildHost wholesale and confirm the drvPath changes;
+  # demonstrates that overriding works at the package-set granularity.
+  overridden = nativePkgSet.override (
+    old:
+    old
+    // {
+      pkgsBuildHost = old.pkgsBuildHost // {
+        pkg-config = pkgs.hello;
+      };
+    }
+  );
+
+  tests = {
+    test-native-equivalence = {
+      expr = nativePkgSet.drvPath;
+      expected = nativeTrad.drvPath;
+    };
+
+    test-cross-equivalence = {
+      expr = crossPkgSet.drvPath;
+      expected = crossTrad.drvPath;
+    };
+
+    test-cross-changes-drvPath = {
+      expr = nativePkgSet.drvPath != crossPkgSet.drvPath;
+      expected = true;
+    };
+
+    test-override-pkgsBuildHost-changes-drvPath = {
+      expr = overridden.drvPath != nativePkgSet.drvPath;
+      expected = true;
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  name = "test-mk-package-package-set-deps";
+  passthru = {
+    inherit tests;
+    failures = lib.runTests (finalAttrs.passthru.tests // { tests = lib.attrNames tests; });
+  };
+  testResults = lib.mapAttrs (_: test: test.expr == test.expected) finalAttrs.passthru.tests;
+  buildCommand = ''
+    touch $out
+    for testName in "''${!testResults[@]}"; do
+      if [[ -n "''${testResults[$testName]}" ]]; then
+        echo "$testName success"
+      else
+        echo "$testName fail"
+      fi
+    done
+  ''
+  + lib.optionalString (lib.any (v: !v) (lib.attrValues finalAttrs.testResults)) ''
+    {
+      echo "ERROR: tests.mk-package-package-set-deps: Encountering failed tests."
+      for testName in "''${!testResults[@]}"; do
+        if [[ -z "''${testResults[$testName]}" ]]; then
+          echo "- $testName"
+        fi
+      done
+      echo "To inspect the expected and actual result,"
+      echo '  evaluate `tests.mk-package-package-set-deps.passthru.tests.''${testName}`.'
+    } >&2
+    exit 1
+  '';
+})
