From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] zig: handle lazy dependencies in fetcher
Date: Sat, 30 Aug 2025 06:09:39 +0000
Message-ID: <438523.patch.8d47ee20002d@nixpkgs.nixlore.dev>
In-Reply-To: <438523@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523/commits/8d47ee20002d163d28c42e2bedef34ee3f6157dd
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to 0.15.1, the --fetch=all flag did not exist to eagerly fetch
all dependencies, including lazy ones.

This adds a parameter to the Zig fetcher to turn this behavior on
for pre-0.15.1 Zig builds, and defaults to always fetching all
dependencies for Zig versions afterwards.

This fetching behavior should not be a default, since some packages
have dependencies that require different Zig versions than the base
package, oddly enough.

If a package has the (probably rare) behavior of mixing lazy
dependencies and different Zig versions amongst those dependencies,
then this workaround may not work at all, and the toolchain should
ideally be updated anyway.

Additionally, this commit allows passing through patches that are
required for building dependencies by using stdenv.mkDerivation
to build the packages directory instead of pkgs.runCommand.
---
 pkgs/development/compilers/zig/fetcher.nix  | 89 ++++++++++++++++++---
 pkgs/development/compilers/zig/passthru.nix |  2 +-
 2 files changed, 77 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index abb8acaa0838..a8678cbc0a30 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -1,7 +1,7 @@
 {
   lib,
+  stdenv,
   zig,
-  runCommand,
 }:
 {
   pname,
@@ -9,24 +9,87 @@
   name ? "${pname}-${version}",
   src,
   hash ? lib.fakeHash,
+  manuallyFetchLazyDeps ? false,
+  ...
 }@args:
-runCommand "${name}-zig-deps"
+
+assert if manuallyFetchLazyDeps then !(lib.versionAtLeast zig.version "0.15") else true;
+
+let
+  fetchCommand =
+    if lib.versionAtLeast zig.version "0.15" then
+      ''
+        TERM=dumb zig build --fetch=all
+      ''
+    else if !manuallyFetchLazyDeps then
+      ''
+        TERM=dumb zig build --fetch
+      ''
+    else
+      ''
+        manuallyFetchLazyDeps .
+      '';
+in
+stdenv.mkDerivation (
   {
-    inherit (args) src;
+    name = "${name}-zig-deps";
+    inherit src;
 
     nativeBuildInputs = [ zig ];
 
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+
+      package_dirs_checked=()
+
+      # Manually try to recursively fetch all dependencies
+      # by stripping the .lazy = true from build.zig.zon
+      # manifests.
+      #
+      # This workaround fails if dependencies rely on diifferent
+      # Zig versions.
+      #
+      # This should not be used for post-0.15, since the
+      # --fetch=all flag exists.
+      function manuallyFetchLazyDeps() {
+        package="$1"
+
+        if [[ "''${package_dirs_checked[*]}" =~ $package ]]; then
+          return 0
+        fi
+        package_dirs_checked+=("$package")
+
+        if [ -e "$package/build.zig.zon" ]; then
+          sed -i '/^\s*\.lazy\s*=\s*true\s*,\s*$/d' "$package/build.zig.zon"
+
+          cd "$package" || exit 1
+          TERM=dumb zig build --fetch
+          for dir in "$ZIG_GLOBAL_CACHE_DIR"/p/*; do
+            manuallyFetchLazyDeps "$dir"
+          done
+        fi
+      }
+
+      ${fetchCommand}
+
+      runHook postBuild
+    '';
+
+    dontFixup = true;
+
+    installPhase = ''
+      runHook preInstall
+      mv $ZIG_GLOBAL_CACHE_DIR/p $out
+      runHook postInstall
+    '';
+
     outputHashAlgo = null;
     outputHashMode = "recursive";
     outputHash = hash;
   }
-  ''
-    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
-
-    runHook unpackPhase
-
-    cd $sourceRoot
-    zig build --fetch
-
-    mv $ZIG_GLOBAL_CACHE_DIR/p $out
-  ''
+  // args
+)
diff --git a/pkgs/development/compilers/zig/passthru.nix b/pkgs/development/compilers/zig/passthru.nix
index dbe371008f48..04352b6ca3df 100644
--- a/pkgs/development/compilers/zig/passthru.nix
+++ b/pkgs/development/compilers/zig/passthru.nix
@@ -27,5 +27,5 @@
 
   stdenv = overrideCC stdenv zig.cc;
 
-  fetchDeps = callPackage ./fetcher.nix { inherit zig; };
+  fetchDeps = callPackage ./fetcher.nix { inherit zig stdenv; };
 }
