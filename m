From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] srcOnly: differentiate between computed and user passed drvAttrs
Date: Wed, 16 Jul 2025 22:05:47 +0000
Message-ID: <425937.patch.f89a54c9ebc1@nixpkgs.nixlore.dev>
In-Reply-To: <425937@nixpkgs.nixlore.dev>
References: <425937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937/commits/f89a54c9ebc1ae8b9901080fd421b9e3ed050920
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently srcOnly assumes that it can pass drv.drvAttrs to
drv.stdenv.mkDerivation and obtain basically the same resulting
derivation, i.e. that drvAttrs and the arguments passed to
stdenv.mkDerivation are equivalent.

It is obvious, that stdenv.mkDerivation may at any point violate this
assumption. Currently, there are two (known) problems stemming from this
assumption affecting srcOnly:

- If __structuredAttrs = true, drvAttrs will contain the env attribute
  set as passed to stdenv.mkDerivation as well as its members at the
  top level like they need to be passed to builtins.derivation.

  If such an attribute set is passed to stdenv.mkDerivation again,
  it triggers its consistency check implemented in #332750.

  This affects e.g. pkgs.git since 318b8c61bdacb3e5c190c5ab3a7ac.

- The use of stdenv adapters that modify the env attribute set
  (like withCFlags) causes another issue. In such cases, the
  effect of the adapter, e.g. setting env.NIX_CFLAGS_COMPILE
  can be observed as drvAttrs.NIX_CFLAGS_COMPILE. Without
  __structuredAttrs, drvAttrs.env.NIX_CFLAGS_COMPILE would
  not be set.

  However, because srcOnly dutifully uses the same stdenv as the
  original derivation, the stdenv adapter will be applied to the
  derivation constructed by srcOnly as well. Because it can't tell that
  NIX_CFLAGS_COMPILE was set by the adapter, it'll pass it to
  stdenv.mkDerivation. Unaware of this, the stdenv adapter is applied
  again and sets env.NIX_CFLAGS_COMPILE, triggering the same consistency
  check as above.

tests.srcOnly now also checks that both these issues have been fixed in
srcOnly.

The solution to this is to change the derivation instead of
reconstructing it. Since srcOnly assumes that the input derivation is
based on stdenv.mkDerivation anyways, we are entitled to take advantage
of overrideAttrs. This enables us to see the (effective) arguments
passed to stdenv.mkDerivation via prevAttrs -- before any duplication
between env and the top level happens. We are also guaranteed that the
stdenv adapters are applied only once.

Resolves #269539.

Note that this commit passes the tests.srcOnly test suite both before
and after the change to getEquivAttrs, i.e. that test suite change may
be rebased out or applied after this commit.
---
 pkgs/build-support/src-only/default.nix | 30 ++++++++++---
 pkgs/build-support/src-only/tests.nix   | 58 ++++++++++++++++++++++++-
 2 files changed, 81 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index c0058b2e9ea4..f8c3068d6c73 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -37,8 +37,7 @@
 
 attrs:
 let
-  args = attrs.drvAttrs or attrs;
-  argsToOverride = {
+  argsToOverride = args: {
     name = "${args.name or "${args.pname}-${args.version}"}-source";
 
     outputs = [ "out" ];
@@ -56,8 +55,27 @@ let
     dontInstall = false;
     installPhase = "cp -pr --reflink=auto -- . $out";
   };
-
-  stdenv = args.stdenv or (lib.warn "srcOnly: stdenv not provided, using stdenvNoCC" stdenvNoCC);
-  drv = stdenv.mkDerivation (args // argsToOverride);
 in
-drv
+
+# If we are passed a derivation (based on stdenv*), we can use overrideAttrs to
+# update the arguments to mkDerivation. This gives us the proper awareness of
+# what arguments were effectively passed *to* mkDerivation as opposed to
+# builtins.derivation (by mkDerivation). For example, stdenv.mkDerivation
+# accepts an `env` attribute set which is postprocessed before being passed to
+# builtins.derivation. This can lead to evaluation failures, if we assume
+# that drvAttrs is equivalent to the arguments passed to mkDerivation.
+# See https://github.com/NixOS/nixpkgs/issues/269539.
+if lib.isDerivation attrs && attrs ? overrideAttrs then
+  attrs.overrideAttrs (_finalAttrs: prevAttrs: argsToOverride prevAttrs)
+else
+  let
+    # TODO(@sternenseemann): remove drvAttrs special casing
+    # If we don't have overrideAttrs, it is extremely unlikely that we are seeing
+    # a derivation constructed by stdenv.mkDerivation. Since srcOnly assumes
+    # that we are using stdenv's setup.sh, it therefore doesn't make sense to
+    # have derivation specific logic in this branch.
+    args = attrs.drvAttrs or attrs;
+    stdenv = args.stdenv or (lib.warn "srcOnly: stdenv not provided, using stdenvNoCC" stdenvNoCC);
+    drv = stdenv.mkDerivation (args // argsToOverride args);
+  in
+  drv
diff --git a/pkgs/build-support/src-only/tests.nix b/pkgs/build-support/src-only/tests.nix
index b501bc5a37da..ff76d420fb3d 100644
--- a/pkgs/build-support/src-only/tests.nix
+++ b/pkgs/build-support/src-only/tests.nix
@@ -5,6 +5,8 @@
   hello,
   emptyDirectory,
   zlib,
+  git,
+  withCFlags,
   stdenv,
   testers,
 }:
@@ -19,7 +21,7 @@ let
     let
       drv' = drv.overrideAttrs (
         _finalAttrs: prevAttrs: {
-          passthru = prevAttrs.passthru // {
+          passthru = prevAttrs.passthru or { } // {
             passedAttrs = prevAttrs;
           };
         }
@@ -27,6 +29,8 @@ let
     in
     drv'.passedAttrs // { inherit (drv') stdenv; };
 
+  canEvalDrv = drv: (builtins.tryEval drv.drvPath).success;
+
   emptySrc = srcOnly emptyDirectory;
   zlibSrc = srcOnly zlib;
 
@@ -36,6 +40,9 @@ let
   helloSrc = srcOnly hello;
   helloSrcEquiv = srcOnly (getEquivAttrs hello);
 
+  gitSrc = srcOnly git;
+  gitSrcEquiv = srcOnly (getEquivAttrs git);
+
   # The srcOnly <drv> invocation leaks a lot of attrs into the srcOnly derivation,
   # so for comparing with the freeform invocation, we need to make a selection.
   # Otherwise, we'll be comparing against whatever attribute the fancy hello drv
@@ -71,6 +78,45 @@ let
     }
   );
 
+  # Test the issue reported in https://github.com/NixOS/nixpkgs/issues/269539
+  stdenvAdapterDrv =
+    let
+      drv = (withCFlags [ "-Werror" "-Wall" ] stdenv).mkDerivation {
+        name = "drv-using-stdenv-adapter";
+      };
+    in
+    # Confirm the issue we are trying to avoid exists
+    assert !(canEvalDrv (srcOnly drv.drvAttrs));
+    drv;
+  stdenvAdapterDrvSrc = srcOnly stdenvAdapterDrv;
+  stdenvAdapterDrvSrcEquiv = srcOnly (
+    getEquivAttrs stdenvAdapterDrv
+    // {
+      # The upside of using overrideAttrs is that any stdenv adapter related
+      # modifications are only applied once. Using the adapter here again would
+      # mean applying it twice in total (since withCFlags functions more or less
+      # like an automatic overrideAttrs).
+      inherit stdenv;
+    }
+  );
+
+  # Issue similar to https://github.com/NixOS/nixpkgs/issues/269539
+  structuredAttrsDrv =
+    let
+      drv = stdenv.mkDerivation {
+        name = "drv-using-structured-attrs";
+        src = emptyDirectory;
+
+        env.NIX_DEBUG = true;
+        __structuredAttrs = true;
+      };
+    in
+    # Confirm the issue we are trying to avoid exists
+    assert !(canEvalDrv (srcOnly drv.drvAttrs));
+    drv;
+  structuredAttrsDrvSrc = srcOnly structuredAttrsDrv;
+  structuredAttrsDrvSrcEquiv = srcOnly (getEquivAttrs structuredAttrsDrv);
+
 in
 
 runCommand "srcOnly-tests"
@@ -82,10 +128,20 @@ runCommand "srcOnly-tests"
       #   zlibSrcFreeform
       #   zlibSrc)
       (testers.testEqualDerivation "helloSrcEquiv == helloSrc" helloSrcEquiv helloSrc)
+      (testers.testEqualDerivation "helloSrcEquiv == helloSrc" helloSrcEquiv helloSrc)
+      (testers.testEqualDerivation "gitSrcEquiv == gitSrc" gitSrcEquiv gitSrc)
       (testers.testEqualDerivation "helloDrvSimpleSrcFreeform == helloDrvSimpleSrc"
         helloDrvSimpleSrcFreeform
         helloDrvSimpleSrc
       )
+      (testers.testEqualDerivation "stdenvAdapterDrvSrcEquiv == stdenvAdapterDrvSrc"
+        stdenvAdapterDrvSrcEquiv
+        stdenvAdapterDrvSrc
+      )
+      (testers.testEqualDerivation "structuredAttrsDrvSrcEquiv == structuredAttrsDrvSrc"
+        structuredAttrsDrvSrcEquiv
+        structuredAttrsDrvSrc
+      )
     ];
   }
   ''
