From: "northshaur" <shaur@northwoodspace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: link dependencies with one ln and cat per 256 paths
Date: Fri, 20 Nov 2026 22:07:54 +0000
Message-ID: <591030.patch.6e21c93f6ce5@nixpkgs.nixlore.dev>
In-Reply-To: <591030@nixpkgs.nixlore.dev>
References: <591030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591030/commits/6e21c93f6ce5788a4505af708fbb73608a726312
X-GitHub-Login: northshaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configurePhase was spawning multiple ln and cat processes for every transitive dependency. Because process spawns are slow on Darwin, a crate with a few hundred transitive deps was spending ~8s here before rustc even started which was longer than most crates take to build. This compounded since every crate in the graph had to do the same thing.

This switches to collecting the library and link-file paths with bash builtins so we only run ln and cat once per 256 paths. Behavior and link flags are the same, except we no longer leave dangling *.so/*.dylib symlinks behind from unmatched globs.

Why 256: a single call with every path would eventually hit ARG_MAX, the kernel limit on the total size of a process's arguments and environment (1 MiB on Darwin, 2 MiB by default on Linux). Dependency paths are usually under 200 bytes, so a batch of 256 is around 50 KiB, which leaves plenty of room for the environment, while already cutting process spawns 256-fold. If ln or cat ever fails with "Argument list too long" (E2BIG), lower dependencyBatchSize in configure-crate.nix.

The manyDependencies test builds a crate with 257 dependencies, so linking takes two batches. It fails if any batch is dropped.

Assisted-by: Claude Code (Claude Opus 5.5, Claude Fable 5.2)
---
 .../rust/build-rust-crate/configure-crate.nix | 68 +++++++++++++++----
 .../rust/build-rust-crate/test/default.nix    | 43 ++++++++++++
 2 files changed, 97 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index 6d7b530454d9..d74a117d864a 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -72,17 +72,55 @@ in
 
   runHook preConfigure
 
-  symlink_dependency() {
-    # $1 is the nix-store path of a dependency
-    # $2 is the target path
+  # Adds the libraries and link flags of the dependency at nix-store
+  # path $1 to dependencyLibs and dependencyLinks. Libraries are keyed
+  # by file name so that a later dependency wins, as `ln -f` did when
+  # each dependency was linked on its own.
+  collect_dependency() {
     i=$1
-    ln -s -f $i/lib/*.rlib $2 #*/
-    ln -s -f $i/lib/*.so $i/lib/*.dylib $2 #*/
+    local lib
+    for lib in $i/lib/*.rlib $i/lib/*.so $i/lib/*.dylib; do
+      if [ -e "$lib" ]; then
+        dependencyLibs[''${lib##*/}]=$lib
+      fi
+    done
+    if [ -e "$i/lib/link" ]; then
+      dependencyLinks+=("$i/lib/link")
+    fi
     if [ -e $i/env ]; then
         source $i/env
     fi
   }
 
+  # Dependencies are linked with one ln and cat per batch instead of
+  # one per dependency, because spawning processes is slow on Darwin.
+  # A batch of 256 paths is about 50 KiB of arguments, far below
+  # ARG_MAX (1 MiB on Darwin, 2 MiB by default on Linux, shared with
+  # the environment), while already cutting process spawns 256-fold.
+  # If ln or cat fails with "Argument list too long" (E2BIG), lower
+  # this number.
+  dependencyBatchSize=256
+
+  # Usage: link_dependency_libs <directory> <library>...
+  link_dependency_libs() {
+    local dir=$1
+    shift
+    while (( $# )); do
+      ln -s -f "''${@:1:dependencyBatchSize}" "$dir"
+      shift $(( $# < dependencyBatchSize ? $# : dependencyBatchSize ))
+    done
+  }
+
+  # Usage: append_dependency_links <file> <link file>...
+  append_dependency_links() {
+    local file=$1
+    shift
+    while (( $# )); do
+      cat "''${@:1:dependencyBatchSize}" >> "$file"
+      shift $(( $# < dependencyBatchSize ? $# : dependencyBatchSize ))
+    done
+  }
+
   # The following steps set up the dependencies of the crate. Two
   # kinds of dependencies are distinguished: build dependencies
   # (used by the build script) and crate dependencies. For each
@@ -106,21 +144,23 @@ in
   echo ${extraLinkFlags} > target/link.final
 
   # Prepare crate dependencies
+  declare -A dependencyLibs=()
+  dependencyLinks=()
   for i in ${completeDepsDir}; do
-    symlink_dependency $i target/deps
-    if [ -e "$i/lib/link" ]; then
-      cat $i/lib/link >> target/link
-      cat $i/lib/link >> target/link.final
-    fi
+    collect_dependency $i
   done
+  link_dependency_libs target/deps "''${dependencyLibs[@]}"
+  append_dependency_links target/link "''${dependencyLinks[@]}"
+  append_dependency_links target/link.final "''${dependencyLinks[@]}"
 
   # Prepare crate build dependencies that are used for the build script.
+  dependencyLibs=()
+  dependencyLinks=()
   for i in ${completeBuildDepsDir}; do
-    symlink_dependency $i target/buildDeps
-    if [ -e "$i/lib/link" ]; then
-      cat $i/lib/link >> target/link.build
-    fi
+    collect_dependency $i
   done
+  link_dependency_libs target/buildDeps "''${dependencyLibs[@]}"
+  append_dependency_links target/link.build "''${dependencyLinks[@]}"
 
   # Remove duplicate linker flags from the build dependencies.
   if [[ -e target/link.build ]]; then
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index c7fe6f461d01..d126736df991 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -1237,6 +1237,49 @@ rec {
               ''
           );
 
+      # configure-crate.nix links dependencies in batches of
+      # dependencyBatchSize (256). The manydeps crate depends on one more
+      # leaf than that, so its libraries and link files take two batches.
+      # The binary only builds if every leaf rlib reached target/deps,
+      # because rustc loads all crates that manydeps uses, and the link
+      # file of manydeps has to keep the flag of every leaf.
+      manyDependencies =
+        let
+          leafCount = 257;
+          leafName = n: "leaf${toString n}";
+          leaves = lib.genList (
+            n:
+            mkHostCrate {
+              crateName = leafName n;
+              src = mkLib "src/lib.rs";
+              extraLinkFlags = [ "-L ${leafName n}" ];
+            }
+          ) leafCount;
+          libCrate = mkHostCrate {
+            crateName = "manydeps";
+            dependencies = leaves;
+            src = mkFile "src/lib.rs" ''
+              ${lib.concatMapStrings (n: "extern crate ${leafName n};\n") (lib.range 0 (leafCount - 1))}
+              pub fn test() -> i32 { ${leafName 0}::test() }
+            '';
+          };
+          binCrate = mkHostCrate {
+            crateName = "manydepsbin";
+            dependencies = [ libCrate ];
+            src = mkBinExtern "src/main.rs" "manydeps";
+          };
+        in
+        runCommand "run-manyDependencies" { } ''
+          test "$(grep -c '^-L leaf' ${libCrate.lib}/lib/link)" -eq ${toString leafCount}
+          ${
+            if stdenv.hostPlatform == stdenv.buildPlatform then
+              "${binCrate}/bin/manydepsbin"
+            else
+              "test -x ${binCrate}/bin/manydepsbin"
+          }
+          touch $out
+        '';
+
       # Test that propagatedBuildInputs declared in a crate override are
       # collected by completePropagatedBuildInputs and propagate transitively
       # to all crates that depend on it.
