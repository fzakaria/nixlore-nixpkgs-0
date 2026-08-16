From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lib.extendMkDerivation: improve arguments documentation
Date: Sun, 16 Aug 2026 08:06:46 +0000
Message-ID: <553251.patch.7a0d93d7b6dd@nixpkgs.nixlore.dev>
In-Reply-To: <553251@nixpkgs.nixlore.dev>
References: <553251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553251/commits/7a0d93d7b6ddb5ce7df069b716493c3d4645d9fa
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 65 +++++++++++++++++++++++++++++++++----------
 1 file changed, 50 insertions(+), 15 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c732a3dcc7d8..4844b82293fa 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -775,26 +775,61 @@ rec {
     # Inputs
 
     `extendMkDerivation`-specific configurations
-    : `constructDrv` (required)
-      : Base build helper, the `mkDerivation`-like build helper to extend.
+      - Core configurations
+        `constructDrv` (required)
+        : Base build helper, the `mkDerivation`-like build helper to extend.
 
-      `excludeDrvArgNames` (default to `[ ]`)
-      : Argument names not to pass from the input fixed-point arguments to `constructDrv`.
-        It doesn't apply to the updating arguments returned by `extendDrvArgs`.
+        `excludeDrvArgNames` (default to `[ ]`)
+        : Argument names not to pass from the input fixed-point arguments to `constructDrv`.
+          It doesn't apply to the updating arguments returned by `extendDrvArgs`.
 
-      `excludeFunctionArgNames` (default to `[ ]`)
-      : `__functionArgs` attribute names to remove from the result build helper.
-        `excludeFunctionArgNames` is useful for argument deprecation while avoiding ellipses.
+        `extendDrvArgs` (required)
+        : An extension (overlay) of the argument set, like the one taken by [`overrideAttrs`](#sec-pkg-overrideAttrs) but applied before passing to `constructDrv`.
 
-      `extendDrvArgs` (required)
-      : An extension (overlay) of the argument set, like the one taken by [`overrideAttrs`](#sec-pkg-overrideAttrs) but applied before passing to `constructDrv`.
+        `transformDrv` (default to `lib.id`)
+        : Function to apply to the result derivation.
 
-      `inheritFunctionArgs` (default to `true`)
-      : Whether to inherit `__functionArgs` from the base build helper.
-        Set `inheritFunctionArgs` to `false` when `extendDrvArgs`'s `args` set pattern does not contain an ellipsis.
+      - `__functionArgs` configurations
 
-      `transformDrv` (default to `lib.id`)
-      : Function to apply to the result derivation.
+        `excludeFunctionArgNames` (default to `[ ]`)
+        : `__functionArgs` attribute names to remove from the result build helper.
+          `excludeFunctionArgNames` is useful for argument deprecation while avoiding ellipses.
+
+        `inheritFunctionArgs` (default to `true`)
+        : Whether to inherit `__functionArgs` from the base build helper.
+          Set `inheritFunctionArgs` to `false` when `extendDrvArgs`'s `args` set pattern does not contain an ellipsis.
+
+    # Outputs
+
+    - The result callable set
+
+      `extendMkDerivation` returns a callable set with `__functionArgs`,
+      which takes both fixed-point arguments and a plain argument set.
+
+      Considering only the core configurations, the `extendMkDerivation` (as a function) behaves like:
+
+      ```nix
+      {
+        constructDrv,
+        excludeDrvArgNames ? [ ],
+        extendDrvArgs,
+        transformDrv ? lib.id,
+      }:
+      fpargs:
+      transformDrv (
+        constructDrv (
+          final:
+          let
+            previous = if lib.isFunction fpargs then fpargs final else fpargs;
+          in
+          removeAttrs previous excludeDrvArgNames // extendDrvArgs final previous
+        )
+      )
+      ```
+
+    - Additional callable set attributes
+
+      `extendMkDerivation` add/pass additional attributes to the result callable set, including the core configurations.
 
     # Type
 
