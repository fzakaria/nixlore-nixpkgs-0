From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] mkPackage: drop legacy attrset-form `.override` compat shim
Date: Sat, 11 Apr 2026 15:42:19 +0000
Message-ID: <509008.patch.b8b99fc2e718@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/b8b99fc2e7180b3834b1a9b1da8eb85852db4fdb
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkPackage`'s `.override` accepted both `pkg.override (old: { ... })`
and the legacy `pkg.override { ... }` attrset shape -- a deliberate
compatibility hack to ease migration from `lib.customisation.makeOverridable`-
style packages. As discussed in PR review, leaning toward a *clean*
`mkPackage` rather than something in-between, drop the shim: `.override`
now requires the function form.

Port the one in-tree caller that used the attrset shape on a
`mkPackage`-based package (`pkgs/test/cc-wrapper/hardening.nix`,
calling `hello.override { ... }`) to the function form.

The compat shim and a callers-revert lives on a side branch
(`single-fixpoint-rebase-compat`) for downstream consumers that want
to keep the legacy shape.
---
 pkgs/build-support/package/make-package.nix | 15 ++----------
 pkgs/test/cc-wrapper/hardening.nix          | 27 ++++++++++++---------
 2 files changed, 17 insertions(+), 25 deletions(-)

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 09cb09190fc5..33609f56eca3 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -139,21 +139,10 @@ let
 
         inherit (this) help name;
 
-        # Match `lib.customisation.makeOverridable`'s `.override`,
-        # which accepts both the function form `pkg.override (old: {
-        # ... })` and the legacy attrset form
-        # `pkg.override { ... }`. Many existing nixpkgs callers
-        # (e.g. `pkgs/test/cc-wrapper/hardening.nix`) rely on the
-        # attrset shape, and refusing it would force every such call
-        # site to be ported when a package becomes mkPackage-based.
         override =
-          fOrAttrs:
+          f:
           this.extend (
-            this: old:
-            let
-              f = if lib.isFunction fOrAttrs then fOrAttrs else (_: fOrAttrs);
-            in
-            {
+            this: old: {
               deps = old.deps // f old.deps;
             }
           );
diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index fe00383b5af6..f849ab1988f8 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -100,18 +100,21 @@ let
   # for when we need a slightly more complicated program
   helloWithStdEnv =
     stdenv': env:
-    (hello.override { stdenv = stdenv'; }).overrideAttrs (
-      {
-        preBuild = ''
-          export CFLAGS="$TEST_EXTRA_FLAGS"
-        '';
-        NIX_DEBUG = "1";
-        postFixup = ''
-          cp $out/bin/hello $out/bin/test-bin
-        '';
-      }
-      // env
-    );
+    (hello.override (_: {
+      stdenv = stdenv';
+    })).overrideAttrs
+      (
+        {
+          preBuild = ''
+            export CFLAGS="$TEST_EXTRA_FLAGS"
+          '';
+          NIX_DEBUG = "1";
+          postFixup = ''
+            cp $out/bin/hello $out/bin/test-bin
+          '';
+        }
+        // env
+      );
 
   stdenvUnsupport =
     additionalUnsupported:
