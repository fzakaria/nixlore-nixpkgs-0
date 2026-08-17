From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.options: add `mkEnabledOption`
Date: Mon, 17 Aug 2026 22:24:01 +0000
Message-ID: <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735/commits/aa7ecfa52eaffea1d9b55580a7c9066f68fc172c
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |  1 +
 lib/options.nix    | 85 +++++++++++++++++++++++++++++++++++++++++++---
 lib/tests/misc.nix | 42 +++++++++++++++++++++++
 3 files changed, 124 insertions(+), 4 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 751738a98965..2d9b1da6955a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -516,6 +516,7 @@ let
       inherit (self.options)
         isOption
         mkEnableOption
+        mkEnabledOption
         mkSinkUndeclaredOptions
         mergeDefaultOption
         mergeOneOption
diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..3b3d0351afa2 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -47,6 +47,46 @@ let
   prioritySuggestion = ''
     Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
   '';
+
+  /**
+    Creates a boolean option declaration with a configurable default value.
+
+    # Inputs
+
+    Structured function argument
+    : Attribute set containing the following attributes:
+
+      `default`
+      : Optional default value for the option (`true` or `false`). Default: `false`
+
+      `name`
+      : Name for the created option
+
+    # Examples
+    :::{.example}
+    ## `mkToggleOption` usage example
+
+    ```nix
+    mkToggleOption {
+      default = true;
+      name = "foo";
+    }
+    => { ...; default = true; example = false; description = "Whether to enable foo."; }
+    ```
+
+    :::
+  */
+  mkToggleOption =
+    {
+      default ? false,
+      name,
+    }:
+    lib.mkOption {
+      inherit default;
+      example = !default;
+      description = "Whether to enable ${name}.";
+      type = lib.types.bool;
+    };
 in
 rec {
 
@@ -186,11 +226,48 @@ rec {
   */
   mkEnableOption =
     name:
-    mkOption {
+    mkToggleOption {
       default = false;
-      example = true;
-      description = "Whether to enable ${name}.";
-      type = lib.types.bool;
+      inherit name;
+    };
+
+  /**
+    Creates an option declaration with a default value of `true`, and can be defined to `false`.
+
+    # Inputs
+
+    `name`
+
+    : Name for the created option
+
+    # Examples
+    :::{.example}
+    ## `lib.options.mkEnabledOption` usage example
+
+    ```nix
+    # module
+    let
+      eval = lib.evalModules {
+        modules = [
+          {
+            options.foo.enable = mkEnabledOption "foo";
+
+            config.foo.enable = false;
+          }
+        ];
+      };
+    in
+    eval.config
+    => { foo.enable = false; }
+    ```
+
+    :::
+  */
+  mkEnabledOption =
+    name:
+    mkToggleOption {
+      default = true;
+      inherit name;
     };
 
   /**
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 4223f517b839..69f1f057221a 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -5221,4 +5221,46 @@ runTests {
       ))
     ];
   };
+
+  testMkEnableOption = {
+    expr =
+      let
+        opt = lib.mkEnableOption "foo";
+      in
+      {
+        inherit (opt)
+          default
+          example
+          description
+          type
+          ;
+      };
+    expected = {
+      default = false;
+      example = true;
+      description = "Whether to enable foo.";
+      type = lib.types.bool;
+    };
+  };
+
+  testMkEnabledOption = {
+    expr =
+      let
+        opt = lib.mkEnabledOption "foo";
+      in
+      {
+        inherit (opt)
+          default
+          example
+          description
+          type
+          ;
+      };
+    expected = {
+      default = true;
+      example = false;
+      description = "Whether to enable foo.";
+      type = lib.types.bool;
+    };
+  };
 }
