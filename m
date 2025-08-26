From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "lib.packagesFromDirectoryRecursive: drop open recursion from API surface"
Date: Tue, 26 Aug 2025 20:10:30 +0000
Message-ID: <437251.patch.b2ee29f984d8@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251/commits/b2ee29f984d8e725a99da5204650decd977af3f8
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 05d528b56b665d01132e25761aa7440aad09b5a5.

The `recurseIntoDirectory` argument was removed from the
`packagesFromDirectoryRecursive` interface in #392800. The PR
description said "Update `packagesFromDirectoryRecursive` to create
nested scopes ... when `newScope` is given". However, the actual
implementation as merged fully removed the ability to call
`packagesFromDirectoryRecursive` _without_ supplying `newScope`. This
was not remarked on in review, so I believe this was accidental.

In some cases (package sets, like `pythonPackages` or
`haskellPackages`), the recursive `newScope` behavior is desired: you
want your Python packages to be able to recieve other Python packages as
arguments.

However, attributes can also be simply grouped together for
organizational purposes. For example, I'd like to have an attrset of
checks, where `checks.clippy` makes sure my repository passes `cargo
clippy` and `checks.rustfmt` makes sure my repository passes `cargo
fmt`. However, the naive approach is impossible with the implementation
of `packagesFromDirectoryRecursive` after #392800; supplying a
`checks/clippy.nix` like this results in an infinite recursion error, as
the result of `checks/clippy.nix` is passed in as the `clippy` argument
instead of `pkgs.clippy`:

```nix
{
  stdenv,
  cargo,
  clippy,
}

stdenv.mkDerivation {
  # ...
  checkInputs = [ cargo clippy ];
  checkPhase = ''
    cargo clippy
  '';
  # ...
}
```

See: https://github.com/NixOS/nixpkgs/pull/392800
---
 lib/filesystem.nix | 111 +++++++++++++++++++++++++++++++++++----------
 1 file changed, 88 insertions(+), 23 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 750d47f8de18..efdd65772a01 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -293,11 +293,13 @@ in
     # Type
 
     ```
-    packagesFromDirectoryRecursive :: {
+    packagesFromDirectoryRecursive :: (args :: {
       callPackage :: Path -> {} -> a,
       newScope? :: AttrSet -> scope,
       directory :: Path,
-    } -> AttrSet
+      recurseIntoDirectory? :: (args -> AttrSet) -> args -> AttrSet,
+      recurseArgs? :: Any
+    }) -> AttrSet
     ```
 
     # Inputs
@@ -307,13 +309,36 @@ in
       It is typically the `callPackage` function, taken from either `pkgs` or a new scope corresponding to the `directory`.
 
     `newScope`
-    : If present, this function is used when recursing into a directory, to generate a new scope.
+    : If present, this function is used by the default `recurseIntoDirectory` to generate a new scope.
       The arguments are updated with the scope's `callPackage` and `newScope` functions, so packages can require
       anything in their scope, or in an ancestor of their scope.
+      This argument has no effect when `recurseIntoDirectory` is provided.
 
     `directory`
     : The directory to read package files from.
 
+    `recurseIntoDirectory`
+    : This argument is applied to the function which processes directories.
+    : Equivalently, this function takes `processDir` and `args`, and can modify arguments passed to `processDir`
+      (same as above) before calling it, as well as modify its output (which is then returned by `recurseIntoDirectory`).
+
+      :::{.note}
+      When `newScope` is set, the default `recurseIntoDirectory` is equivalent to:
+      ```nix
+      processDir: { newScope, ... }@args:
+        # create a new scope and mark it `recurseForDerivations`
+        lib.recurseIntoAttrs (lib.makeScope newScope (self:
+          # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
+          processDir (args // {
+            inherit (self) callPackage newScope;
+          })
+        ))
+      ```
+      :::
+
+    `recurseArgs`
+    : Optional argument, which can be hold data used by `recurseIntoDirectory`
+
     # Examples
     :::{.example}
     ## Basic use of `lib.packagesFromDirectoryRecursive`
@@ -356,12 +381,43 @@ in
     `a.nix` cannot directly take as inputs packages defined in a child directory, such as `b1`.
     :::
     ::::
+
+    :::{.example}
+    ## Mark with `recurseIntoAttrs` when recursing into a directory
+    ```nix
+    packagesFromDirectoryRecursive {
+      inherit (pkgs) callPackage;
+      directory = ./my-packages;
+
+      recurseIntoDirectory = processDir: args: lib.recurseIntoAttrs (processDir args);
+    }
+    ```
+    :::
+
+    :::{.example}
+    ## Express custom recursion behaviour with `recurseIntoDirectory`
+    For instance, only mark attrsets produced by `packagesFromDirectoryRecursive` with `recurseForDerivations`
+    if they (transitively) contain derivations.
+
+    ```nix
+    packagesFromDirectoryRecursive {
+      inherit (pkgs) callPackage;
+      directory = ./my-packages;
+
+      recurseIntoDirectory = processDir: args: let
+        result = processDir args;
+      in result // {
+        recurseForDerivations =
+          lib.any (child: lib.isDerivation child || child.recurseForDerivations or false) result;
+      };
+    }
+    ```
+    :::
   */
   packagesFromDirectoryRecursive =
     let
       inherit (lib)
         concatMapAttrs
-        id
         makeScope
         recurseIntoAttrs
         removeSuffix
@@ -402,11 +458,38 @@ in
               lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString path}
             ''
         ) (builtins.readDir directory);
+
+      defaultRecurse =
+        processDir: args:
+        if args ? newScope then
+          # Create a new scope and mark it `recurseForDerivations`.
+          # This lets the packages refer to each other.
+          # See:
+          #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
+          #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
+          recurseIntoAttrs (
+            makeScope args.newScope (
+              self:
+              # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
+              processDir (
+                args
+                // {
+                  inherit (self) callPackage newScope;
+                }
+              )
+            )
+          )
+        else
+          processDir args;
     in
     {
       callPackage,
       newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",
       directory,
+      # recurseIntoDirectory can modify the function used when processing directory entries
+      #  and recurseArgs can (optionally) hold data for its use ; see function documentation
+      recurseArgs ? throw "lib.packagesFromDirectoryRecursive: recurseArgs wasn't passed in args",
+      recurseIntoDirectory ? defaultRecurse,
     }@args:
     let
       defaultPath = directory + "/package.nix";
@@ -414,26 +497,8 @@ in
     if pathExists defaultPath then
       # if `${directory}/package.nix` exists, call it directly
       callPackage defaultPath { }
-    else if args ? newScope then
-      # Create a new scope and mark it `recurseForDerivations`.
-      # This lets the packages refer to each other.
-      # See:
-      #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
-      #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
-      recurseIntoAttrs (
-        makeScope newScope (
-          self:
-          # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
-          processDir (
-            args
-            // {
-              inherit (self) callPackage newScope;
-            }
-          )
-        )
-      )
     else
-      processDir args;
+      recurseIntoDirectory processDir args;
 
   /**
     Append `/default.nix` if the passed path is a directory.
