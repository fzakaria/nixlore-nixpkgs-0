From: "Erik Jensen" <erikjensen@rkjnsn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow .override to compose with .overrideScope
Date: Sun, 31 May 2026 09:25:48 +0000
Message-ID: <526266.patch.2828e86bfa41@nixpkgs.nixlore.dev>
In-Reply-To: <526266@nixpkgs.nixlore.dev>
References: <526266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526266/commits/2828e86bfa419b436bd0aad379bcec6193197bfc
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just copies the approach for composing with .overrideAttrs.
---
 lib/customisation.nix |  2 ++
 lib/tests/misc.nix    | 52 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9bb7e01d8f13..5b65cf47c67e 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -189,6 +189,8 @@ rec {
               # NOTE: part of the above documentation had to be duplicated in `mkDerivation`'s `overrideAttrs`.
               #       design/tech debt issue: https://github.com/NixOS/nixpkgs/issues/273815
               fdrv: makeOverridable (mirrorArgs (args: (f args).overrideAttrs fdrv)) origArgs;
+            ${if result ? overrideScope then "overrideScope" else null} =
+              fscope: makeOverridable (mirrorArgs (args: (f args).overrideScope fscope)) origArgs;
           }
         else if isFunction result then
           # Transform the result into a functor while propagating its arguments
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 021a7eca25b8..2ad9ac3fe15c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -319,6 +319,58 @@ runTests {
       expected = functionArgs f;
     };
 
+  # Test that makeOverridable composes with overrideScope (like it does with overrideAttrs)
+  testMakeOverridableOverrideScopeComposition =
+    let
+      mkScope =
+        { prefix ? "pkg" }:
+        lib.makeScope lib.callPackageWith (self: {
+          foo = self.callPackage ({ }: "${prefix}-foo") { };
+          bar = self.callPackage ({ foo }: "${foo}+bar") { };
+        });
+      scope0 = makeOverridable mkScope { };
+    in
+    {
+      expr = {
+        # Both override mechanisms are present initially
+        has-override = scope0 ? override;
+        has-overrideScope = scope0 ? overrideScope;
+
+        # overrideScope preserves override
+        overrideScope-then-override-exists =
+          (scope0.overrideScope (_final: _prev: { })) ? override;
+
+        # override preserves overrideScope
+        override-then-overrideScope-exists =
+          (scope0.override { prefix = "custom"; }) ? overrideScope;
+
+        # overrideScope result is correct
+        overrideScope-result =
+          (scope0.overrideScope (_final: prev: { foo = prev.foo + "+overlay"; })).bar;
+
+        # override then overrideScope composes (override is NOT reverted)
+        override-then-overrideScope =
+          ((scope0.override { prefix = "custom"; }).overrideScope
+            (_final: prev: { foo = prev.foo + "+overlay"; })
+          ).bar;
+
+        # overrideScope then override composes (overrideScope is NOT reverted)
+        overrideScope-then-override =
+          ((scope0.overrideScope (_final: prev: { foo = prev.foo + "+overlay"; })).override
+            { prefix = "custom"; }
+          ).bar;
+      };
+      expected = {
+        has-override = true;
+        has-overrideScope = true;
+        overrideScope-then-override-exists = true;
+        override-then-overrideScope-exists = true;
+        overrideScope-result = "pkg-foo+overlay+bar";
+        override-then-overrideScope = "custom-foo+overlay+bar";
+        overrideScope-then-override = "custom-foo+overlay+bar";
+      };
+    };
+
   # TRIVIAL
 
   testId = {
