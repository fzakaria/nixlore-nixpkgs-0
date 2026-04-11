From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] build-support/lib: share full derivation-arg processing pipeline
Date: Sat, 11 Apr 2026 15:42:14 +0000
Message-ID: <509008.patch.70c567093f67@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/70c567093f67edc25e69bcdf86e51266adbfef3a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `stdenv.mkDerivation` (upstream `make-derivation.nix`) and
`layers.stdenvMkDerivation` (mkPackage) had their own copies of the
same five-step pipeline: extract `env` from the arg attrset, overlay
`NIX_MAIN_PROGRAM` from `meta.mainProgram`, compute cmake/meson
flags, nest `env` under `structuredAttrs.env` if `__structuredAttrs
= true`, validate the overlaid env against the rest of the
derivation args. The only real difference was which attrs were
already stripped at the call site (upstream removes `meta` /
`passthru` / `pos`; the layer starts from `this.stdenvArgs` plus an
injected `nameArgs` attrset).

Collapse the whole pipeline into one shared `processDerivationArgs`
helper in `mk-derivation-extras.nix`, taking `{ stdenvArgs, meta,
makeDerivationArgument }` and returning `{ derivationArg, checkedEnv }`
for the caller to combine as they see fit. Both entry points now
call it:

- `make-derivation.nix`'s former `env' = ...; derivationArg = ...;
  checkedEnv = ...` triplet reduces to a single
  `inherit (processDerivationArgs { ... }) derivationArg checkedEnv`.
- `layers.stdenvMkDerivation`'s former `nonEnvProcessedArgs /
  envAttrs / checkedEnv / processedStdenvArgs` dance reduces to the
  same, with the per-layer `nameArgs` (pname/version/name) prepended
  to `this.stdenvArgs` before being passed in.

The layer's drvAttrs computation now also matches upstream exactly:
`drvAttrs = derivationArg // checkedEnv` (makeDerivationArgument
first, then top-level merge), instead of pre-merging checkedEnv into
the makeDerivationArgument input. Both forms are equivalent for the
shapes the regression suite covers, but matching the upstream order
eliminates the last real structural difference between the two
code paths.

Verified drvPath parity across the full matrix after the move:

  - bash, coreutils, hello, netlify-cli: unchanged
  - all 27 `tests.mk-derivation-as-package` cases (plain /
    finalAttrs / env / structuredAttrs / overrideAttrs / fixed-
    output / multi-output / env-validation failures): green
  - `tests.mk-package-package-set-deps`, `mk-package-override-layers`,
    `mk-package-with-defaults`: green
  - `lib/tests/modules.sh`: 428 Pass / 0 Fail
---
 .../lib/mk-derivation-extras.nix              | 54 ++++++++++++++++++-
 pkgs/build-support/package/make-package.nix   | 48 ++++-------------
 pkgs/stdenv/generic/make-derivation.nix       | 27 +++-------
 3 files changed, 72 insertions(+), 57 deletions(-)

diff --git a/pkgs/build-support/lib/mk-derivation-extras.nix b/pkgs/build-support/lib/mk-derivation-extras.nix
index 89e211736686..d857e250ac58 100644
--- a/pkgs/build-support/lib/mk-derivation-extras.nix
+++ b/pkgs/build-support/lib/mk-derivation-extras.nix
@@ -16,7 +16,7 @@ let
   inherit (import ./cmake.nix { inherit lib stdenv; }) makeCMakeFlags;
   inherit (import ./meson.nix { inherit lib stdenv; }) makeMesonFlags;
 in
-{
+rec {
   inherit makeCMakeFlags makeMesonFlags;
 
   /**
@@ -85,4 +85,56 @@ in
         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";
       v
     ) overlaidEnv;
+
+  /**
+    The full "process a stdenv.mkDerivation attrset into a ready-to-
+    call `derivation` argument set" pipeline: env extraction with
+    NIX_MAIN_PROGRAM overlay, cmake/meson flag computation,
+    optionally-nested `structuredAttrs.env`, and env validation.
+
+    Both `pkgs/stdenv/generic/make-derivation.nix`'s `derivationArg`
+    let-binding and `layers.stdenvMkDerivation`'s `drvAttrs`
+    computation are now thin wrappers around this one.
+
+    Takes:
+
+      - `stdenvArgs`: the attrs to feed into `derivation`, minus
+        `meta` / `passthru` / `pos`. May contain `env = { ... }`.
+      - `meta`: package meta attrset (only read for `mainProgram`).
+      - `makeDerivationArgument`: stdenv's `makeDerivationArgument`
+        function, passed in because the helper itself has no stdenv
+        of its own.
+
+    Returns `{ derivationArg, checkedEnv }` where the final
+    derivation is computed as `derivation (derivationArg // checkedEnv)`
+    (non-structured-attrs mode) or any equivalent rearrangement
+    (structured mode, where `env` is additionally carried as a nested
+    key inside `derivationArg`).
+  */
+  processDerivationArgs =
+    {
+      stdenvArgs,
+      meta ? { },
+      makeDerivationArgument,
+    }:
+    let
+      env = stdenvArgs.env or { };
+      __structuredAttrs = stdenvArgs.__structuredAttrs or false;
+      overlaidEnv = envWithMainProgram { inherit env meta; };
+      derivationArg = makeDerivationArgument (
+        (builtins.removeAttrs stdenvArgs [ "env" ])
+        // lib.optionalAttrs __structuredAttrs { env = checkedEnv; }
+        // {
+          cmakeFlags = makeCMakeFlags stdenvArgs;
+          mesonFlags = makeMesonFlags stdenvArgs;
+        }
+      );
+      checkedEnv = validateEnv {
+        inherit env overlaidEnv;
+        derivationArgs = derivationArg;
+      };
+    in
+    {
+      inherit derivationArg checkedEnv;
+    };
 }
diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 7d1724709307..7f74b19d8cbc 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -275,10 +275,7 @@ let
     { stdenv, ... }:
     let
       inherit (import ../lib/mk-derivation-extras.nix { inherit lib stdenv; })
-        makeCMakeFlags
-        makeMesonFlags
-        envWithMainProgram
-        validateEnv
+        processDerivationArgs
         ;
     in
     this: old:
@@ -295,18 +292,10 @@ let
         }
       );
 
-      rawStdenvArgs = this.stdenvArgs;
-      rawEnv = rawStdenvArgs.env or { };
-      structured = rawStdenvArgs.__structuredAttrs or false;
-
-      envAttrs = envWithMainProgram {
-        env = rawEnv;
-        inherit (this) meta;
-      };
-
-      # The name / pname / version injection that
-      # `stdenv.makeDerivationArgument` will see. Factored out so the
-      # env-overlap check below sees the same key space.
+      # The name / pname / version injection that `stdenv.mkDerivation`
+      # would normally get from the user's top-level attrs. Prepending
+      # it to `this.stdenvArgs` means the shared helper can treat our
+      # input the same way it treats a legacy mkDerivation call.
       nameArgs =
         if this ? version then
           {
@@ -318,26 +307,11 @@ let
             inherit (this) name;
           };
 
-      # Everything that will end up in the derivation-arg attrset
-      # *other* than `env` itself. Computed before `checkedEnv` so we
-      # have something to check for key-overlap against, mirroring
-      # `derivationArg` in `make-derivation.nix`.
-      nonEnvProcessedArgs =
-        nameArgs
-        // (builtins.removeAttrs rawStdenvArgs [ "env" ])
-        // lib.optionalAttrs structured { env = checkedEnv; }
-        // {
-          cmakeFlags = makeCMakeFlags rawStdenvArgs;
-          mesonFlags = makeMesonFlags rawStdenvArgs;
-        };
-
-      checkedEnv = validateEnv {
-        env = rawEnv;
-        overlaidEnv = envAttrs;
-        derivationArgs = nonEnvProcessedArgs;
-      };
-
-      processedStdenvArgs = nonEnvProcessedArgs // checkedEnv;
+      inherit (processDerivationArgs {
+        stdenvArgs = nameArgs // this.stdenvArgs;
+        inherit (this) meta;
+        inherit (stdenv) makeDerivationArgument;
+      }) derivationArg checkedEnv;
 
       checkedAttrs = this.drvAttrs // { inherit (this) meta; };
     in
@@ -346,7 +320,7 @@ let
         inherit (this.public) meta;
         attrs = checkedAttrs;
       };
-      drvAttrs = stdenv.makeDerivationArgument processedStdenvArgs;
+      drvAttrs = derivationArg // checkedEnv;
       drvOutAttrs = builtins.derivationStrict this.drvAttrs;
       public =
         old.public
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index eec21c333a25..855f58f74084 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -47,11 +47,13 @@ let
     zipAttrsWith
     ;
 
-  inherit (import ../../build-support/lib/mk-derivation-extras.nix { inherit lib stdenv; })
+  mkDerivationExtras = import ../../build-support/lib/mk-derivation-extras.nix { inherit lib stdenv; };
+  inherit (mkDerivationExtras)
     makeCMakeFlags
     makeMesonFlags
     envWithMainProgram
     validateEnv
+    processDerivationArgs
     ;
 
   /**
@@ -824,21 +826,14 @@ let
       );
 
     let
-      env' = envWithMainProgram { inherit env meta; };
-
-      derivationArg = makeDerivationArgument (
-        removeAttrs attrs [
+      inherit (processDerivationArgs {
+        stdenvArgs = removeAttrs attrs [
           "meta"
           "passthru"
           "pos"
-          "env"
-        ]
-        // {
-          ${if __structuredAttrs then "env" else null} = checkedEnv;
-          cmakeFlags = makeCMakeFlags attrs;
-          mesonFlags = makeMesonFlags attrs;
-        }
-      );
+        ];
+        inherit meta makeDerivationArgument;
+      }) derivationArg checkedEnv;
 
       meta = checkMeta.commonMeta {
         inherit validity attrs pos;
@@ -850,12 +845,6 @@ let
       };
       validity = checkMeta.assertValidity { inherit meta attrs; };
 
-      checkedEnv = validateEnv {
-        inherit env;
-        overlaidEnv = env';
-        derivationArgs = derivationArg;
-      };
-
       # Fixed-output derivations may not reference other paths, which means that
       # for a fixed-output derivation, the corresponding inputDerivation should
       # *not* be fixed-output. To achieve this we simply delete the attributes that
