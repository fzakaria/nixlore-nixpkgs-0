From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.customisation: add getFinalPassthruWith
Date: Sat, 27 Sep 2025 20:27:59 +0000
Message-ID: <446760.patch.0ff76c47c766@nixpkgs.nixlore.dev>
In-Reply-To: <446760@nixpkgs.nixlore.dev>
References: <446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446760/commits/0ff76c47c766ed0383a4e09a461134d744017f5f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 91 +++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix       |  2 +
 lib/tests/misc.nix    | 45 +++++++++++++++++++++
 3 files changed, 138 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 19c77633e6e3..0b8a56e27153 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -34,6 +34,7 @@ let
     extends
     toFunction
     id
+    defaultTo
     ;
   inherit (lib.strings) levenshtein levenshteinAtMost;
 
@@ -864,4 +865,94 @@ rec {
         transformDrv
         ;
     };
+
+  /**
+    Get informative message string about attribute missing under `finalAttrs.passthru`
+    due to accidental overriting `passthru` when calling `<pkg>.overrideAttrs`.
+
+    # Inputs
+
+    `getFinalPassthruMissingMessage`-specific configurations
+    : `attrName`: the missing attribute name.
+    : `finalAttrs`: the final state of the [fixed-point arguments](#chap-build-helpers-finalAttrs), to get possible possition of incorrect overriding.
+    : `prefix`: Additional prefix to the message for the name of the package and/or the build helper.
+
+    # Type
+
+    ```
+    getFinalPassthruMissingMessage ::
+    {
+      attrName :: String,
+      finalAttrs :: null or { passthru :: AttrSet, ... },
+      prefix :: String,
+    }
+    -> String
+    ```
+  */
+  getFinalPassthruMissingMessage =
+    {
+      attrName,
+      finalAttrs ? null,
+      prefix ? "",
+    }:
+    let
+      pos = unsafeGetAttrPos "passthru" finalAttrs;
+    in
+    "${prefix}passthru.${attrName} missing after overrideAttrs overriding."
+    + optionalString (
+      finalAttrs != null && pos != null
+    ) " Last overridden at ${pos.file}:${toString pos.line}";
+
+  /**
+    Get attribute from finalAttrs.passthru, falling back to a custom default and an optional message.
+
+    `getFinalPassthruWith` roughly resembles
+
+    ```nix
+    finalAttrs.passthru.${attrName} or (handler "message" default)
+    ```
+
+    Where [`getFinalPassthruMissingMessage`](#function-library-lib.customisation.getFinalPassthruMissingMessage) provides the message.
+
+    # Inputs
+
+    `getFinalPassthruWith`-specific configurations
+    : `handler`: Function to take the message and the default value in case the attribute is missing. Typical values include `throw`, `lib.warn` and `null`, where `null` means silently using the default value.
+    : `prefix`: Additional prefix to the message for the name of the package and/or the build helper.
+
+    `finalAttrs`
+    : The final state of the [fixed-point arguments](#chap-build-helpers-finalAttrs).
+
+    `attrName`
+    : The attribute name to get from `finalAttrs.passthru`.
+
+    # Type
+
+    ```
+    getFinalPassthruWith ::
+    {
+      handler :: String -> a -> a,
+      prefix :: String,
+    }
+    -> { passthru :: AttrSet, ... }
+    -> String
+    -> a
+    ```
+  */
+  getFinalPassthruWith =
+    {
+      handler ? throw,
+      prefix ? "",
+    }:
+    finalAttrs: attrName:
+    if finalAttrs.passthru ? ${attrName} then
+      default: finalAttrs.passthru.${attrName}
+    else
+      (defaultTo (m: d: d) handler) (getFinalPassthruMissingMessage {
+        inherit
+          prefix
+          finalAttrs
+          attrName
+          ;
+      });
 }
diff --git a/lib/default.nix b/lib/default.nix
index 3eb2ecc308a4..5e1079f1c4ea 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -401,6 +401,8 @@ let
         makeScopeWithSplicing
         makeScopeWithSplicing'
         extendMkDerivation
+        getFinalPassthruMissingMessage
+        getFinalPassthruWith
         ;
       inherit (self.derivations) lazyDerivation optionalDrvAttr warnOnInstantiate;
       inherit (self.generators) mkLuaInline;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index a9c78defdffb..990cfeb873eb 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -61,6 +61,7 @@ let
     genList
     getExe
     getExe'
+    getFinalPassthruWith
     getLicenseFromSpdxIdOr
     groupBy
     groupBy'
@@ -118,6 +119,7 @@ let
     uniqueStrings
     updateManyAttrsByPath
     versions
+    warn
     xor
     ;
 
@@ -239,6 +241,49 @@ runTests {
       expected = functionArgs f;
     };
 
+  testGetFinalPassthruFallback =
+    let
+      finalAttrs = {
+        passthru = { };
+      };
+    in
+    {
+      expr = {
+        nullWithDefault = getFinalPassthruWith { handler = null; } finalAttrs "foo" "myDefaultValue";
+        throwWithDefault =
+          (builtins.tryEval (getFinalPassthruWith { handler = throw; } finalAttrs "foo" "myDefaultValue"))
+          .success;
+        throwWithoutDefault =
+          (builtins.tryEval (getFinalPassthruWith { handler = throw; } finalAttrs "foo")).success;
+      };
+      expected = {
+        nullWithDefault = "myDefaultValue";
+        throwWithDefault = false;
+        throwWithoutDefault = false;
+      };
+    };
+
+  testGetFinalPassthruSuccess =
+    let
+      finalAttrs = {
+        passthru = {
+          foo = "bar";
+        };
+      };
+    in
+    {
+      expr = {
+        nullWithDefault = getFinalPassthruWith { handler = null; } finalAttrs "foo" "myDefaultValue";
+        warnWithDefault = getFinalPassthruWith { handler = warn; } finalAttrs "foo" "myDefaultValue";
+        throwWithDefault = getFinalPassthruWith { handler = throw; } finalAttrs "foo" "myDefaultValue";
+      };
+      expected = {
+        nullWithDefault = "bar";
+        warnWithDefault = "bar";
+        throwWithDefault = "bar";
+      };
+    };
+
   # TRIVIAL
 
   testId = {
