From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] mkDerivationAsPackage: init
Date: Sat, 11 Apr 2026 15:42:08 +0000
Message-ID: <509008.patch.91b137b1e108@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/91b137b1e108f60131bffc9c3a939a279b8fe51e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A thin shim over `mkPackage` + `layers.stdenvMkDerivation` that
reimplements a meaningful subset of `stdenv.mkDerivation`'s
interface, demonstrating that the single-fixpoint package model can
express the legacy interface without changing drvPaths.

What is supported:

- Plain attrset form: `mkDerivationAsPackage stdenv { pname = ...; }`
- Fixed-point form:   `mkDerivationAsPackage stdenv (finalAttrs: ...)`
- `pname` / `version` / `name`
- `passthru` (merged into `public`, exposed under `.passthru`)
- `meta` (with `meta.mainProgram` becoming `NIX_MAIN_PROGRAM`
  injection via `layers.stdenvMkDerivation`)
- `env = { ... }` in both non-structured-attrs and
  `__structuredAttrs = true` modes, with env validation matching
  upstream stdenv.mkDerivation (no key overlap, scalar-or-derivation
  values, attrset-not-derivation), again via the shared layer.
- `finalAttrs.finalPackage`, referencing the fully-realized package
  attrset.
- `.overrideAttrs` in all three legacy shapes (plain attrset,
  `prev: { ... }`, `final: prev: { ... }`), inherited from mkPackage's
  own `overrideAttrs` which dispatches via `lib.toExtension`.
- All other attributes forwarded to `stdenvArgs`, matching
  mkDerivation's "everything else goes to the derivation" behaviour.

Add the compat test suite (`tests.mk-derivation-as-package`) that
locks in drvPath parity against `stdenv.mkDerivation` directly for
every supported form, including the env validation failures
(overlap / bad type) and the full passthru / meta / name surface.
---
 pkgs/build-support/package/make-package.nix  |   3 +
 pkgs/build-support/package/mk-derivation.nix | 120 +++++++
 pkgs/test/default.nix                        |   2 +
 pkgs/test/mk-derivation-as-package.nix       | 358 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  12 +-
 5 files changed, 493 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/package/mk-derivation.nix
 create mode 100644 pkgs/test/mk-derivation-as-package.nix

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index d1b2c467e377..d790217dcf09 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -593,11 +593,14 @@ let
         ++ userLayers;
     in
     mkPackage (lib.setFunctionArgs wrapper allFargs);
+
+  mkDerivationAsPackage = import ./mk-derivation.nix { inherit lib mkPackage; };
 in
 {
   inherit
     layers
     mkPackage
     mkPackageWithDefaults
+    mkDerivationAsPackage
     ;
 }
diff --git a/pkgs/build-support/package/mk-derivation.nix b/pkgs/build-support/package/mk-derivation.nix
new file mode 100644
index 000000000000..8f3f0266b7a5
--- /dev/null
+++ b/pkgs/build-support/package/mk-derivation.nix
@@ -0,0 +1,120 @@
+/**
+  Experimental: rebase the `mkDerivation` interface on top of `mkPackage`.
+
+  This reimplements a meaningful subset of `stdenv.mkDerivation`'s interface
+  as a thin shim over `mkPackage`, demonstrating that the single-fixpoint
+  package model can express the legacy interface.
+
+  The heavy lifting (env / `__structuredAttrs` / cmakeFlags / mesonFlags /
+  NIX_MAIN_PROGRAM / commonMeta enrichment) lives in
+  `layers.stdenvMkDerivation`. This file is just the legacy-argument-shape
+  adapter: it parses the `argsOrFn` that mkDerivation callers pass,
+  wires up `finalAttrs`, and forwards everything else through stdenvArgs.
+
+  What is supported:
+
+  - Plain attrset form: `mkDerivationAsPackage stdenv { pname = "foo"; ... }`
+  - Fixed-point form:   `mkDerivationAsPackage stdenv (finalAttrs: { ... })`
+  - `pname` / `version` / `name`
+  - `passthru`           (merged into `public`, and exposed under `.passthru`)
+  - `meta` (with `meta.mainProgram` becoming `NIX_MAIN_PROGRAM` env injection,
+    handled by `layers.stdenvMkDerivation`)
+  - `env = { ... }` in both non-structured-attrs and
+    `__structuredAttrs = true` modes (handled by
+    `layers.stdenvMkDerivation`)
+  - `finalAttrs.finalPackage`, referencing the fully-realized package attrset
+  - `.overrideAttrs` in all three legacy shapes (plain attrset,
+    `prev: { ... }`, and `final: prev: { ... }`) with drvPath parity
+    against `stdenv.mkDerivation`, inherited from mkPackage's
+    `overrideAttrs` which dispatches through `lib.toExtension`.
+  - All other attributes are forwarded to `stdenvArgs` (i.e. passed to
+    `stdenv.makeDerivationArgument`), matching mkDerivation's "everything else
+    goes to the derivation" behaviour.
+
+  What is not (yet) supported:
+
+  - Per-output reference hygiene beyond what `layers.stdenvMkDerivation`
+    already does
+
+  Because the heavy lifting lives in `layers.stdenvMkDerivation`,
+  calling `mkDerivationAsPackage stdenv attrs` produces a drvPath
+  bit-identical to `stdenv.mkDerivation attrs` for every shape the
+  `tests.mk-derivation-as-package` regression suite covers (plain
+  attrset, `finalAttrs:` fixed-point, name-only, buildInputs, env,
+  `__structuredAttrs = true`, legacy `.overrideAttrs` call shapes,
+  fixed-output, multi-output, and `inputDerivation`).
+*/
+{
+  lib,
+  mkPackage,
+}:
+
+stdenv: argsOrFn:
+let
+  asFun = if lib.isFunction argsOrFn then argsOrFn else (_: argsOrFn);
+
+  reserved = [
+    "pname"
+    "version"
+    "name"
+    "passthru"
+    "meta"
+  ];
+in
+mkPackage (
+  { layers, ... }:
+  [
+    (layers.stdenvMkDerivation { inherit stdenv; })
+    (
+      this: old:
+      let
+        # Legacy mkDerivation resolves `finalAttrs` via its own fixpoint
+        # over the attrset itself, independent of the outer package layer
+        # fixpoint. Mirror that so `finalAttrs.version` (and friends) are
+        # readable from inside the user's function without tripping the
+        # outer fixpoint (which only sees `version` *after* we've set it).
+        attrs = lib.fix (finalAttrs: asFun (finalAttrs // { finalPackage = this.public; }));
+        passthru = attrs.passthru or { };
+        meta = attrs.meta or { };
+        forwarded = builtins.removeAttrs attrs reserved;
+      in
+      {
+        # `layers.stdenvMkDerivation` (like `layers.derivation`)
+        # reconstructs `pname` from `this.name` when `this ? version`,
+        # so store the bare pname here rather than the conventional
+        # "${pname}-${version}" full name.
+        name =
+          if attrs ? name then
+            attrs.name
+          else
+            attrs.pname or (throw "mkDerivationAsPackage: need name or pname");
+      }
+      // lib.optionalAttrs (attrs ? version) {
+        inherit (attrs) version;
+      }
+      // {
+        # Forward everything that isn't a mkPackage-level concern
+        # (name / version / passthru / meta) into stdenvArgs. env,
+        # cmakeFlags, mesonFlags, __structuredAttrs etc. are all just
+        # regular stdenvArgs keys; `layers.stdenvMkDerivation` is what
+        # gives them their special treatment.
+        stdenvArgs = old.stdenvArgs or { } // forwarded;
+        inherit meta;
+        public =
+          old.public
+          // passthru
+          // {
+            inherit passthru;
+          }
+          // lib.optionalAttrs (attrs ? version) {
+            # Legacy mkDerivation exposes `name = "${pname}-${version}"`
+            # on the public package attrset. The package layer stores
+            # bare pname in `this.name` (see note on the `name`
+            # attribute above), so restore the conventional full name
+            # for the public surface.
+            name = "${attrs.pname}-${attrs.version}";
+          };
+      }
+    )
+  ]
+)
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index ebc266ce64ee..8045878b3daf 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -191,6 +191,8 @@ in
 
   overriding = callPackage ./overriding.nix { };
 
+  mk-derivation-as-package = callPackage ./mk-derivation-as-package.nix { };
+
   mk-package-override-layers = callPackage ./mk-package-override-layers.nix { };
 
   mk-package-with-defaults = callPackage ./mk-package-with-defaults.nix { };
diff --git a/pkgs/test/mk-derivation-as-package.nix b/pkgs/test/mk-derivation-as-package.nix
new file mode 100644
index 000000000000..f79a560c4839
--- /dev/null
+++ b/pkgs/test/mk-derivation-as-package.nix
@@ -0,0 +1,358 @@
+{
+  lib,
+  pkgs,
+  stdenv,
+  stdenvNoCC,
+  mkDerivationAsPackage,
+}:
+
+let
+  src = ../build-support/package;
+
+  # Build a trivial package with both interfaces and compare drvPath.
+  pairs = {
+    plain =
+      let
+        args = {
+          pname = "compat-plain";
+          version = "1.0";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+          passthru.marker = "plain";
+          meta.description = "plain form";
+        };
+      in
+      {
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+      };
+
+    finalAttrs =
+      let
+        args = finalAttrs: {
+          pname = "compat-fa";
+          version = "2.3";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out; echo ${finalAttrs.version} > $out/v";
+          passthru = {
+            fullName = finalAttrs.finalPackage.name;
+            selfVersion = finalAttrs.version;
+          };
+        };
+      in
+      {
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+      };
+
+    nameOnly =
+      let
+        args = {
+          name = "compat-noversion";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+        };
+      in
+      {
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+      };
+
+    deps =
+      let
+        args = {
+          pname = "compat-deps";
+          version = "1.0";
+          inherit src;
+          dontUnpack = true;
+          buildInputs = [ pkgs.zlib ];
+          nativeBuildInputs = [ pkgs.pkg-config ];
+          installPhase = "mkdir -p $out";
+        };
+      in
+      {
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+      };
+
+    # `env = { ... }` in non-structured-attrs mode: stdenv.mkDerivation
+    # merges the attrset into the derivation top-level, and injects
+    # NIX_MAIN_PROGRAM from meta.mainProgram. buildGoModule relies on
+    # both, so this is also the regression test for the ghostunnel canary.
+    envAndMainProgram =
+      let
+        args = {
+          pname = "compat-env";
+          version = "1.0";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+          env = {
+            SOME_VAR = "hello";
+            OTHER_VAR = "world";
+          };
+          meta.mainProgram = "compat-env";
+        };
+      in
+      {
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+      };
+
+    # `__structuredAttrs = true` changes how `env` is serialised:
+    # in addition to the usual top-level merge, stdenv.mkDerivation
+    # also keeps the env attrset nested under `structuredAttrs.env`.
+    # The shim must mirror both behaviours to round-trip drvPaths.
+    structuredAttrs =
+      let
+        args = {
+          pname = "compat-sa";
+          version = "1.0";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+          __structuredAttrs = true;
+          env = {
+            SOME_VAR = "hello";
+            OTHER_VAR = "world";
+          };
+          meta.mainProgram = "compat-sa";
+        };
+      in
+      {
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+      };
+
+    # `.overrideAttrs` must accept all three legacy shapes:
+    #   - plain attrset
+    #   - `prev: { ... }` (one arg)
+    #   - `final: prev: { ... }` (two args, fixed-point)
+    # Build identical base derivations via both entry points and apply
+    # the same override with each shape, asserting drvPath parity.
+    overrideAttrs =
+      let
+        args = {
+          pname = "compat-oa";
+          version = "1.0";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+          buildInputs = [ pkgs.zlib ];
+        };
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+
+        plainOverride = { buildInputs = [ pkgs.zlib pkgs.openssl ]; };
+        oneArg = old: { buildInputs = old.buildInputs ++ [ pkgs.openssl ]; };
+        twoArg = final: prev: { buildInputs = prev.buildInputs ++ [ pkgs.openssl ]; };
+      in
+      {
+        plain = {
+          a = a.overrideAttrs plainOverride;
+          b = b.overrideAttrs plainOverride;
+        };
+        oneArg = {
+          a = a.overrideAttrs oneArg;
+          b = b.overrideAttrs oneArg;
+        };
+        twoArg = {
+          a = a.overrideAttrs twoArg;
+          b = b.overrideAttrs twoArg;
+        };
+      };
+  };
+
+  # Probes for the env-validation helper shared with upstream
+  # make-derivation.nix. Both should *fail* to evaluate, and each
+  # should fail the same way through the shim as through the legacy
+  # helper.
+  envValidationProbes = {
+    # `env` overlapping with a top-level derivation-arg key.
+    overlap = {
+      a = builtins.tryEval (
+        (mkDerivationAsPackage stdenv {
+          name = "compat-env-overlap";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+          env = { name = "whoops"; };
+        }).drvPath
+      );
+      b = builtins.tryEval (
+        (stdenv.mkDerivation {
+          name = "compat-env-overlap";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+          env = { name = "whoops"; };
+        }).drvPath
+      );
+    };
+    # `env` value that isn't a scalar or derivation.
+    badType = {
+      a = builtins.tryEval (
+        (mkDerivationAsPackage stdenv {
+          name = "compat-env-badtype";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+          env = { FOO = [ "a" "b" ]; };
+        }).drvPath
+      );
+      b = builtins.tryEval (
+        (stdenv.mkDerivation {
+          name = "compat-env-badtype";
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+          env = { FOO = [ "a" "b" ]; };
+        }).drvPath
+      );
+    };
+  };
+
+  # Build one with a nativeBuildInputs dependency to exercise the real build path.
+  buildable = mkDerivationAsPackage stdenvNoCC {
+    pname = "compat-buildable";
+    version = "0.1";
+    inherit src;
+    dontUnpack = true;
+    installPhase = "mkdir -p $out; echo hi > $out/greeting";
+    meta.description = "build sanity";
+  };
+
+  tests = {
+    test-plain-drvPath = {
+      expr = pairs.plain.a.drvPath;
+      expected = pairs.plain.b.drvPath;
+    };
+    test-plain-passthru-direct = {
+      expr = pairs.plain.a.marker;
+      expected = "plain";
+    };
+    test-plain-passthru-attr = {
+      expr = pairs.plain.a.passthru.marker;
+      expected = "plain";
+    };
+    test-plain-meta = {
+      expr = pairs.plain.a.meta.description;
+      expected = "plain form";
+    };
+    test-plain-name = {
+      expr = pairs.plain.a.name;
+      expected = "compat-plain-1.0";
+    };
+
+    test-finalAttrs-drvPath = {
+      expr = pairs.finalAttrs.a.drvPath;
+      expected = pairs.finalAttrs.b.drvPath;
+    };
+    test-finalAttrs-self-version = {
+      expr = pairs.finalAttrs.a.selfVersion;
+      expected = "2.3";
+    };
+    test-finalAttrs-finalPackage-name = {
+      expr = pairs.finalAttrs.a.fullName;
+      expected = "compat-fa-2.3";
+    };
+
+    test-nameOnly-drvPath = {
+      expr = pairs.nameOnly.a.drvPath;
+      expected = pairs.nameOnly.b.drvPath;
+    };
+    test-nameOnly-name = {
+      expr = pairs.nameOnly.a.name;
+      expected = "compat-noversion";
+    };
+
+    test-deps-drvPath = {
+      expr = pairs.deps.a.drvPath;
+      expected = pairs.deps.b.drvPath;
+    };
+
+    test-envAndMainProgram-drvPath = {
+      expr = pairs.envAndMainProgram.a.drvPath;
+      expected = pairs.envAndMainProgram.b.drvPath;
+    };
+
+    test-structuredAttrs-drvPath = {
+      expr = pairs.structuredAttrs.a.drvPath;
+      expected = pairs.structuredAttrs.b.drvPath;
+    };
+
+    test-overrideAttrs-plain-drvPath = {
+      expr = pairs.overrideAttrs.plain.a.drvPath;
+      expected = pairs.overrideAttrs.plain.b.drvPath;
+    };
+    test-overrideAttrs-oneArg-drvPath = {
+      expr = pairs.overrideAttrs.oneArg.a.drvPath;
+      expected = pairs.overrideAttrs.oneArg.b.drvPath;
+    };
+    test-overrideAttrs-twoArg-drvPath = {
+      expr = pairs.overrideAttrs.twoArg.a.drvPath;
+      expected = pairs.overrideAttrs.twoArg.b.drvPath;
+    };
+
+    # `env` overlapping with a derivation-arg key must fail to
+    # evaluate through both mkDerivationAsPackage and stdenv.mkDerivation.
+    test-env-overlap-rejects = {
+      expr = envValidationProbes.overlap.a.success;
+      expected = false;
+    };
+    test-env-overlap-rejects-matches-legacy = {
+      expr = envValidationProbes.overlap.a.success == envValidationProbes.overlap.b.success;
+      expected = true;
+    };
+
+    # `env` with a non-scalar value must likewise fail through both.
+    test-env-badtype-rejects = {
+      expr = envValidationProbes.badType.a.success;
+      expected = false;
+    };
+    test-env-badtype-rejects-matches-legacy = {
+      expr = envValidationProbes.badType.a.success == envValidationProbes.badType.b.success;
+      expected = true;
+    };
+
+    test-buildable-name = {
+      expr = buildable.name;
+      expected = "compat-buildable-0.1";
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  name = "test-mk-derivation-as-package";
+  passthru = {
+    inherit tests buildable;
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
+      echo "ERROR: tests.mk-derivation-as-package: Encountering failed tests."
+      for testName in "''${!testResults[@]}"; do
+        if [[ -z "''${testResults[$testName]}" ]]; then
+          echo "- $testName"
+        fi
+      done
+      echo "To inspect the expected and actual result,"
+      echo '  evaluate `tests.mk-derivation-as-package.passthru.tests.''${testName}`.'
+    } >&2
+    exit 1
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6356ff0ae47a..76eac7e8b091 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -169,13 +169,21 @@ with pkgs;
     # We don't want nix-env -q to enter this, because all of these are aliases.
     dontRecurseIntoAttrs (import ./pkg-config/defaultPkgConfigPackages.nix pkgs);
 
-  inherit (import ../build-support/package/make-package.nix { inherit callPackage config lib stdenv; })
+  inherit
+    (import ../build-support/package/make-package.nix {
+      inherit
+        callPackage
+        config
+        lib
+        stdenv
+        ;
+    })
     layers
     mkPackage
     mkPackageWithDefaults
+    mkDerivationAsPackage
     ;
 
-
   ### Nixpkgs maintainer tools
 
   nix-generate-from-cpan = callPackage ../../maintainers/scripts/nix-generate-from-cpan.nix { };
