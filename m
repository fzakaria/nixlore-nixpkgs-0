From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: document pkgs.callPackage and friends
Date: Sat, 04 Apr 2026 12:21:26 +0000
Message-ID: <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
In-Reply-To: <506597@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597/commits/6e2fc8cecd73e4aef88d9db6ee6a387a0e75b776
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/redirects.json        |   6 +++
 lib/customisation.nix     | 108 ++++++++++++++++++++++++++------------
 pkgs/top-level/splice.nix |  95 +++++++++++++++++++++++++++++++++
 3 files changed, 175 insertions(+), 34 deletions(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index 67a01bbf7073..11474db4d8e4 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -117,6 +117,12 @@
   "ex-build-helpers-extendMkDerivation-transformDrv-wrapper": [
     "index.html#ex-build-helpers-extendMkDerivation-transformDrv-wrapper"
   ],
+  "ex-callPackageWith-override": [
+    "index.html#ex-callPackageWith-override"
+  ],
+  "ex-callPackageWith-partial": [
+    "index.html#ex-callPackageWith-partial"
+  ],
   "ex-first-package-go": [
     "index.html#ex-first-package-go"
   ],
diff --git a/lib/customisation.nix b/lib/customisation.nix
index b6c00d9ab8d1..0314a31314c9 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -66,11 +66,11 @@ rec {
 
     `drv`
 
-    : 1\. Function argument
+    : Derivation to override.
 
     `f`
 
-    : 2\. Function argument
+    : Function receiving the original derivation attributes, returning attributes to override.
 
     # Type
 
@@ -122,7 +122,7 @@ rec {
 
     `f`
 
-    : 1\. Function argument
+    : Function to make overridable through `.override`.
 
     # Type
 
@@ -221,46 +221,84 @@ rec {
       mirrorArgs f';
 
   /**
-    Call the package function in the file `fn` with the required
-    arguments automatically.  The function is called with the
-    arguments `args`, but any missing arguments are obtained from
-    `autoArgs`.  This function is intended to be partially
-    parameterised, e.g.,
-
-      ```nix
-      callPackage = callPackageWith pkgs;
+    Calls a package function with its arguments filled in from `autoArgs`.
+
+    Arguments in `args` take precedence, and the result is overridable through `.override`. See [](#chap-overrides).
+
+    # Examples
+
+    :::{#ex-callPackageWith-partial .example}
+    # Partially parametrized `callPackageWith`
+    ```nix
+    # bar.nix
+    {
+      stdenv,
+      libfoo, # callPackage will provide this from autoArgs
+    }:
+    stdenv.mkDerivation {
+      ...
+    }
+    ```
+
+    ```nix
+    let
+      callPackage = lib.callPackageWith pkgs; # autoArgs is set to pkgs
       pkgs = {
+        stdenv = ...;
         libfoo = callPackage ./foo.nix { };
         libbar = callPackage ./bar.nix { };
       };
-      ```
+    in
+      pkgs.libbar
+    ```
+    :::
 
-    If the `libbar` function expects an argument named `libfoo`, it is
-    automatically passed as an argument.  Overrides or missing
-    arguments can be supplied in `args`, e.g.
+    :::{#ex-callPackageWith-override .example}
+    # `callPackageWith` overrides and missing arguments in `args`
 
-      ```nix
-      libbar = callPackage ./bar.nix {
-        libfoo = null;
-        enableX11 = true;
+    ```nix
+    # bar.nix
+    {
+      stdenv,
+      libfoo,
+      enableX11 ? false,
+    }:
+    stdenv.mkDerivation {
+      ...
+    }
+    ```
+
+    ```nix
+    let
+      callPackage = lib.callPackageWith pkgs;
+      pkgs = {
+        stdenv = ...;
+        libbar = callPackage ./bar.nix {
+          libfoo = null; # missing argument
+          enableX11 = true; # override
+        };
       };
-      ```
+    in
+      pkgs.libbar
+    ```
 
-    <!-- TODO: Apply "Example:" tag to the examples above -->
+    :::
 
     # Inputs
 
-    `autoArgs`
+    *`autoArgs`* (Attribute set)
 
-    : 1\. Function argument
+    : Arguments to conditionally apply to `fn`.
 
-    `fn`
+      Each argument gets supplied if the function pattern names it. That is, `foo` gets supplied to `{ foo }: ...`.
 
-    : 2\. Function argument
+    *`fn`* (Function or path)
 
-    `args`
+    : Package function, or path to a file containing one, that takes an attribute set as an argument.
 
-    : 3\. Function argument
+    *`args`* (Attribute set)
+
+    : Explicit arguments that take precedence over `autoArgs`.
 
     # Type
 
@@ -334,23 +372,25 @@ rec {
       abort (makeErrorMessage autoArgs fn args fargs unpassedArgs);
 
   /**
-    Like `callPackage`, but for a function that returns an attribute
+    Like `callPackageWith`, but for a function that returns an attribute
     set of derivations. The override function is added to the
     individual attributes.
 
     # Inputs
 
-    `autoArgs`
+    *`autoArgs`* (Attribute set)
 
-    : 1\. Function argument
+    : Arguments to conditionally apply to `fn`.
 
-    `fn`
+      Each argument gets supplied if the function pattern names it. That is, `foo` gets supplied to `{ foo }: ...`.
 
-    : 2\. Function argument
+    *`fn`* (Function or path)
 
-    `args`
+    : Package function, or path to a file containing one, that takes an attribute set as an argument.
 
-    : 3\. Function argument
+    *`args`* (Attribute set)
+
+    : Explicit arguments that take precedence over `autoArgs`.
 
     # Type
 
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index e68815df0a51..46873e30e93c 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -117,10 +117,105 @@ in
   # We use `callPackage' to be able to omit function arguments that can be
   # obtained from `pkgs` or `buildPackages`.
   # Use `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
+  /**
+    Calls a package function with its arguments filled in from the package set for the current build/host target combination.
+
+    Arguments in `args` take precedence, and the result is overridable through `.override`. See [](#chap-overrides).
+
+    # Examples
+
+    :::{.example}
+    ## `pkgs.callPackage` usage example
+
+    ```nix
+    let
+      pkgs = import <nixpkgs> { };
+
+      packageFn =
+        { foo, enableBaz ? true, stdenv }:
+        stdenv.mkDerivation {
+          ...
+        };
+
+      package = pkgs.callPackage packageFn { foo = "bar"; };
+    in
+    {
+      inherit package;
+      packageWithoutBaz = package.override { enableBaz = false; };
+    }
+    ```
+    :::
+
+    # Inputs
+
+    *`fn`* (Function or path)
+
+    : Package function, or path to a file containing one, that takes an attribute set as an argument.
+
+    *`args`* (Attribute set)
+
+    : Explicit arguments that take precedence over the spliced package set.
+
+    # Type
+
+    ```
+    callPackage :: ((AttrSet -> a) | Path) -> AttrSet -> a
+    ```
+  */
   callPackage = pkgs.newScope { };
 
+  /**
+    Like `pkgs.callPackage`, but for a function that returns an attribute
+    set of derivations. The override function is added to the
+    individual attributes.
+
+    # Inputs
+
+    *`fn`* (Function or path)
+
+    : Package function, or path to a file containing one, that takes an attribute set as an argument.
+
+    *`args`* (Attribute set)
+
+    : Explicit arguments that take precedence over the spliced package set.
+
+    # Type
+
+    ```
+    callPackage :: ((AttrSet -> a) | Path) -> AttrSet -> a
+    ```
+  */
   callPackages = lib.callPackagesWith pkgsForCall;
 
+  /**
+    Calls a package function with its arguments filled in from the package set for the current build/host target combination and `extraAutoArgs`.
+
+    Arguments in `args` take precedence, and the result is overridable through `.override`. See [](#chap-overrides).
+
+    Partially parametrized form of [`lib.callPackageWith`](#function-library-lib.customisation.callPackageWith) with `autoArgs` set to `extraAutoArgs` on top of the spliced package set. See its documentation for details.
+
+    # Inputs
+
+    *`extraAutoArgs`* (Attribute set)
+
+    : Arguments to conditionally apply to `fn` on top of the spliced package set.
+
+      Each argument gets supplied if the function pattern names it. That is, `foo` gets supplied to `{ foo }: ...`.
+
+    *`fn`* (Function or path)
+
+    : Package function, or path to a file containing one, that takes an attribute set as an argument.
+
+    *`extra`* (Attribute set)
+
+    : Explicit arguments that take precedence over the spliced package set and `extraAutoArgs`.
+
+    # Type
+
+    ```
+    callPackage :: ((AttrSet -> a) | Path) -> AttrSet -> a
+    ```
+  */
   newScope = extra: lib.callPackageWith (pkgsForCall // extra);
 
   pkgs = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;
