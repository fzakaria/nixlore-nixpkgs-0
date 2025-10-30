From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets.getOutput: return package as-is when output is missing
Date: Thu, 30 Oct 2025 04:50:55 +0000
Message-ID: <456905.patch.36a074eb62f4@nixpkgs.nixlore.dev>
In-Reply-To: <456905@nixpkgs.nixlore.dev>
References: <456905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456905/commits/36a074eb62f46deca8f4aa836c60ed3806f3fd6e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 doc/release-notes/rl-2511.section.md |  2 ++
 lib/attrsets.nix                     | 40 +++++++++++-----------------
 2 files changed, 18 insertions(+), 24 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 86a73b8f2d6e..fdd699114a88 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -385,6 +385,8 @@
 
 - `lib.types.string` has been removed. See [this pull request](https://github.com/NixOS/nixpkgs/pull/66346) for better alternative types like `lib.types.str`.
 
+- `lib.attrsets.getOutput` and all functions based on it (`getFirstOutput`, `getBin`, `getLib`, `getStatic`, `getDev`, `getInclude`, `getMan`, `chooseDevOutputs`) no longer default to the `out` output if the requested output is not found. Instead, they now return the package as-is. This change was prompted by inadvertent breakage caused by using these functions on members of dependency arrays provided to `mkDerivation`, which uses `getDev` to preferentially select the `dev` output of each package. Since these functions selected the `out` output as a fallback, packages missing outputs yielded packages with `outputSpecified` set to `true`, preventing `mkDerivation` from using the `dev` output. As a result, builds would fail because development dependencies were never brought into scope.
+
 - `lib.modules.defaultPriority` has been removed, please use `lib.modules.defaultOverridePriority` instead.
 
 - `lib.attrsets.cartesianProductOfSets` has been removed, following its deprecation in NixOS 24.11. Use `lib.attrsets.cartesianProduct` instead.
diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 564625050b6a..6804ac5d8759 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -6,7 +6,7 @@
 let
   inherit (builtins) head length typeOf;
   inherit (lib.asserts) assertMsg;
-  inherit (lib.trivial) oldestSupportedReleaseIsAtLeast mergeAttrs;
+  inherit (lib.trivial) flip oldestSupportedReleaseIsAtLeast mergeAttrs;
   inherit (lib.strings)
     concatStringsSep
     concatMapStringsSep
@@ -1873,8 +1873,8 @@ rec {
 
   /**
     Get a package output.
-    If no output is found, fallback to `.out` and then to the default.
-    The function is idempotent: `getOutput "b" (getOutput "a" p) == getOutput "a" p`.
+    If the package is an output (`outputSpecified` is `true`) or the output is not found, return the package.
+    The function is idempotent: `getOutput "a" (getOutput "a" p) == getOutput "a" p`.
 
     # Inputs
 
@@ -1889,7 +1889,7 @@ rec {
     # Type
 
     ```
-    getOutput :: String -> :: Derivation -> Derivation
+    getOutput :: String -> Derivation -> Derivation
     ```
 
     # Examples
@@ -1903,13 +1903,11 @@ rec {
 
     :::
   */
-  getOutput =
-    output: pkg:
-    if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
+  getOutput = output: pkg: if pkg.outputSpecified or false then pkg else pkg.${output} or pkg;
 
   /**
-    Get the first of the `outputs` provided by the package, or the default.
-    This function is aligned with `_overrideFirst()` from the `multiple-outputs.sh` setup hook.
+    Get the first of the `outputs` provided by the package, or if the package is an output (`outputSpecified` is
+    `true`) or the output is not found, return the package.
     Like `getOutput`, the function is idempotent.
 
     # Inputs
@@ -1939,17 +1937,11 @@ rec {
 
     :::
   */
-  getFirstOutput =
-    candidates: pkg:
-    let
-      outputs = builtins.filter (name: hasAttr name pkg) candidates;
-      output = builtins.head outputs;
-    in
-    if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${output};
+  getFirstOutput = flip (foldl' (flip getOutput));
 
   /**
     Get a package's `bin` output.
-    If the output does not exist, fallback to `.out` and then to the default.
+    If the package is an output (`outputSpecified` is `true`) or the output is not found, return the package.
 
     # Inputs
 
@@ -1978,7 +1970,7 @@ rec {
 
   /**
     Get a package's `lib` output.
-    If the output does not exist, fallback to `.out` and then to the default.
+    If the package is an output (`outputSpecified` is `true`) or the output is not found, return the package.
 
     # Inputs
 
@@ -2007,7 +1999,8 @@ rec {
 
   /**
     Get a package's `static` output.
-    If the output does not exist, fallback to `.lib`, then to `.out`, and then to the default.
+    If the package is an output (`outputSpecified` is `true`) or neither the `static` nor `lib` outputs are found,
+    return the package.
 
     # Inputs
 
@@ -2035,12 +2028,11 @@ rec {
   getStatic = getFirstOutput [
     "static"
     "lib"
-    "out"
   ];
 
   /**
     Get a package's `dev` output.
-    If the output does not exist, fallback to `.out` and then to the default.
+    If the package is an output (`outputSpecified` is `true`) or the output is not found, return the package.
 
     # Inputs
 
@@ -2069,7 +2061,8 @@ rec {
 
   /**
     Get a package's `include` output.
-    If the output does not exist, fallback to `.dev`, then to `.out`, and then to the default.
+    If the package is an output (`outputSpecified` is `true`) or neither the `include` nor `dev` outputs are found,
+    return the package.
 
     # Inputs
 
@@ -2097,12 +2090,11 @@ rec {
   getInclude = getFirstOutput [
     "include"
     "dev"
-    "out"
   ];
 
   /**
     Get a package's `man` output.
-    If the output does not exist, fallback to `.out` and then to the default.
+    If the package is an output (`outputSpecified` is `true`) or the output is not found, return the package.
 
     # Inputs
 
