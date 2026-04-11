From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] mkPackage: core improvements
Date: Sat, 11 Apr 2026 15:42:07 +0000
Message-ID: <509008.patch.5157b7c210c7@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/5157b7c210c7bcc4c9f53a24122ee393adf6b221
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bundle the single-fixpoint mkPackage refinements into one commit:

- Decouple `baseLayer` from `drvAttrs` and default `meta` to `{ }`:
  moves `validity` and the commonMeta enrichment into
  `layers.derivation` where they belong (they reference `drvAttrs`,
  which `layers.derivation` owns) and stops `baseLayer` from
  hard-crashing when a package omits `meta`. Regression-tested by a
  meta-less `mkPackage` eval in the override-layers test suite.

- Expose `overrideExternalDeps` / `overrideLayers` on the public
  package attrset. The machinery existed via the spy-passed
  `overrideExternalDeps` arg but was never reachable from the
  finished package, so there was no way to swap out a layer
  implementation from a call site. `overrideLayers` is a small sugar
  over `overrideExternalDeps`. Both get closure access to the outer
  encapsulate fixpoint through a wrapping in `baseLayer'`.

- Introduce `layers.stdenvMkDerivation`, a native mkPackage layer
  that implements the full stdenv.mkDerivation surface on top of
  `makeDerivationArgument` using the shared mk-derivation-extras
  helper for env / cmakeFlags / mesonFlags / NIX_MAIN_PROGRAM /
  env-validation. `layers.derivation` stays minimal for callers that
  want just `makeDerivationArgument`.

- Introduce `mkPackageWithDefaults`, which separates a package
  function from its default dependency choices via a small seed
  layer that merges user-supplied defaults into `this.deps` so the
  package function can reference stable identifiers (e.g.
  `postgresql`) whose current default (`postgresql_14`) is set in
  the `defaults` attrset and remains overridable via `.override`.

Add the two new test suites covering `overrideLayers` (including the
no-meta regression check) and `mkPackageWithDefaults` (plain form,
seeded stable identifier, override chaining).
---
 pkgs/build-support/package/make-package.nix | 416 ++++++++++++++++++--
 pkgs/test/default.nix                       |   4 +
 pkgs/test/mk-package-override-layers.nix    | 137 +++++++
 pkgs/test/mk-package-with-defaults.nix      | 169 ++++++++
 pkgs/top-level/all-packages.nix             |   2 +
 5 files changed, 691 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/test/mk-package-override-layers.nix
 create mode 100644 pkgs/test/mk-package-with-defaults.nix

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index a6951303f0d7..d1b2c467e377 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -13,15 +13,82 @@ let
     inherit (stdenv) hostPlatform;
   };
 
-  baseLayer = this: {
+  baseLayer = this: rec {
     pos = builtins.unsafeGetAttrPos "name" this;
-    # TODO: drvAttrs won't be available in RFC 92 dynamic derivations or multi-derivation packages.
-    validity = checkMeta.assertValidity {
-      inherit (this.public) meta;
-      attrs = this.drvAttrs // {
-        inherit (this) meta;
-      };
-    };
+
+    # The "base" override-attrs callable. Always refers to the
+    # baseLayer-defined version (never to whatever a user
+    # `passthru.overrideAttrs = ...` install may have written to
+    # `public.overrideAttrs`). `overrideAttrs` exposed below uses
+    # this for its `self.overrideAttrs`, mirroring how legacy
+    # `stdenv.mkDerivation`'s `lib.fix`-based `selfAttrs.overrideAttrs`
+    # is the let-binding's freshly-defined function rather than the
+    # user-overridden one. Without this separation, entangled-style
+    # passthru chains (`addEntangled self.overrideAttrs`) loop on
+    # themselves.
+    baseOverrideAttrs =
+      f:
+      this.extend (
+        this: old:
+        let
+          # Read name / pname / version directly off the layer
+          # state (`src` = prior layer `old` / the new `this`) rather
+          # than from `src.public`. Layers that merge `this.stdenvArgs`
+          # into their `public` (e.g. `layers.stdenvMkDerivation`)
+          # otherwise create a cycle here when the user installs
+          # an entangled override: reading `src.public.name` would
+          # force `this.stdenvArgs`, which in turn depends on the
+          # overlay this very `attrsView` is being computed for.
+          # `name` / `version` are set top-level on `this` by the
+          # user layer; `pname` is seeded here from `src.name` when
+          # a version is present, mirroring baseLayer's public
+          # surface.
+          attrsView =
+            src:
+            (src.stdenvArgs or { })
+            // lib.optionalAttrs (src ? version) {
+              pname = src.name;
+              inherit (src) version;
+            }
+            // lib.optionalAttrs (src ? name) {
+              inherit (src) name;
+            }
+            // {
+              passthru = src.public.passthru or { };
+              meta = src.meta or { };
+            };
+          prevView = attrsView old;
+          finalView = attrsView this // {
+            finalPackage = this.public;
+            # Expose the *base* overrideAttrs as `self.overrideAttrs`,
+            # not `this.public.overrideAttrs` (which the user may
+            # have overridden via `passthru.overrideAttrs`).
+            overrideAttrs = this.baseOverrideAttrs;
+          };
+          overlay = (lib.toExtension f) finalView prevView;
+          hasPassthru = overlay ? passthru;
+          hasMeta = overlay ? meta;
+          overlayStdenvArgs = builtins.removeAttrs overlay [
+            "passthru"
+            "meta"
+          ];
+        in
+        {
+          stdenvArgs = old.stdenvArgs or { } // overlayStdenvArgs;
+          public =
+            old.public
+            // overlayStdenvArgs
+            // lib.optionalAttrs hasPassthru (
+              overlay.passthru
+              // {
+                passthru = old.public.passthru or { } // overlay.passthru;
+              }
+            );
+        }
+        // lib.optionalAttrs hasMeta {
+          meta = overlay.meta;
+        }
+      );
 
     # In the repl, use :p pkg.help
     # Since https://github.com/NixOS/nix/pull/10208
@@ -49,11 +116,24 @@ let
 
     deps = { };
 
+    # Default to an empty meta so packages that don't set one (e.g.
+    # pure `mkPackage` usages without a derivation layer) don't crash
+    # when `public.meta` is read.
+    meta = { };
+
     public =
       builtins.intersectAttrs {
         tests = null;
         version = null;
       } this
+      # When the package has `version`, mkPackage stores the bare
+      # pname in `this.name`. Seed `pname` on public from there so
+      # `pkg.pname` matches `stdenv.mkDerivation`'s public surface.
+      # Reading `this.name` is safe (it's set by the user-layer and
+      # not by override layers, so no fixpoint cycle).
+      // lib.optionalAttrs (this ? version) {
+        pname = this.name;
+      }
       // {
         /*
           The marker for a [package attribute set](https://nixos.org/manual/nix/stable/glossary.html#package-attribute-set).
@@ -61,19 +141,11 @@ let
         */
         type = "derivation";
 
-        # FIXME: this assumes this.drvAttrs, which is a bad dependency on the
-        #        derivation layer
-        meta = checkMeta.commonMeta {
-          inherit (this) validity pos;
-          attrs = this.drvAttrs // {
-            inherit (this) meta;
-          };
-          references =
-            this.drvAttrs.nativeBuildInputs or [ ]
-            ++ this.drvAttrs.buildInputs or [ ]
-            ++ this.drvAttrs.propagatedNativeBuildInputs or [ ]
-            ++ this.drvAttrs.propagatedBuildInputs or [ ];
-        };
+        # Plain pass-through. `layers.derivation` (or any other layer
+        # that produces an actual derivation) is expected to replace
+        # this with the commonMeta-processed version on its own
+        # `old.public`.
+        inherit (this) meta;
 
         inherit (this) help name;
 
@@ -87,21 +159,15 @@ let
 
         internals = this;
 
-        # TODO: Support legacy attrs like passthru?
-        overrideAttrs =
-          f:
-          this.extend (
-            this: old: {
-              stdenvArgs =
-                old.stdenvArgs
-                // (lib.toExtension f) (
-                  this.stdenvArgs or { }
-                  // {
-                    finalPackage = this.public;
-                  }
-                ) old.stdenvArgs or { };
-            }
-          );
+        # User-facing override hook. Initially equal to
+        # `baseOverrideAttrs`. User-installed wrappers (e.g.
+        # `passthru.overrideAttrs = addEntangled self.overrideAttrs`)
+        # propagate to `public.overrideAttrs` via the override
+        # implementation's `// overlay.passthru` flow, but
+        # `self.overrideAttrs` stays bound to `baseOverrideAttrs`
+        # to avoid the self-loop legacy mkDerivation also avoids
+        # via its `lib.fix`-based let-binding.
+        overrideAttrs = baseOverrideAttrs;
       };
   };
 
@@ -120,8 +186,23 @@ let
           outputSpecified = true;
         }
       );
+
+      # checkMeta's view of the package: raw derivation args plus
+      # whatever `meta` the package set. Shared by both `validity`
+      # and the enriched `public.meta` below.
+      checkedAttrs = this.drvAttrs // { inherit (this) meta; };
     in
     {
+      # Moved out of `baseLayer`: both `validity` and the commonMeta
+      # enrichment of `public.meta` fundamentally reference `drvAttrs`,
+      # which is populated *by this layer*. Keeping them here means
+      # packages built without a derivation layer (or with a future
+      # multi-derivation / RFC 92 dynamic-derivation layer) don't trip
+      # on a missing `drvAttrs` just to compute meta.
+      validity = checkMeta.assertValidity {
+        inherit (this.public) meta;
+        attrs = checkedAttrs;
+      };
       drvAttrs = stdenv.makeDerivationArgument (
         (
           if this ? version then
@@ -139,6 +220,17 @@ let
       drvOutAttrs = builtins.derivationStrict this.drvAttrs;
       public =
         old.public
+        // {
+          meta = checkMeta.commonMeta {
+            inherit (this) validity pos;
+            attrs = checkedAttrs;
+            references =
+              this.drvAttrs.nativeBuildInputs or [ ]
+              ++ this.drvAttrs.buildInputs or [ ]
+              ++ this.drvAttrs.propagatedNativeBuildInputs or [ ]
+              ++ this.drvAttrs.propagatedBuildInputs or [ ];
+          };
+        }
         // rec {
           outPath =
             assert this.validity.handled;
@@ -152,6 +244,165 @@ let
         // outputs;
     };
 
+  /**
+    A native `mkPackage` layer that implements the full
+    `stdenv.mkDerivation` surface: it extends `layers.derivation`
+    (name / version wiring, `drvAttrs` via `makeDerivationArgument`,
+    `drvOutAttrs`, `validity`, commonMeta, per-output attrsets) with
+    the three semantics that live *outside* `makeDerivationArgument`
+    in upstream `make-derivation.nix`:
+
+      - `env = { ... }` extraction: top-level merge, plus nested
+        `structuredAttrs.env` under `__structuredAttrs = true`
+      - `cmakeFlags` / `mesonFlags` computation, including cross-
+        compilation flags from `pkgs/build-support/lib/cmake.nix`
+        and `pkgs/build-support/lib/meson.nix`
+      - `NIX_MAIN_PROGRAM` injection from `meta.mainProgram`
+
+    Historically these were hand-rolled inside `mk-derivation.nix`,
+    which meant every package using `mkPackage` directly had to
+    reimplement them (or miss them entirely; cf. the pre-refactor
+    hello package, which set `env = { ... }` at the layer level
+    where nothing read it).
+
+    Use this layer instead of `layers.derivation` when you want full
+    `stdenv.mkDerivation` semantics. `mkDerivationAsPackage` is built
+    on top of it. `layers.derivation` stays as a minimal alternative
+    for packages that want just the bare `makeDerivationArgument`
+    pipeline without the mkDerivation extras.
+  */
+  layers.stdenvMkDerivation =
+    { stdenv, ... }:
+    let
+      inherit (import ../lib/mk-derivation-extras.nix { inherit lib stdenv; })
+        makeCMakeFlags
+        makeMesonFlags
+        envWithMainProgram
+        validateEnv
+        ;
+    in
+    this: old:
+    let
+      outputs = lib.genAttrs (this.drvAttrs.outputs) (
+        outputName:
+        this.public
+        // {
+          outPath =
+            assert this.validity.handled;
+            this.drvOutAttrs.${outputName};
+          inherit outputName;
+          outputSpecified = true;
+        }
+      );
+
+      rawStdenvArgs = this.stdenvArgs;
+      rawEnv = rawStdenvArgs.env or { };
+      structured = rawStdenvArgs.__structuredAttrs or false;
+
+      envAttrs = envWithMainProgram {
+        env = rawEnv;
+        inherit (this) meta;
+      };
+
+      # The name / pname / version injection that
+      # `stdenv.makeDerivationArgument` will see. Factored out so the
+      # env-overlap check below sees the same key space.
+      nameArgs =
+        if this ? version then
+          {
+            pname = this.name;
+            inherit (this) version;
+          }
+        else
+          {
+            inherit (this) name;
+          };
+
+      # Everything that will end up in the derivation-arg attrset
+      # *other* than `env` itself. Computed before `checkedEnv` so we
+      # have something to check for key-overlap against, mirroring
+      # `derivationArg` in `make-derivation.nix`.
+      nonEnvProcessedArgs =
+        nameArgs
+        // (builtins.removeAttrs rawStdenvArgs [ "env" ])
+        // lib.optionalAttrs structured { env = checkedEnv; }
+        // {
+          cmakeFlags = makeCMakeFlags rawStdenvArgs;
+          mesonFlags = makeMesonFlags rawStdenvArgs;
+        };
+
+      checkedEnv = validateEnv {
+        env = rawEnv;
+        overlaidEnv = envAttrs;
+        derivationArgs = nonEnvProcessedArgs;
+      };
+
+      processedStdenvArgs = nonEnvProcessedArgs // checkedEnv;
+
+      checkedAttrs = this.drvAttrs // { inherit (this) meta; };
+    in
+    {
+      validity = checkMeta.assertValidity {
+        inherit (this.public) meta;
+        attrs = checkedAttrs;
+      };
+      drvAttrs = stdenv.makeDerivationArgument processedStdenvArgs;
+      drvOutAttrs = builtins.derivationStrict this.drvAttrs;
+      public =
+        old.public
+        # Mirror legacy `extendDerivation`'s behaviour of exposing
+        # the raw derivation args (src, patches, name, pname,
+        # version, ...) on the package attrset so downstream tools
+        # that read them directly (e.g.
+        # `pkgs/build-support/src-only/tests.nix` reading
+        # `hello.patches`) keep working against mkPackage-based
+        # packages. `this.stdenvArgs` is a plain attrset computed by
+        # earlier layers with no fixpoint dependency on `public`
+        # itself, so merging it here does not create a cycle (unlike
+        # `this.drvAttrs`, which flows through
+        # `makeDerivationArgument`).
+        // this.stdenvArgs
+        // {
+          # `stdenv.mkDerivation`'s `makeDerivationArgument` adds
+          # `inherit stdenv` to the derivation args, which legacy
+          # `extendDerivation` then exposes on the package attrset.
+          # Mirror that explicitly here so tools that read
+          # `pkg.stdenv` (e.g. `pkgs/build-support/src-only/tests.nix`)
+          # work the same against mkPackage-based packages. Reading
+          # the layer's `stdenv` parameter directly is safe (no
+          # fixpoint dependency).
+          inherit stdenv;
+          # `makeDerivationArgument` sets `system =
+          # stdenv.buildPlatform.system` on every derivation; legacy
+          # `extendDerivation` then mirrors it onto the package. Tools
+          # like `pkgs/top-level/packages-info.nix` read `pkg.system`
+          # directly, so expose it the same way here. Read from
+          # `stdenv.buildPlatform` rather than `this.drvAttrs.system`
+          # to avoid pulling the whole derivation argument pipeline
+          # into the fixpoint path of `public`.
+          inherit (stdenv.buildPlatform) system;
+          meta = checkMeta.commonMeta {
+            inherit (this) validity pos;
+            attrs = checkedAttrs;
+            references =
+              this.drvAttrs.nativeBuildInputs or [ ]
+              ++ this.drvAttrs.buildInputs or [ ]
+              ++ this.drvAttrs.propagatedNativeBuildInputs or [ ]
+              ++ this.drvAttrs.propagatedBuildInputs or [ ];
+          };
+        }
+        // rec {
+          outPath =
+            assert this.validity.handled;
+            this.drvOutAttrs.${outputName};
+          outputName = lib.head this.drvAttrs.outputs;
+          drvPath =
+            assert this.validity.handled;
+            this.drvOutAttrs.drvPath;
+        }
+        // outputs;
+    };
+
   layers.withDeps =
     f: externalArgs: this: old:
     let
@@ -207,7 +458,23 @@ let
       let
         baseLayer' =
           x:
-          baseLayer x
+          let
+            base = baseLayer x;
+            # Rewire externalDeps on the outer encapsulate fixpoint.
+            overrideExternalDeps =
+              f:
+              this.extend (
+                this: old: {
+                  externalDeps = old.externalDeps // f old.externalDeps;
+                }
+              );
+            overrideLayers =
+              f:
+              overrideExternalDeps (old: {
+                layers = old.layers // f old.layers;
+              });
+          in
+          base
           // {
             /**
               Extend the package layers with the given function.
@@ -219,6 +486,15 @@ let
                   userLayer = lib.composeExtensions old.userLayer f;
                 }
               );
+            inherit overrideExternalDeps overrideLayers;
+            # Re-export the `overrideExternalDeps` / `overrideLayers`
+            # sugar on `public`. Defined here rather than in `baseLayer`
+            # because their implementations need closure access to the
+            # outer encapsulate fixpoint (`this.externalDeps`), which is
+            # only reachable from `baseLayer'`.
+            public = base.public // {
+              inherit overrideExternalDeps overrideLayers;
+            };
           };
       in
       # The root of the mkPackage fixpoint is responsible for managing the deps,
@@ -252,10 +528,76 @@ let
       }
     );
   mkPackage = mkPackageWith { };
+
+  /**
+    Sugar for separating a package function from its default dependency
+    choices. Instead of writing
+
+        { mkPackage }:
+        mkPackage ({ stdenv, postgresql_14, ... }: [
+          (this: old: { stdenvArgs.buildInputs = [ postgresql_14 ]; ... })
+        ])
+
+    and baking in the version choice inline (where it isn't stable across
+    package sets and can't be overridden without renaming), write
+
+        { mkPackageWithDefaults }:
+        mkPackageWithDefaults {
+          defaults = { postgresql_14, ... }: { postgresql = postgresql_14; };
+          function = { stdenv, postgresql, ... }: [
+            (this: old: { stdenvArgs.buildInputs = [ postgresql ]; ... })
+          ];
+        }
+
+    The package function now references the stable identifier
+    `postgresql`, and the default choice of which concrete package
+    backs it is cleanly separated into `defaults`. Both `.override`
+    and `.overrideAttrs` work as expected: overriding `postgresql`
+    flows through `this.deps` on top of the seeded default.
+
+    Implementation: a small seed layer runs before the user's layers
+    and merges the resolved defaults into `this.deps`. The user's
+    function arg lookup for `postgresql` then finds the seeded value
+    via the normal `externalArgs.${name} or this.deps.${name}`
+    fallback in `layers.withDeps`, with `.override` layers on top.
+  */
+  mkPackageWithDefaults =
+    {
+      function,
+      defaults ? null,
+    }:
+    let
+      fnFargs = lib.functionArgs function;
+      defFargs = if defaults == null then { } else lib.functionArgs defaults;
+      # Union of both sets of function args, all marked as optional
+      # (has default = true) so the spy inside `layers.withDeps` can
+      # resolve them through callPackage even when the ambient package
+      # set doesn't actually contain a `postgresql` / `boost` / etc.
+      allFargs = lib.mapAttrs (_: _: true) (defFargs // fnFargs);
+      wrapper =
+        args:
+        let
+          resolvedDefaults =
+            if defaults == null then
+              { }
+            else
+              defaults (builtins.intersectAttrs defFargs args);
+          userResult = function (builtins.intersectAttrs fnFargs args);
+          userLayers = if lib.isList userResult then userResult else [ userResult ];
+        in
+        [
+          (_this: old: {
+            deps = (old.deps or { }) // resolvedDefaults;
+          })
+        ]
+        ++ userLayers;
+    in
+    mkPackage (lib.setFunctionArgs wrapper allFargs);
 in
 {
   inherit
     layers
     mkPackage
+    mkPackageWithDefaults
     ;
 }
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 63e8e2b32aae..ebc266ce64ee 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -191,6 +191,10 @@ in
 
   overriding = callPackage ./overriding.nix { };
 
+  mk-package-override-layers = callPackage ./mk-package-override-layers.nix { };
+
+  mk-package-with-defaults = callPackage ./mk-package-with-defaults.nix { };
+
   texlive = recurseIntoAttrs (callPackage ./texlive { });
 
   # TODO: Temporarily disabled recursion so we can see the performance comparison in the PR,
diff --git a/pkgs/test/mk-package-override-layers.nix b/pkgs/test/mk-package-override-layers.nix
new file mode 100644
index 000000000000..5c8eceb1d07e
--- /dev/null
+++ b/pkgs/test/mk-package-override-layers.nix
@@ -0,0 +1,137 @@
+/**
+  Regression test for `mkPackage`'s `overrideLayers` / `overrideExternalDeps`
+  sugar.
+
+  `layers` is kept outside the regular `deps` fixpoint so layer code
+  (which manipulates the same fixpoint) can't override its own
+  implementation. A separate path via `overrideExternalDeps`, or the
+  shorter `overrideLayers` sugar, exposes that ability to end users
+  who need to swap a layer implementation in or out.
+
+  The test builds a package whose layer list ends with `layers.noop`,
+  then replaces `noop` with a layer that appends an environment
+  variable. The drvPath must change to reflect the injected env var.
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
+  basePackage = pkgs.mkPackage (
+    { layers, stdenv, ... }:
+    [
+      (layers.derivation { inherit stdenv; })
+      (this: old: {
+        name = "overridelayers-test";
+        version = "0.1";
+        meta = {
+          description = "overrideLayers regression";
+          platforms = lib.platforms.all;
+        };
+        stdenvArgs = {
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+        };
+      })
+      layers.noop
+    ]
+  );
+
+  overriddenPackage = basePackage.overrideLayers (old: {
+    noop = _this: old_: {
+      stdenvArgs = old_.stdenvArgs // {
+        NIX_OVERLAY_MARKER = "hit";
+      };
+    };
+  });
+
+  overriddenViaExternalDeps = basePackage.overrideExternalDeps (old: {
+    layers = old.layers // {
+      noop = _this: old_: {
+        stdenvArgs = old_.stdenvArgs // {
+          NIX_OVERLAY_MARKER = "hit";
+        };
+      };
+    };
+  });
+
+  tests = {
+    test-base-has-overrideLayers = {
+      expr = basePackage ? overrideLayers;
+      expected = true;
+    };
+    test-base-has-overrideExternalDeps = {
+      expr = basePackage ? overrideExternalDeps;
+      expected = true;
+    };
+    test-overrideLayers-changes-drvPath = {
+      expr = overriddenPackage.drvPath != basePackage.drvPath;
+      expected = true;
+    };
+    test-overrideLayers-equivalent-to-overrideExternalDeps = {
+      expr = overriddenPackage.drvPath == overriddenViaExternalDeps.drvPath;
+      expected = true;
+    };
+
+    # baseLayer used to dereference `this.meta` unconditionally. Packages
+    # that omit `meta` should evaluate cleanly: meta defaults to `{ }`
+    # in baseLayer and the drvAttrs-dependent enrichment happens in
+    # layers.derivation.
+    test-no-meta-does-not-crash = {
+      expr =
+        (pkgs.mkPackage (
+          { layers, stdenv, ... }:
+          [
+            (layers.derivation { inherit stdenv; })
+            (this: old: {
+              name = "no-meta-test";
+              version = "0.1";
+              stdenvArgs = {
+                inherit src;
+                dontUnpack = true;
+                installPhase = "mkdir -p $out";
+              };
+            })
+          ]
+        )).name;
+      expected = "no-meta-test";
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  name = "test-mk-package-override-layers";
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
+      echo "ERROR: tests.mk-package-override-layers: Encountering failed tests."
+      for testName in "''${!testResults[@]}"; do
+        if [[ -z "''${testResults[$testName]}" ]]; then
+          echo "- $testName"
+        fi
+      done
+      echo "To inspect the expected and actual result,"
+      echo '  evaluate `tests.mk-package-override-layers.passthru.tests.''${testName}`.'
+    } >&2
+    exit 1
+  '';
+})
diff --git a/pkgs/test/mk-package-with-defaults.nix b/pkgs/test/mk-package-with-defaults.nix
new file mode 100644
index 000000000000..a4ba279b0e1a
--- /dev/null
+++ b/pkgs/test/mk-package-with-defaults.nix
@@ -0,0 +1,169 @@
+/**
+  Regression test for `mkPackageWithDefaults`.
+
+  The sugar lets package authors write
+
+      mkPackageWithDefaults {
+        defaults = { postgresql_14, ... }: { postgresql = postgresql_14; };
+        function = { stdenv, postgresql, ... }: [ ... ];
+      }
+
+  and have the package function reference the stable identifier
+  `postgresql`, decoupling the default-version choice from the function
+  itself and keeping it cleanly separable.
+
+  The tests check three things:
+
+  - a `defaults`-less call is a drop-in replacement for `mkPackage`
+  - a stable identifier seeded via `defaults` is resolved at evaluation
+    time (without the name being present in the ambient package set)
+  - overriding the stable identifier via `.override` flows through the
+    seed layer onto `this.deps`, producing a different drvPath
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
+  plain = pkgs.mkPackageWithDefaults {
+    function =
+      {
+        layers,
+        stdenv,
+        ...
+      }:
+      [
+        (layers.derivation { inherit stdenv; })
+        (this: old: {
+          name = "mpwd-plain";
+          version = "0.1";
+          meta = {
+            description = "mkPackageWithDefaults plain";
+            platforms = lib.platforms.all;
+          };
+          stdenvArgs = {
+            inherit src;
+            dontUnpack = true;
+            installPhase = "mkdir -p $out";
+          };
+        })
+      ];
+  };
+
+  # Equivalent plain mkPackage for drvPath comparison.
+  plainViaMkPackage = pkgs.mkPackage (
+    { layers, stdenv, ... }:
+    [
+      (layers.derivation { inherit stdenv; })
+      (this: old: {
+        name = "mpwd-plain";
+        version = "0.1";
+        meta = {
+          description = "mkPackageWithDefaults plain";
+          platforms = lib.platforms.all;
+        };
+        stdenvArgs = {
+          inherit src;
+          dontUnpack = true;
+          installPhase = "mkdir -p $out";
+        };
+      })
+    ]
+  );
+
+  # Stable-identifier form: `stableBoost` is not a nixpkgs attribute but
+  # is seeded from the defaults. The function references it by its
+  # stable name, so version bumps of the actual backing package only
+  # touch the `defaults` line.
+  withDefaults = pkgs.mkPackageWithDefaults {
+    defaults =
+      { boost, ... }:
+      {
+        stableBoost = boost;
+      };
+    function =
+      {
+        layers,
+        stdenv,
+        stableBoost,
+        ...
+      }:
+      [
+        (layers.derivation { inherit stdenv; })
+        (this: old: {
+          name = "mpwd-defaults";
+          version = "0.1";
+          meta = {
+            description = "mkPackageWithDefaults with seeded defaults";
+            platforms = lib.platforms.all;
+          };
+          stdenvArgs = {
+            inherit src;
+            dontUnpack = true;
+            installPhase = "mkdir -p $out";
+            buildInputs = [ stableBoost ];
+          };
+        })
+      ];
+  };
+
+  overridden = withDefaults.override (old: {
+    stableBoost = pkgs.hello;
+  });
+
+  tests = {
+    test-plain-drvPath-matches-mkPackage = {
+      expr = plain.drvPath;
+      expected = plainViaMkPackage.drvPath;
+    };
+
+    test-defaults-seeded-stable-identifier-resolves = {
+      # If the seed layer doesn't work, evaluating this would throw
+      # `Dependency stableBoost went missing ...`, so just eval-forcing
+      # the drvPath is the test.
+      expr = lib.isString withDefaults.drvPath;
+      expected = true;
+    };
+
+    test-override-stable-identifier-changes-drvPath = {
+      expr = overridden.drvPath != withDefaults.drvPath;
+      expected = true;
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  name = "test-mk-package-with-defaults";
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
+      echo "ERROR: tests.mk-package-with-defaults: Encountering failed tests."
+      for testName in "''${!testResults[@]}"; do
+        if [[ -z "''${testResults[$testName]}" ]]; then
+          echo "- $testName"
+        fi
+      done
+      echo "To inspect the expected and actual result,"
+      echo '  evaluate `tests.mk-package-with-defaults.passthru.tests.''${testName}`.'
+    } >&2
+    exit 1
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bacbc9fa6f9a..6356ff0ae47a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -172,8 +172,10 @@ with pkgs;
   inherit (import ../build-support/package/make-package.nix { inherit callPackage config lib stdenv; })
     layers
     mkPackage
+    mkPackageWithDefaults
     ;
 
+
   ### Nixpkgs maintainer tools
 
   nix-generate-from-cpan = callPackage ../../maintainers/scripts/nix-generate-from-cpan.nix { };
