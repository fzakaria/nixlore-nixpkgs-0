From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tests.srcOnly: use equivalent input attrs instead of drvAttrs
Date: Wed, 16 Jul 2025 22:05:44 +0000
Message-ID: <425937.patch.e94e63f060fe@nixpkgs.nixlore.dev>
In-Reply-To: <425937@nixpkgs.nixlore.dev>
References: <425937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937/commits/e94e63f060fe0790a465c9afb2ad3c57629bf626
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ability to use srcOnly on derivations and as a builder can be
formulated like this: Given a derivation `drv` with the expression:

    stdenv.mkDerivation {
      name = "drv";
      …
    }

We can transform it to

    srcOnly {
      stdenv = stdenv;
      name = "drv";
      …
    }

and expect to get the same result as `srcOnly drv`.

This commit changes tests.srcOnly to test this assumption. The
arguments effectively passed to mkDerivation are computed using
getEquivAttrs which then also records the used stdenv for the benefit
of srcOnly.

This is better than using drvAttrs like before because there is actually
no guarantee that drvAttrs is the same as what was passed to
stdenv.mkDerivation. mkDerivation may transform arguments before passing
them on to builtins.derivation. For example, it performs extra
checks on `env` as well as consistency checks with the top level
argument. This can even lead to issues with srcOnly:
https://github.com/NixOS/nixpkgs/issues/269539

Furthermore, the drvAttrs check really only checks something that is
practically statically guaranteed by srcOnly internals before this
commit (assuming that drvAttrs doesn't contain an attribute also named
drvAttrs):

    args = attrs.drvAttrs or attrs;
---
 pkgs/build-support/src-only/tests.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/src-only/tests.nix b/pkgs/build-support/src-only/tests.nix
index f739715e717d..b501bc5a37da 100644
--- a/pkgs/build-support/src-only/tests.nix
+++ b/pkgs/build-support/src-only/tests.nix
@@ -10,14 +10,31 @@
 }:
 
 let
+  # Extract (effective) arguments passed to stdenv.mkDerivation and compute the
+  # arguments we would need to pass to srcOnly manually in order to get the same
+  # as `srcOnly drv`, i.e. the arguments passed to stdenv.mkDerivation plus the
+  # used stdenv itself.
+  getEquivAttrs =
+    drv:
+    let
+      drv' = drv.overrideAttrs (
+        _finalAttrs: prevAttrs: {
+          passthru = prevAttrs.passthru // {
+            passedAttrs = prevAttrs;
+          };
+        }
+      );
+    in
+    drv'.passedAttrs // { inherit (drv') stdenv; };
+
   emptySrc = srcOnly emptyDirectory;
   zlibSrc = srcOnly zlib;
 
   # It can be invoked in a number of ways. Let's make sure they're equivalent.
-  zlibSrcDrvAttrs = srcOnly zlib.drvAttrs;
+  zlibSrcEquiv = srcOnly (getEquivAttrs zlib);
   # zlibSrcFreeform = # ???;
   helloSrc = srcOnly hello;
-  helloSrcDrvAttrs = srcOnly hello.drvAttrs;
+  helloSrcEquiv = srcOnly (getEquivAttrs hello);
 
   # The srcOnly <drv> invocation leaks a lot of attrs into the srcOnly derivation,
   # so for comparing with the freeform invocation, we need to make a selection.
@@ -59,12 +76,12 @@ in
 runCommand "srcOnly-tests"
   {
     moreTests = [
-      (testers.testEqualDerivation "zlibSrcDrvAttrs == zlibSrc" zlibSrcDrvAttrs zlibSrc)
+      (testers.testEqualDerivation "zlibSrcEquiv == zlibSrc" zlibSrcEquiv zlibSrc)
       # (testers.testEqualDerivation
       #   "zlibSrcFreeform == zlibSrc"
       #   zlibSrcFreeform
       #   zlibSrc)
-      (testers.testEqualDerivation "helloSrcDrvAttrs == helloSrc" helloSrcDrvAttrs helloSrc)
+      (testers.testEqualDerivation "helloSrcEquiv == helloSrc" helloSrcEquiv helloSrc)
       (testers.testEqualDerivation "helloDrvSimpleSrcFreeform == helloDrvSimpleSrc"
         helloDrvSimpleSrcFreeform
         helloDrvSimpleSrc
