From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.mkPackageVariants: init with tests
Date: Wed, 04 Mar 2026 17:17:07 +0000
Message-ID: <496617.patch.48d87fd901cc@nixpkgs.nixlore.dev>
In-Reply-To: <496617@nixpkgs.nixlore.dev>
References: <496617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496617/commits/48d87fd901cc433d7ab8260286d2098698105f66
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `lib.mkPackageVariants`, a utility for managing multiple variants
(versions or feature variants) of a single package with a shared
generic builder.

The function is curried in three stages:
1. Scope args (callPackage, allowAliases) — pre-bound in splice.nix
2. Override args — captured via @args, forwarded to the generic builder
3. Package config — variant selection, paths, aliases

The generic builder follows a curried pattern:
  variantArgs -> packageArgs -> derivation-attrs

Each variant's passthru includes references to all other variants,
enabling access patterns like `pkg.v1_1`, `pkg.v3`, etc.
---
 lib/customisation.nix       | 244 ++++++++++++++++++++
 lib/default.nix             |   1 +
 lib/tests/customisation.nix | 430 ++++++++++++++++++++++++++++++++++++
 lib/tests/test-with-nix.nix |   3 +
 pkgs/top-level/splice.nix   |  10 +-
 pkgs/top-level/stage.nix    |   2 +-
 6 files changed, 688 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/customisation.nix

diff --git a/lib/customisation.nix b/lib/customisation.nix
index ce00e364ba76..e489ecc88a43 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -1050,4 +1050,248 @@ rec {
       hostTarget = f hostTarget;
       targetTarget = f targetTarget;
     };
+
+  /**
+    Create a package with multiple variants (versions) managed uniformly.
+
+    `mkPackageVariants` standardizes the pattern of maintaining multiple versions
+    of a single package (e.g., openssl 1.1/3.0/3.6). It takes variant metadata,
+    a generic builder, and produces a default derivation with all variants
+    accessible via passthru attributes.
+
+    The generic builder follows a curried pattern: it first receives variant-specific
+    arguments (version, hash, patches, plus helper functions like `packageOlder`,
+    `packageAtLeast`, and `packageBetween`), then package arguments (resolved by
+    `callPackage`), and returns derivation attributes.
+
+    Each variant's passthru includes references to all other variants, enabling
+    access patterns like `pkg.v1_1`, `pkg.v3`, etc. A `pkg.variants` attribute
+    set is also available, containing all built variants as an attrset.
+    Additionally, each variant exposes `pkg.variantArgs` in passthru, containing
+    the variant's version, hash, and all helper functions.
+
+    The builder's own passthru (e.g., tests) is preserved and merged with
+    the variant passthru injected by `mkPackageVariants`. The builder's passthru
+    has the lowest priority — variant passthru (other variants, `variantArgs`)
+    is merged on top of it.
+
+    This function is curried in three stages:
+
+    1. Scope arguments (`callPackage`, `allowAliases`) — typically pre-bound in
+       the package scope (see `pkgs.mkPackageVariants` in `splice.nix`).
+
+    2. Override arguments (`outerArgs`) — captured via `@args` in the package's
+       `default.nix`. Infrastructure args (`mkPackageVariants`, `override`, etc.)
+       are filtered out; the rest are forwarded to the generic builder via
+       `callPackage`, enabling `pkg.override { withZlib = true; }` to flow
+       through without per-package boilerplate.
+
+    3. Package configuration (`params`) — variant selection, paths, aliases.
+
+    # Inputs
+
+    `scopeArgs` (`AttrSet`)
+    : Pre-bound scope arguments. Typically provided by `splice.nix`:
+
+      `callPackage` (`Function`)
+      : The `callPackage` function from the package scope, used to resolve
+        both variant metadata and the generic builder's package arguments.
+
+      `allowAliases` (`Bool`)
+      : Whether to include deprecated alias variants.
+        Typically `config.allowAliases`.
+
+    `outerArgs` (`AttrSet`)
+    : The full `args` from the outer `callPackage`'d function (captured via
+      `{ mkPackageVariants, ... }@args`). Infrastructure args
+      (`mkPackageVariants` and `makeOverridable`-injected attrs) are filtered
+      out; the remaining args are forwarded to the generic builder via
+      `callPackage`. This enables `pkg.override { withZlib = true; }` to flow
+      through to the generic builder without per-package boilerplate.
+
+    Structured function argument (`params`):
+
+    `defaultVariant` (`AttrSet -> AttrSet`)
+    : A function that selects the default variant from the variants set.
+      Example: `p: p.v3_6`
+
+    `variants` (`AttrSet | Path | Function`)
+    : Variant metadata. An attribute set mapping variant names to their
+      configuration (must include at least `version`). Can be a path to
+      import or a function to be resolved via `callPackage`.
+      Each variant may also include an `overrideArgs` attrset that gets
+      forwarded to `callPackage` as override arguments, merged on top of
+      the global `outerArgs`. This is how feature variants (e.g., `oqs`,
+      `legacy`) can inject variant-specific dependencies.
+      Defaults to `variants.nix` in the caller's directory.
+
+    `genericBuilder` (`Path | Function`)
+    : The package expression. When given a path, it is imported. The expression
+      must be a curried function: `variantArgs -> packageArgs -> derivation-attrs`.
+      The first argument receives variant metadata plus helper functions
+      (`packageOlder`, `packageAtLeast`, `packageBetween`);
+      the second is resolved by `callPackage`.
+      Variant passthru (other variants, `variantArgs`) is automatically
+      injected by `mkPackageVariants` — the generic builder only needs to
+      set its own passthru (e.g., tests).
+      Defaults to `generic.nix` in the caller's directory.
+
+    :::{.note}
+    Auto-detection of `variants` and `genericBuilder` paths relies on
+    `builtins.unsafeGetAttrPos` to determine the caller's directory. If
+    source positions are unavailable (e.g., in `builtins.toFile` or
+    certain eval contexts), both `variants` and `genericBuilder` must be
+    provided explicitly.
+    :::
+
+    `aliases` (`AttrSet | Path | Function`)
+    : Optional deprecated variant names. When a function, receives
+      `{ lib, variants }` and should return an attribute set.
+
+    # Type
+
+    ```
+    mkPackageVariants :: {
+      callPackage :: (AttrSet -> a) -> AttrSet -> a,
+      allowAliases? :: Bool,
+    } -> AttrSet -> {
+      defaultVariant :: AttrSet -> AttrSet,
+      variants? :: AttrSet | Path | (AttrSet -> AttrSet),
+      genericBuilder? :: Path | (AttrSet -> AttrSet -> AttrSet),
+      aliases? :: AttrSet | Path | ({ lib, variants } -> AttrSet),
+    } -> Derivation
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.customisation.mkPackageVariants` usage example
+
+    ```nix
+    # variants.nix
+    {
+      v1 = { version = "1.0"; hash = "sha256-..."; };
+      v2 = { version = "2.0"; hash = "sha256-..."; };
+    }
+
+    # generic.nix — curried: variantArgs -> packageArgs -> derivation-attrs
+    # Variant passthru is injected automatically by mkPackageVariants.
+    { version, hash, packageOlder, packageAtLeast, ... }:
+    { lib, stdenv, fetchurl }:
+    stdenv.mkDerivation {
+      pname = "my-package";
+      inherit version;
+      src = fetchurl { url = "https://example.com/pkg-${version}.tar.gz"; inherit hash; };
+    }
+
+    # default.nix — variants.nix and generic.nix auto-detected in same directory
+    # mkPackageVariants is pre-bound in the package scope (splice.nix)
+    { mkPackageVariants, ... }@args:
+    mkPackageVariants args {
+      defaultVariant = p: p.v2;
+    }
+
+    # Result: default derivation (v2) with passthru.v1, passthru.v2,
+    # passthru.variants (attrset of all variants), passthru.variantArgs
+    # pkg.override { ... } flows through to the generic builder
+    ```
+    :::
+  */
+  mkPackageVariants =
+    {
+      callPackage,
+      allowAliases,
+    }:
+    outerArgs:
+    {
+      defaultVariant,
+      variants ? null,
+      genericBuilder ? null,
+      aliases ? _: { },
+    }@params:
+    assert isFunction defaultVariant;
+    let
+      # Detect the caller's directory from source position of `defaultVariant`.
+      # This allows `variants` and `genericBuilder` to default to files in the
+      # same directory as the caller without requiring an explicit path.
+      callerDir =
+        let
+          pos = builtins.unsafeGetAttrPos "defaultVariant" params;
+        in
+        if pos != null then
+          /. + dirOf pos.file
+        else
+          throw "mkPackageVariants: cannot determine caller directory; provide 'variants' and 'genericBuilder' explicitly";
+
+      variants' = if variants != null then variants else callerDir + "/variants.nix";
+      genericBuilder' = if genericBuilder != null then genericBuilder else callerDir + "/generic.nix";
+
+      importIfPath = x: if builtins.isPath x then import x else x;
+      callIfFunction = x: if builtins.isFunction x then callPackage x { } else x;
+
+      # Extract package-level override args from the outer callPackage scope.
+      # These are args like `providers`, `withZlib`, etc. that were passed via
+      # .override on the top-level package. Infrastructure args from callPackage
+      # and makeOverridable are filtered out.
+      overrideArgs = removeAttrs outerArgs [
+        "mkPackageVariants"
+        "override"
+        "overrideDerivation"
+        "overrideAttrs"
+      ];
+
+      variantsRaw = callIfFunction (importIfPath variants');
+      aliasesExpr = importIfPath aliases;
+      # Do not use callPackage as the genericExpr should get called from package scope later
+      genericExpr = importIfPath genericBuilder';
+
+      resolvedAliases =
+        if isFunction aliasesExpr then
+          aliasesExpr {
+            inherit lib;
+            variants = variantsRaw;
+          }
+        else
+          aliasesExpr;
+
+      allVariants = if allowAliases then variantsRaw // resolvedAliases else variantsRaw;
+
+      selectedVariant = defaultVariant allVariants;
+
+      mkVariantPassthru =
+        variantArgs:
+        let
+          builtVariants = mapAttrs (_: v: mkPackage (variantArgs // v)) allVariants;
+        in
+        builtVariants // { variants = builtVariants; };
+
+      mkVariantArgs =
+        { version, ... }@args:
+        args
+        // rec {
+          packageOlder = lib.versionOlder version;
+          packageAtLeast = lib.versionAtLeast version;
+          packageBetween = lower: higher: packageAtLeast lower && packageOlder higher;
+          inherit mkVariantPassthru;
+        };
+
+      mkPackage =
+        variant:
+        let
+          variantOverrideArgs = variant.overrideArgs or { };
+          cleanVariant = removeAttrs (selectedVariant // variant) [ "overrideArgs" ];
+          variantArgs = mkVariantArgs cleanVariant;
+          pkg = callPackage (genericExpr variantArgs) (overrideArgs // variantOverrideArgs);
+        in
+        pkg.overrideAttrs (o: {
+          passthru =
+            o.passthru or { }
+            // mkVariantPassthru variantArgs
+            // {
+              inherit variantArgs;
+            };
+        });
+
+      defaultPackage = defaultVariant (mkVariantPassthru allVariants);
+    in
+    defaultPackage;
 }
diff --git a/lib/default.nix b/lib/default.nix
index 751738a98965..2f579635bb94 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -415,6 +415,7 @@ let
         makeScopeWithSplicing
         makeScopeWithSplicing'
         extendMkDerivation
+        mkPackageVariants
         renameCrossIndexFrom
         renameCrossIndexTo
         mapCrossIndex
diff --git a/lib/tests/customisation.nix b/lib/tests/customisation.nix
new file mode 100644
index 000000000000..362711551b48
--- /dev/null
+++ b/lib/tests/customisation.nix
@@ -0,0 +1,430 @@
+/**
+  Tests for lib.customisation functions (mkPackageVariants, etc.).
+
+  To run these tests:
+
+    [nixpkgs]$ nix-instantiate --eval --strict lib/tests/customisation.nix
+
+  If the resulting list is empty, all tests passed.
+*/
+
+let
+  lib = import ../default.nix;
+
+  inherit (lib)
+    attrNames
+    callPackageWith
+    mkPackageVariants
+    runTests
+    ;
+
+  testingThrow = expr: {
+    expr = (builtins.tryEval (builtins.seq expr "didn't throw"));
+    expected = {
+      success = false;
+      value = false;
+    };
+  };
+
+  # Mock derivation with overrideAttrs support
+  mkMockDrv =
+    attrs:
+    attrs
+    // {
+      overrideAttrs = f: mkMockDrv (attrs // (f attrs));
+      type = "derivation";
+    };
+
+  # Standard mock scope providing the dependencies that callPackageWith resolves
+  mockScope = {
+    inherit lib;
+    inherit (lib) versionOlder versionAtLeast;
+    mockDep = "resolved";
+  };
+
+  mockCallPackage = callPackageWith mockScope;
+
+  # Attrs injected by mkPackageVariants into variantArgs (not package-specific)
+  variantArgsInfra = [
+    "mkVariantPassthru"
+    "packageOlder"
+    "packageAtLeast"
+    "packageBetween"
+  ];
+
+  # Standard mock generic builder: variantArgs -> packageArgs -> mock derivation
+  # Extra variant attrs (beyond version/hash/infra) are passed through to passthru.
+  mockGenericBuilder =
+    { version, ... }@variantArgs:
+    { ... }:
+    mkMockDrv {
+      name = "test-${version}";
+      passthru = builtins.removeAttrs variantArgs (
+        [
+          "version"
+          "hash"
+        ]
+        ++ variantArgsInfra
+      );
+    };
+
+  # Pre-bound mkPackageVariants with standard mocks
+  mkVariants = mkPackageVariants {
+    callPackage = mockCallPackage;
+    allowAliases = true;
+  };
+
+  mkVariantsNoAliases = mkPackageVariants {
+    callPackage = mockCallPackage;
+    allowAliases = false;
+  };
+
+  # Standard two-variant test set
+  testVariants = {
+    v1 = {
+      version = "1.0";
+      hash = "aaa";
+    };
+    v2 = {
+      version = "2.0";
+      hash = "bbb";
+    };
+  };
+
+  # Standard test package (default = v1)
+  pkg = mkVariants { } {
+    defaultVariant = p: p.v1;
+    variants = testVariants;
+    genericBuilder = mockGenericBuilder;
+  };
+
+  # Shorthand for the default variant's variantArgs
+  va = pkg.passthru.variantArgs;
+in
+
+runTests {
+
+  # Default variant selection
+
+  testMkPackageVariantsDefaultSelection = {
+    expr = pkg.name;
+    expected = "test-1.0";
+  };
+
+  # Passthru: individual variants
+
+  testMkPackageVariantsAllVariantsInPassthru = {
+    expr = {
+      hasV1 = pkg.passthru ? v1;
+      hasV2 = pkg.passthru ? v2;
+      v1Name = pkg.passthru.v1.name;
+      v2Name = pkg.passthru.v2.name;
+    };
+    expected = {
+      hasV1 = true;
+      hasV2 = true;
+      v1Name = "test-1.0";
+      v2Name = "test-2.0";
+    };
+  };
+
+  # Passthru: variants attrset
+
+  testMkPackageVariantsVariantsAttr = {
+    expr = {
+      hasVariants = pkg.passthru ? variants;
+      variantNames = attrNames pkg.passthru.variants;
+    };
+    expected = {
+      hasVariants = true;
+      variantNames = [
+        "v1"
+        "v2"
+      ];
+    };
+  };
+
+  # Passthru: variantArgs
+
+  testMkPackageVariantsVariantArgs = {
+    expr = va.version;
+    expected = "1.0";
+  };
+
+  # Helper functions
+
+  testMkPackageVariantsPackageOlder = {
+    expr = {
+      olderThan2 = va.packageOlder "2.0";
+      olderThan1 = va.packageOlder "1.0";
+    };
+    expected = {
+      olderThan2 = true;
+      olderThan1 = false;
+    };
+  };
+
+  testMkPackageVariantsPackageAtLeast = {
+    expr = {
+      atLeast1 = va.packageAtLeast "1.0";
+      atLeast2 = va.packageAtLeast "2.0";
+    };
+    expected = {
+      atLeast1 = true;
+      atLeast2 = false;
+    };
+  };
+
+  testMkPackageVariantsPackageBetween = {
+    expr = {
+      between05and15 = va.packageBetween "0.5" "1.5";
+      between15and25 = va.packageBetween "1.5" "2.5";
+      between05and10 = va.packageBetween "0.5" "1.0";
+    };
+    expected = {
+      between05and15 = true;
+      between15and25 = false;
+      between05and10 = false;
+    };
+  };
+
+  # Aliases
+
+  testMkPackageVariantsAliases =
+    let
+      aliasPkg = mkVariants { } {
+        defaultVariant = p: p.v1;
+        variants = testVariants;
+        genericBuilder = mockGenericBuilder;
+        aliases = {
+          old = testVariants.v1;
+        };
+      };
+    in
+    {
+      expr = {
+        hasAlias = aliasPkg.passthru ? old;
+        aliasName = aliasPkg.passthru.old.name;
+      };
+      expected = {
+        hasAlias = true;
+        aliasName = "test-1.0";
+      };
+    };
+
+  testMkPackageVariantsNoAliases =
+    let
+      noAliasPkg = mkVariantsNoAliases { } {
+        defaultVariant = p: p.v1;
+        variants = testVariants;
+        genericBuilder = mockGenericBuilder;
+        aliases = {
+          old = testVariants.v1;
+        };
+      };
+    in
+    {
+      expr = noAliasPkg.passthru ? old;
+      expected = false;
+    };
+
+  testMkPackageVariantsAliasesFunction =
+    let
+      fnAliasPkg = mkVariants { } {
+        defaultVariant = p: p.v1;
+        variants = testVariants;
+        genericBuilder = mockGenericBuilder;
+        aliases =
+          { lib, variants }:
+          {
+            latest = variants.v2;
+          };
+      };
+    in
+    {
+      expr = {
+        hasLatest = fnAliasPkg.passthru ? latest;
+        latestName = fnAliasPkg.passthru.latest.name;
+      };
+      expected = {
+        hasLatest = true;
+        latestName = "test-2.0";
+      };
+    };
+
+  # Override args filtering and forwarding
+
+  testMkPackageVariantsOverrideArgsFiltering =
+    let
+      filterScope = mockScope // {
+        mkPackageVariants = "should-be-filtered";
+        override = "should-be-filtered";
+        overrideDerivation = "should-be-filtered";
+        overrideAttrs = "should-be-filtered";
+      };
+      # Builder accepts infrastructure attr names as optional args;
+      # if filtering works, they come from scope (strings), not outerArgs.
+      filterGenericBuilder =
+        { version, ... }:
+        {
+          mkPackageVariants ? "from-scope",
+          override ? "from-scope",
+          overrideDerivation ? "from-scope",
+          overrideAttrs ? "from-scope",
+        }:
+        mkMockDrv {
+          name = "test-${version}";
+          passthru = {
+            receivedMkPV = mkPackageVariants;
+            receivedOverride = override;
+            receivedOverrideDerivation = overrideDerivation;
+            receivedOverrideAttrs = overrideAttrs;
+          };
+        };
+      filterMkVariants = lib.mkPackageVariants {
+        callPackage = callPackageWith filterScope;
+        allowAliases = true;
+      };
+      # Pass infrastructure args in outerArgs — they should be filtered out
+      filterPkg =
+        filterMkVariants
+          {
+            mkPackageVariants = "outer-value";
+            override = "outer-value";
+            overrideDerivation = "outer-value";
+            overrideAttrs = "outer-value";
+          }
+          {
+            defaultVariant = p: p.v1;
+            variants = testVariants;
+            genericBuilder = filterGenericBuilder;
+          };
+    in
+    {
+      expr = {
+        inherit (filterPkg.passthru)
+          receivedMkPV
+          receivedOverride
+          receivedOverrideDerivation
+          receivedOverrideAttrs
+          ;
+      };
+      expected = {
+        receivedMkPV = "should-be-filtered";
+        receivedOverride = "should-be-filtered";
+        receivedOverrideDerivation = "should-be-filtered";
+        receivedOverrideAttrs = "should-be-filtered";
+      };
+    };
+
+  testMkPackageVariantsOuterArgsForwarding =
+    let
+      extraGenericBuilder =
+        { version, ... }:
+        {
+          extraArg ? "default",
+          ...
+        }:
+        mkMockDrv {
+          name = "test-${version}";
+          passthru = {
+            inherit extraArg;
+          };
+        };
+      extraPkg = mkVariants { extraArg = "custom"; } {
+        defaultVariant = p: p.v1;
+        variants = testVariants;
+        genericBuilder = extraGenericBuilder;
+      };
+    in
+    {
+      expr = extraPkg.passthru.extraArg;
+      expected = "custom";
+    };
+
+  testMkPackageVariantsPerVariantOverrideArgs =
+    let
+      featureGenericBuilder =
+        { version, ... }:
+        {
+          feature ? "off",
+          ...
+        }:
+        mkMockDrv {
+          name = "test-${version}";
+          passthru = {
+            inherit feature;
+          };
+        };
+      featurePkg = mkVariants { } {
+        defaultVariant = p: p.v1;
+        variants = {
+          v1 = {
+            version = "1.0";
+            hash = "aaa";
+          };
+          v1_feature = {
+            version = "1.0";
+            hash = "aaa";
+            overrideArgs = {
+              feature = "on";
+            };
+          };
+        };
+        genericBuilder = featureGenericBuilder;
+      };
+    in
+    {
+      expr = {
+        v1Feature = featurePkg.passthru.v1.passthru.feature;
+        v1FeatureVariant = featurePkg.passthru.v1_feature.passthru.feature;
+      };
+      expected = {
+        v1Feature = "off";
+        v1FeatureVariant = "on";
+      };
+    };
+
+  # Assertion: defaultVariant must be a function
+
+  testMkPackageVariantsDefaultVariantNotFunction = testingThrow (
+    mkVariants { } {
+      defaultVariant = "not-a-function";
+      variants = testVariants;
+      genericBuilder = mockGenericBuilder;
+    }
+  );
+
+  # Variant-specific fields override selectedVariant defaults
+  # mockGenericBuilder passes extra variantArgs (like extraField) through to passthru
+
+  testMkPackageVariantsVariantOverridesDefault =
+    let
+      overridePkg = mkVariants { } {
+        defaultVariant = p: p.v1;
+        variants = {
+          v1 = {
+            version = "1.0";
+            hash = "aaa";
+            extraField = "from-default";
+          };
+          v2 = {
+            version = "2.0";
+            hash = "bbb";
+            extraField = "from-v2";
+          };
+        };
+        genericBuilder = mockGenericBuilder;
+      };
+    in
+    {
+      expr = {
+        v1Extra = overridePkg.passthru.v1.passthru.extraField;
+        v2Extra = overridePkg.passthru.v2.passthru.extraField;
+      };
+      expected = {
+        v1Extra = "from-default";
+        v2Extra = "from-v2";
+      };
+    };
+}
diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
index 7f85db356fdc..4c4c5bd8c48d 100644
--- a/lib/tests/test-with-nix.nix
+++ b/lib/tests/test-with-nix.nix
@@ -78,6 +78,9 @@ pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
     echo "Running lib/tests/fetchers.nix"
     [[ $(nix-instantiate --eval --strict lib/tests/fetchers.nix | tee /dev/stderr) == '[ ]' ]];
 
+    echo "Running lib/tests/customisation.nix"
+    [[ $(nix-instantiate --eval --strict lib/tests/customisation.nix | tee /dev/stderr) == '[ ]' ]];
+
     mkdir $out
     echo success > $out/${nix.version}
   ''
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index e68815df0a51..2f218568751a 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -14,7 +14,7 @@
 # For performance reasons, rather than uniformally splice in all cases, we only
 # do so when `pkgs` and `buildPackages` are distinct. The `actuallySplice`
 # parameter there the boolean value of that equality check.
-lib: pkgs: actuallySplice:
+lib: config: pkgs: actuallySplice:
 
 let
   inherit (lib.customisation) mapCrossIndex renameCrossIndexFrom;
@@ -121,6 +121,14 @@ in
 
   callPackages = lib.callPackagesWith pkgsForCall;
 
+  # Pre-bind callPackage and config into mkPackageVariants so that
+  # package expressions only need `{ mkPackageVariants, ... }@args:` in
+  # their formals — no need to declare callPackage or config explicitly.
+  mkPackageVariants = lib.mkPackageVariants {
+    callPackage = pkgs.newScope { };
+    allowAliases = config.allowAliases;
+  };
+
   newScope = extra: lib.callPackageWith (pkgsForCall // extra);
 
   pkgs = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 048ab88854ed..d465eb57c024 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -142,7 +142,7 @@ let
       inherit stdenv stdenvNoCC;
     };
 
-  splice = self: super: import ./splice.nix lib self (adjacentPackages != null);
+  splice = self: super: import ./splice.nix lib config self (adjacentPackages != null);
 
   allPackages =
     self: super:
