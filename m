From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] mkDerivationAsPackage: expose inputDerivation and `all`
Date: Sat, 11 Apr 2026 15:42:15 +0000
Message-ID: <509008.patch.b7bef0c4987b@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/b7bef0c4987b4e4d871763d005d1ef311775fe0b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bring `layers.stdenvMkDerivation`'s public surface closer to
`stdenv.mkDerivation`'s by adding two attributes that consumers
(notably `nix-build shell.nix -A inputDerivation`) routinely
reach for:

- `inputDerivation`: a derivation that always builds successfully
  and whose runtime dependencies are the original package's
  build-time deps. Upstream `make-derivation.nix` had a 40-line
  inline block computing this (which stripped fixed-output-related
  attrs and output checks, replaced the builder with a trivial
  `declare -p > $out` script, etc.). Factor the whole block into a
  shared `mkInputDerivation { derivationArg, stdenvShell }` helper in
  `mk-derivation-extras.nix`, along with the sibling
  `fixedOutputRelatedAttrs` / `outputCheckAttrs` constants. Both
  upstream and `layers.stdenvMkDerivation` now call the helper and
  produce bit-identical inputDerivations
  (`bash.inputDerivation.drvPath` unchanged across the refactor).

- `all`: the list of per-output attrsets that
  `lib.customisation.extendDerivation` already builds for legacy
  mkDerivation. Matches its semantics, including preserving the
  declaration order of `outputs = [ ... ]` (not alphabetical by
  key), so `map (o: o.outputName) pkg.all` round-trips the user's
  original `outputs` list.

Add regression tests covering:

  - plain inputDerivation drvPath parity between legacy and shim
  - fixed-output inputDerivation drvPath parity (and that the
    resulting inputDerivation is *not* itself fixed-output)
  - `.all` length parity
  - `.all` preserves declaration order

`bash` / `coreutils` / `hello` / `netlify-cli` drvPaths all
unchanged.
---
 .../lib/mk-derivation-extras.nix              | 133 ++++++++++++++++--
 pkgs/build-support/package/make-package.nix   |  60 ++++++--
 pkgs/stdenv/generic/make-derivation.nix       |  87 +++---------
 pkgs/test/mk-derivation-as-package.nix        |  64 ++++++++-
 4 files changed, 241 insertions(+), 103 deletions(-)

diff --git a/pkgs/build-support/lib/mk-derivation-extras.nix b/pkgs/build-support/lib/mk-derivation-extras.nix
index d857e250ac58..3848662e151f 100644
--- a/pkgs/build-support/lib/mk-derivation-extras.nix
+++ b/pkgs/build-support/lib/mk-derivation-extras.nix
@@ -1,14 +1,31 @@
 /**
-  Helpers for the three `stdenv.mkDerivation` semantics that live
-  *outside* `makeDerivationArgument` -- re-exported from the cross-aware
-  cmake / meson helpers, plus a tiny `envWithMainProgram` that bakes
-  `meta.mainProgram` into `NIX_MAIN_PROGRAM`.
+  Shared helpers for the `stdenv.mkDerivation` semantics that live
+  *outside* `makeDerivationArgument`:
 
-  Shared between `pkgs/stdenv/generic/make-derivation.nix` (the legacy
-  `stdenv.mkDerivation` code path) and
+    - `envWithMainProgram` -- overlay `NIX_MAIN_PROGRAM` from
+      `meta.mainProgram` onto the user-supplied `env` attrset
+    - `validateEnv` -- assert the overlaid env is an attrset of
+      scalars/derivations, doesn't collide with derivation-arg keys,
+      etc.
+    - `processDerivationArgs` -- the full pipeline wiring
+      `envWithMainProgram`, `validateEnv`, `makeCMakeFlags`,
+      `makeMesonFlags`, and the `__structuredAttrs` `env`-nesting
+      dance into a single call that both `make-derivation.nix` and
+      `layers.stdenvMkDerivation` delegate to.
+    - `mkInputDerivation` -- the build-time-deps-only passthru used
+      by `nix-build shell.nix -A inputDerivation`, stripped of
+      fixed-output and output-check attrs so it always builds.
+    - `fixedOutputRelatedAttrs` / `outputCheckAttrs` -- the constant
+      lists of keys `mkInputDerivation` strips.
+    - `makeCMakeFlags` / `makeMesonFlags` -- re-exported from the
+      cross-aware helpers in `cmake.nix` / `meson.nix` so callers
+      only import this one file.
+
+  Shared between `pkgs/stdenv/generic/make-derivation.nix` (the
+  legacy `stdenv.mkDerivation` code path) and
   `pkgs/build-support/package/make-package.nix`'s
-  `layers.stdenvMkDerivation`, so both entry points compute the same
-  thing from the same source instead of duplicating the logic.
+  `layers.stdenvMkDerivation`, so both entry points compute the
+  same thing from the same source instead of duplicating the logic.
 */
 { lib, stdenv }:
 
@@ -24,9 +41,10 @@ rec {
     return the effective env attrset with `NIX_MAIN_PROGRAM` overlaid
     from `meta.mainProgram` (if set).
 
-    Both `stdenv.mkDerivation`'s internal `env'` and
-    `layers.stdenvMkDerivation`'s `envAttrs` are exactly this
-    computation.
+    Called from `processDerivationArgs` below (and via that indirection
+    from both `stdenv.mkDerivation` and `layers.stdenvMkDerivation`),
+    and also exposed directly so callers that don't want the rest of
+    the processing pipeline can compute just the overlay.
   */
   envWithMainProgram =
     {
@@ -72,7 +90,9 @@ rec {
       prettyPrint = lib.generators.toPretty { };
       makeError =
         name:
-        "  - ${name}: in `env`: ${prettyPrint overlaidEnv.${name}}; in derivation arguments: ${prettyPrint derivationArgs.${name}}";
+        "  - ${name}: in `env`: ${prettyPrint overlaidEnv.${name}}; in derivation arguments: ${
+            prettyPrint derivationArgs.${name}
+          }";
       errors = lib.concatMapStringsSep "\n" makeError overlappingNames;
     in
     assert lib.assertMsg (lib.isAttrs env && !lib.isDerivation env)
@@ -86,6 +106,95 @@ rec {
       v
     ) overlaidEnv;
 
+  /**
+    Derivation-arg keys that make a derivation fixed-output. Stripped
+    from `derivationArg` when computing `inputDerivation`, since the
+    inputDerivation intentionally is *not* fixed-output.
+  */
+  fixedOutputRelatedAttrs = [
+    "outputHashAlgo"
+    "outputHash"
+    "outputHashMode"
+  ];
+
+  /**
+    Derivation-arg keys that describe runtime output checks. Stripped
+    from `derivationArg` when computing `inputDerivation`, since the
+    inputDerivation produces the *inputs*, so restrictions that were
+    meant for the outputs no longer serve a purpose.
+  */
+  outputCheckAttrs = [
+    "allowedReferences"
+    "allowedRequisites"
+    "disallowedReferences"
+    "disallowedRequisites"
+    "outputChecks"
+  ];
+
+  /**
+    Build an `inputDerivation` passthru: a derivation that always
+    builds successfully and whose runtime dependencies are the
+    original derivation's *build-time* dependencies. Used by
+    e.g. `nix-build shell.nix -A inputDerivation` to pre-fetch
+    everything needed to enter a `nix-shell` without actually
+    building the package.
+
+    Takes:
+
+      - `derivationArg`: the pre-merge (without `checkedEnv`)
+        derivation-arg attrset as returned by
+        `processDerivationArgs`
+      - `stdenvShell`: the shell the inputDerivation builder runs
+        under, typically `stdenv.shell`
+
+    Returns a plain derivation (not a package attrset).
+  */
+  mkInputDerivation =
+    {
+      derivationArg,
+      stdenvShell,
+    }:
+    derivation (
+      (builtins.removeAttrs derivationArg (fixedOutputRelatedAttrs ++ outputCheckAttrs))
+      // {
+        # Add a name in case the original drv didn't have one
+        name = "inputDerivation" + lib.optionalString (derivationArg ? name) "-${derivationArg.name}";
+        # This always only has one output
+        outputs = [ "out" ];
+        # This doesn't require any system features even if the
+        # original derivation did.
+        requiredSystemFeatures = [ ];
+
+        # Propagate the original builder and arguments, since we
+        # override them and they might contain references to build
+        # inputs
+        _derivation_original_builder = derivationArg.builder;
+        _derivation_original_args = derivationArg.args;
+
+        builder = stdenvShell;
+        # The builtin `declare -p` dumps all bash and environment
+        # variables, which is where all build input references end up
+        # (e.g. $PATH for binaries). By writing this to $out, Nix can
+        # find and register them as runtime dependencies (since Nix
+        # greps for store paths through $out to find them). Using
+        # placeholder for $out works with and without
+        # structuredAttrs. This build script does not use setup.sh or
+        # stdenv, to keep the env most pristine.
+        args = [
+          "-c"
+          ''
+            out="${builtins.placeholder "out"}"
+            if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
+            declare -p > $out
+            for var in $passAsFile; do
+                pathVar="''${var}Path"
+                printf "%s" "$(< "''${!pathVar}")" >> $out
+            done
+          ''
+        ];
+      }
+    );
+
   /**
     The full "process a stdenv.mkDerivation attrset into a ready-to-
     call `derivation` argument set" pipeline: env extraction with
diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 7f74b19d8cbc..ef994880e23d 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -149,10 +149,21 @@ let
 
         inherit (this) help name;
 
+        # Match `lib.customisation.makeOverridable`'s `.override`,
+        # which accepts both the function form `pkg.override (old: {
+        # ... })` and the legacy attrset form
+        # `pkg.override { ... }`. Many existing nixpkgs callers
+        # (e.g. `pkgs/test/cc-wrapper/hardening.nix`) rely on the
+        # attrset shape, and refusing it would force every such call
+        # site to be ported when a package becomes mkPackage-based.
         override =
-          f:
+          fOrAttrs:
           this.extend (
-            this: old: {
+            this: old:
+            let
+              f = if lib.isFunction fOrAttrs then fOrAttrs else (_: fOrAttrs);
+            in
+            {
               deps = old.deps // f old.deps;
             }
           );
@@ -190,7 +201,9 @@ let
       # checkMeta's view of the package: raw derivation args plus
       # whatever `meta` the package set. Shared by both `validity`
       # and the enriched `public.meta` below.
-      checkedAttrs = this.drvAttrs // { inherit (this) meta; };
+      checkedAttrs = this.drvAttrs // {
+        inherit (this) meta;
+      };
     in
     {
       # Moved out of `baseLayer`: both `validity` and the commonMeta
@@ -276,11 +289,12 @@ let
     let
       inherit (import ../lib/mk-derivation-extras.nix { inherit lib stdenv; })
         processDerivationArgs
+        mkInputDerivation
         ;
     in
     this: old:
     let
-      outputs = lib.genAttrs (this.drvAttrs.outputs) (
+      perOutput = lib.genAttrs (this.drvAttrs.outputs) (
         outputName:
         this.public
         // {
@@ -307,13 +321,19 @@ let
             inherit (this) name;
           };
 
-      inherit (processDerivationArgs {
-        stdenvArgs = nameArgs // this.stdenvArgs;
-        inherit (this) meta;
-        inherit (stdenv) makeDerivationArgument;
-      }) derivationArg checkedEnv;
+      inherit
+        (processDerivationArgs {
+          stdenvArgs = nameArgs // this.stdenvArgs;
+          inherit (this) meta;
+          inherit (stdenv) makeDerivationArgument;
+        })
+        derivationArg
+        checkedEnv
+        ;
 
-      checkedAttrs = this.drvAttrs // { inherit (this) meta; };
+      checkedAttrs = this.drvAttrs // {
+        inherit (this) meta;
+      };
     in
     {
       validity = checkMeta.assertValidity {
@@ -364,6 +384,14 @@ let
               ++ this.drvAttrs.propagatedNativeBuildInputs or [ ]
               ++ this.drvAttrs.propagatedBuildInputs or [ ];
           };
+          # Build-time-dependency-only derivation, matching the same
+          # passthru on `stdenv.mkDerivation`. Useful for e.g.
+          # `nix-build shell.nix -A inputDerivation` to fetch everything
+          # needed to enter a nix-shell without building the package.
+          inputDerivation = mkInputDerivation {
+            inherit derivationArg;
+            stdenvShell = stdenv.shell;
+          };
         }
         // rec {
           outPath =
@@ -377,8 +405,13 @@ let
           # that iterate `pkg.outputs` see the same list in both
           # forms.
           inherit (this.drvAttrs) outputs;
+          # The `all` list of per-output attrsets, as
+          # `lib.customisation.extendDerivation` would produce it.
+          # Iterate `this.drvAttrs.outputs` (not `lib.attrValues perOutput`)
+          # to preserve declaration order, matching upstream.
+          all = map (name: perOutput.${name}) this.drvAttrs.outputs;
         }
-        // outputs;
+        // perOutput;
     };
 
   /**
@@ -568,10 +601,7 @@ let
         args:
         let
           resolvedDefaults =
-            if defaults == null then
-              { }
-            else
-              defaults (builtins.intersectAttrs defFargs args);
+            if defaults == null then { } else defaults (builtins.intersectAttrs defFargs args);
           userResult = function (builtins.intersectAttrs fnFargs args);
           userLayers = if lib.isList userResult then userResult else [ userResult ];
         in
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 855f58f74084..f7519ecad674 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -47,13 +47,16 @@ let
     zipAttrsWith
     ;
 
-  mkDerivationExtras = import ../../build-support/lib/mk-derivation-extras.nix { inherit lib stdenv; };
+  mkDerivationExtras = import ../../build-support/lib/mk-derivation-extras.nix {
+    inherit lib stdenv;
+  };
   inherit (mkDerivationExtras)
     makeCMakeFlags
     makeMesonFlags
     envWithMainProgram
     validateEnv
     processDerivationArgs
+    mkInputDerivation
     ;
 
   /**
@@ -826,14 +829,18 @@ let
       );
 
     let
-      inherit (processDerivationArgs {
-        stdenvArgs = removeAttrs attrs [
-          "meta"
-          "passthru"
-          "pos"
-        ];
-        inherit meta makeDerivationArgument;
-      }) derivationArg checkedEnv;
+      inherit
+        (processDerivationArgs {
+          stdenvArgs = removeAttrs attrs [
+            "meta"
+            "passthru"
+            "pos"
+          ];
+          inherit meta makeDerivationArgument;
+        })
+        derivationArg
+        checkedEnv
+        ;
 
       meta = checkMeta.commonMeta {
         inherit validity attrs pos;
@@ -845,27 +852,6 @@ let
       };
       validity = checkMeta.assertValidity { inherit meta attrs; };
 
-      # Fixed-output derivations may not reference other paths, which means that
-      # for a fixed-output derivation, the corresponding inputDerivation should
-      # *not* be fixed-output. To achieve this we simply delete the attributes that
-      # would make it fixed-output.
-      fixedOutputRelatedAttrs = [
-        "outputHashAlgo"
-        "outputHash"
-        "outputHashMode"
-      ];
-
-      # inputDerivation produces the inputs; not the outputs, so any
-      # restrictions on what used to be the outputs don't serve a purpose
-      # anymore.
-      outputCheckAttrs = [
-        "allowedReferences"
-        "allowedRequisites"
-        "disallowedReferences"
-        "disallowedRequisites"
-        "outputChecks"
-      ];
-
     in
 
     extendDerivation validity.handled (
@@ -875,46 +861,7 @@ let
         # This allows easy building and distributing of all derivations
         # needed to enter a nix-shell with
         #   nix-build shell.nix -A inputDerivation
-        inputDerivation = derivation (
-          removeAttrs derivationArg (fixedOutputRelatedAttrs ++ outputCheckAttrs)
-          // {
-            # Add a name in case the original drv didn't have one
-            name = "inputDerivation" + lib.optionalString (derivationArg ? name) "-${derivationArg.name}";
-            # This always only has one output
-            outputs = [ "out" ];
-            # This doesn’t require any system features even if the original
-            # derivation did.
-            requiredSystemFeatures = [ ];
-
-            # Propagate the original builder and arguments, since we override
-            # them and they might contain references to build inputs
-            _derivation_original_builder = derivationArg.builder;
-            _derivation_original_args = derivationArg.args;
-
-            builder = stdenvShell;
-            # The builtin `declare -p` dumps all bash and environment variables,
-            # which is where all build input references end up (e.g. $PATH for
-            # binaries). By writing this to $out, Nix can find and register
-            # them as runtime dependencies (since Nix greps for store paths
-            # through $out to find them). Using placeholder for $out works with
-            # and without structuredAttrs.
-            # This build script does not use setup.sh or stdenv, to keep
-            # the env most pristine. This gives us a very bare bones env,
-            # hence the extra/duplicated compatibility logic and "pure bash" style.
-            args = [
-              "-c"
-              ''
-                out="${placeholder "out"}"
-                if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
-                declare -p > $out
-                for var in $passAsFile; do
-                    pathVar="''${var}Path"
-                    printf "%s" "$(< "''${!pathVar}")" >> $out
-                done
-              ''
-            ];
-          }
-        );
+        inputDerivation = mkInputDerivation { inherit derivationArg stdenvShell; };
 
         inherit passthru overrideAttrs;
         inherit meta;
diff --git a/pkgs/test/mk-derivation-as-package.nix b/pkgs/test/mk-derivation-as-package.nix
index f03668d930db..e900e490e1be 100644
--- a/pkgs/test/mk-derivation-as-package.nix
+++ b/pkgs/test/mk-derivation-as-package.nix
@@ -160,7 +160,11 @@ let
           pname = "compat-mo";
           version = "1.0";
           inherit src;
-          outputs = [ "out" "dev" "man" ];
+          outputs = [
+            "out"
+            "dev"
+            "man"
+          ];
           dontUnpack = true;
           installPhase = "mkdir -p $out $dev $man";
         };
@@ -189,7 +193,12 @@ let
         a = mkDerivationAsPackage stdenv args;
         b = stdenv.mkDerivation args;
 
-        plainOverride = { buildInputs = [ pkgs.zlib pkgs.openssl ]; };
+        plainOverride = {
+          buildInputs = [
+            pkgs.zlib
+            pkgs.openssl
+          ];
+        };
         oneArg = old: { buildInputs = old.buildInputs ++ [ pkgs.openssl ]; };
         twoArg = final: prev: { buildInputs = prev.buildInputs ++ [ pkgs.openssl ]; };
       in
@@ -222,7 +231,9 @@ let
           inherit src;
           dontUnpack = true;
           installPhase = "mkdir -p $out";
-          env = { name = "whoops"; };
+          env = {
+            name = "whoops";
+          };
         }).drvPath
       );
       b = builtins.tryEval (
@@ -231,7 +242,9 @@ let
           inherit src;
           dontUnpack = true;
           installPhase = "mkdir -p $out";
-          env = { name = "whoops"; };
+          env = {
+            name = "whoops";
+          };
         }).drvPath
       );
     };
@@ -243,7 +256,12 @@ let
           inherit src;
           dontUnpack = true;
           installPhase = "mkdir -p $out";
-          env = { FOO = [ "a" "b" ]; };
+          env = {
+            FOO = [
+              "a"
+              "b"
+            ];
+          };
         }).drvPath
       );
       b = builtins.tryEval (
@@ -252,7 +270,12 @@ let
           inherit src;
           dontUnpack = true;
           installPhase = "mkdir -p $out";
-          env = { FOO = [ "a" "b" ]; };
+          env = {
+            FOO = [
+              "a"
+              "b"
+            ];
+          };
         }).drvPath
       );
     };
@@ -352,6 +375,35 @@ let
       expr = pairs.multiOutput.a.man.drvPath;
       expected = pairs.multiOutput.b.man.drvPath;
     };
+    # `.all` is the list of per-output attrsets, matching what
+    # `lib.customisation.extendDerivation` produces for the legacy path.
+    test-multiOutput-all-length = {
+      expr = builtins.length pairs.multiOutput.a.all;
+      expected = builtins.length pairs.multiOutput.b.all;
+    };
+    test-multiOutput-all-outputNames = {
+      expr = map (o: o.outputName) pairs.multiOutput.a.all;
+      expected = map (o: o.outputName) pairs.multiOutput.b.all;
+    };
+
+    # `inputDerivation` is a build-time-deps-only derivation, meant for
+    # `nix-build shell.nix -A inputDerivation`. Upstream's version and
+    # the layer's version are generated by the same shared helper and
+    # must produce bit-identical drvPaths, both for simple single-output
+    # packages and for fixed-output ones (where fixed-output attrs
+    # get stripped so the inputDerivation is not itself fixed-output).
+    test-inputDerivation-plain-drvPath = {
+      expr = pairs.plain.a.inputDerivation.drvPath;
+      expected = pairs.plain.b.inputDerivation.drvPath;
+    };
+    test-inputDerivation-fixedOutput-drvPath = {
+      expr = pairs.fixedOutput.a.inputDerivation.drvPath;
+      expected = pairs.fixedOutput.b.inputDerivation.drvPath;
+    };
+    test-inputDerivation-fixedOutput-not-itself-fixed = {
+      expr = pairs.fixedOutput.a.inputDerivation ? outputHash;
+      expected = false;
+    };
 
     test-overrideAttrs-plain-drvPath = {
       expr = pairs.overrideAttrs.plain.a.drvPath;
