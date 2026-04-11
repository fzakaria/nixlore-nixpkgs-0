From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] tests.mk-derivation-as-package: cover fixed-output and multi-output
Date: Sat, 11 Apr 2026 15:42:13 +0000
Message-ID: <509008.patch.2dd47fa6ac50@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/2dd47fa6ac504dcd116f658ebeecc18497778bca
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grow the compat regression suite with two shapes that weren't yet
covered and matter for any further extraction of shared logic from
`make-derivation.nix`:

1. Fixed-output derivations. Builds a package with `outputHash` /
   `outputHashAlgo` / `outputHashMode` (the fetchurl-like shape) via
   both entry points and asserts drvPath parity. Nothing in the
   current test suite reaches the fixed-output code path, and
   upstream `make-derivation.nix` has a dedicated
   `fixedOutputRelatedAttrs` block that's easy to regress on when
   extracting code.

2. Multi-output derivations. Builds a package with
   `outputs = [ "out" "dev" "man" ]` via both entry points and
   asserts:

     - top-level `drvPath` parity
     - the `outputs` list itself matches (catches the `outputs`
       surface recently added to `layers.stdenvMkDerivation.public`)
     - each per-output attrset exposes the right `outputName`
     - per-output `outPath` / `drvPath` match upstream bit-for-bit

   `layers.stdenvMkDerivation` wraps outputs via `lib.genAttrs` over
   `this.drvAttrs.outputs`, and any future restructuring of the
   layer's `public` block would easily regress multi-output handling
   without a test.

Both new pair-group definitions live alongside `plain`, `finalAttrs`,
`nameOnly`, `deps`, etc. in the existing `pairs` attrset, so the
test bodies stay in sync with the rest of the suite.
---
 pkgs/test/mk-derivation-as-package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/pkgs/test/mk-derivation-as-package.nix b/pkgs/test/mk-derivation-as-package.nix
index f79a560c4839..f03668d930db 100644
--- a/pkgs/test/mk-derivation-as-package.nix
+++ b/pkgs/test/mk-derivation-as-package.nix
@@ -127,6 +127,49 @@ let
         b = stdenv.mkDerivation args;
       };
 
+    # Fixed-output derivation: exercise the `outputHash` /
+    # `outputHashAlgo` / `outputHashMode` path through both entry
+    # points and assert drvPath parity. This is the shape that
+    # fetchurl and friends produce, and it's the most commonly used
+    # "non-standard" mkDerivation flavour.
+    fixedOutput =
+      let
+        args = {
+          name = "compat-fo";
+          inherit src;
+          outputHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+          outputHashAlgo = "sha256";
+          outputHashMode = "recursive";
+          buildCommand = "cp -r $src $out";
+        };
+      in
+      {
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+      };
+
+    # Multi-output derivation: exercise `outputs = [ ... ]` through
+    # both entry points. The shim's per-output wrapping (via
+    # `layers.stdenvMkDerivation`'s `lib.genAttrs` over
+    # `this.drvAttrs.outputs`) must produce attrsets indistinguishable
+    # from what `stdenv.mkDerivation` yields for each output, including
+    # matching `outputName` / `outPath` / `drvPath`.
+    multiOutput =
+      let
+        args = {
+          pname = "compat-mo";
+          version = "1.0";
+          inherit src;
+          outputs = [ "out" "dev" "man" ];
+          dontUnpack = true;
+          installPhase = "mkdir -p $out $dev $man";
+        };
+      in
+      {
+        a = mkDerivationAsPackage stdenv args;
+        b = stdenv.mkDerivation args;
+      };
+
     # `.overrideAttrs` must accept all three legacy shapes:
     #   - plain attrset
     #   - `prev: { ... }` (one arg)
@@ -284,6 +327,32 @@ let
       expected = pairs.structuredAttrs.b.drvPath;
     };
 
+    test-fixedOutput-drvPath = {
+      expr = pairs.fixedOutput.a.drvPath;
+      expected = pairs.fixedOutput.b.drvPath;
+    };
+
+    test-multiOutput-drvPath = {
+      expr = pairs.multiOutput.a.drvPath;
+      expected = pairs.multiOutput.b.drvPath;
+    };
+    test-multiOutput-outputs = {
+      expr = pairs.multiOutput.a.outputs;
+      expected = pairs.multiOutput.b.outputs;
+    };
+    test-multiOutput-dev-outputName = {
+      expr = pairs.multiOutput.a.dev.outputName;
+      expected = "dev";
+    };
+    test-multiOutput-dev-outPath-matches-legacy = {
+      expr = pairs.multiOutput.a.dev.outPath;
+      expected = pairs.multiOutput.b.dev.outPath;
+    };
+    test-multiOutput-man-drvPath-matches-legacy = {
+      expr = pairs.multiOutput.a.man.drvPath;
+      expected = pairs.multiOutput.b.man.drvPath;
+    };
+
     test-overrideAttrs-plain-drvPath = {
       expr = pairs.overrideAttrs.plain.a.drvPath;
       expected = pairs.overrideAttrs.plain.b.drvPath;
