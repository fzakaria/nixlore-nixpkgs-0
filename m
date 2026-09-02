From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskell-modules: tell the compiler apart from the `ghc` library
Date: Wed, 02 Sep 2026 15:50:20 +0000
Message-ID: <559193.patch.d58b3152b9bd@nixpkgs.nixlore.dev>
In-Reply-To: <559193@nixpkgs.nixlore.dev>
References: <559193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559193/commits/d58b3152b9bd6e1d73dbb2529f1c7bd46e124fb0
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghc` is a Hackage package name: it is GHC's own API library, built from
`compiler/ghc.cabal`. A package set that builds GHC from its constituent
packages therefore has a real `ghc` *library* under that name, and every
package in the set would try to compile with it.

The two consumers of `ghc` want opposite values, and both are right:

  o `generic-builder`'s `ghc` argument -- "compile this package with" --
    wants the **compiler**. It now comes from `mkDerivationImpl`, which
    takes the new `compiler` binding rather than `self.ghc`.
  o a package's `ghc` *dependency* -- `ghc-bin`, `ghc-lib-parser` -- wants
    the **library**. `mkScope` keeps passing `scope.ghc` unchanged.

`compiler` is the function argument plus `withPackages`/`withHoogle`, which
is exactly what `self.ghc` used to be, and it is also exposed as
`_wrappers.ghc`. The `_` marks an attrset whose members are deliberately
off by one in platform: the set is indexed by the platform its libraries
are built for, while the compiler that builds them is build-hosted. That
off-by-one already exists in nixpkgs today, unnamed.

No existing overlay overrides `ghc`, so `self.ghc == compiler` everywhere
and this is a no-op for every current set. Confirmed by instantiating
against a worktree at the parent commit -- `haskellPackages.aeson`,
`haskellPackages.pandoc` and `haskell.packages.ghc984.lens` all produce
byte-identical derivations.

The `microhs` sites are deliberately untouched: there `ghc` really is the
mhs compiler.
---
 .../haskell-modules/configuration-nix.nix     |  2 +-
 .../haskell-modules/generic-builder.nix       |  6 +-
 .../haskell-modules/make-package-set.nix      | 55 +++++++++++++++----
 3 files changed, 50 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 4e2f8da62ee2..4d35053a0f42 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1301,7 +1301,7 @@ builtins.intersectAttrs super {
             # Prevent Makefile from calling cabal/Setup again
             "BUILDER=:"
             # Make Haskell build dependencies available
-            "GHC=${self.buildHaskellPackages.ghc.targetPrefix}ghc -global-package-db -package-db $setupPackageConfDir"
+            "GHC=${self.buildHaskellPackages._wrappers.ghc.targetPrefix}ghc -global-package-db -package-db $setupPackageConfDir"
           )
         '';
         installPhase = null;
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0170af29fd30..cfb954b97ae4 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -290,7 +290,11 @@ let
   #
   # Same as our GHC, unless we're cross, in which case it is native GHC with the
   # same version.
-  nativeGhc = buildHaskellPackages.ghc;
+  # `_wrappers.ghc`, not `buildHaskellPackages.ghc`: in a set that builds GHC
+  # from its own packages, the `ghc` attribute is the GHC *library*
+  # (`compiler/ghc.cabal`), not a compiler. For every other set the two are the
+  # same value.
+  nativeGhc = buildHaskellPackages._wrappers.ghc;
 
   # the target dir for haddock documentation
   docdir = docoutput: docoutput + "/share/doc/" + pname + "-" + version;
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index a958a937dd0b..0256e7d853be 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -53,10 +53,12 @@ let
   mkDerivationImpl = pkgs.callPackage builder (
     {
       inherit stdenv;
-      inherit (self)
-        buildHaskellPackages
-        ghc
-        ;
+      inherit (self) buildHaskellPackages;
+      # `compiler`, not `self.ghc`. In a set that builds GHC from its own
+      # packages, `self.ghc` is the `ghc` *library* -- `compiler/ghc.cabal`, a
+      # Hackage package name like any other -- and every package in the set
+      # would otherwise try to compile with it. See the note on `compiler`.
+      ghc = compiler;
       inherit (self.buildHaskellPackages) jailbreak-cabal;
     }
     // lib.optionalAttrs (!(ghc.isMhs or false)) {
@@ -157,6 +159,22 @@ let
     in
     lib.makeOverridable drvScope (auto // manualArgs);
 
+  # The compiler this set compiles with, as opposed to `self.ghc`, which is
+  # merely the attribute currently sitting at that name.
+  #
+  # `ghc` is a Hackage package name -- it is GHC's own API library, built from
+  # `compiler/ghc.cabal`. A set that builds GHC from its constituent packages
+  # therefore has a real `ghc` *library* under that name, and every package in
+  # the set would otherwise try to compile with it. Taking the compiler from
+  # the function argument instead of from `self` keeps the two apart.
+  #
+  # For every existing set this is exactly the value `self.ghc` already had, so
+  # behaviour is unchanged.
+  compiler = ghc // {
+    withPackages = self.ghcWithPackages;
+    withHoogle = self.ghcWithHoogle;
+  };
+
   mkScope =
     scope:
     let
@@ -172,6 +190,12 @@ let
         }
         // {
           # Don't splice these
+          #
+          # NB: `scope.ghc` here, deliberately. This is what a *package's* `ghc`
+          # argument resolves to, and a package that depends on `ghc` means the
+          # GHC API library -- `ghc-bin` is exactly that. The compiler goes to
+          # `generic-builder` through `mkDerivationImpl` instead; see the note
+          # on `compiler`.
           inherit (scope) ghc buildHaskellPackages;
         };
     in
@@ -205,7 +229,7 @@ let
       ''
         export HOME="$TMP"
         mkdir -p "$out"
-        cabal2nix --compiler=${self.ghc.haskellCompilerName} --system=${hostPlatform.config} ${sha256Arg} "${src}" ${extraCabal2nixOptions} > "$out/default.nix"
+        cabal2nix --compiler=${compiler.haskellCompilerName} --system=${hostPlatform.config} ${sha256Arg} "${src}" ${extraCabal2nixOptions} > "$out/default.nix"
       '';
 
   # Given a package name and version, e.g. name = "async", version = "2.2.4",
@@ -672,9 +696,18 @@ package-set { inherit pkgs lib callPackage; } self
       }
     );
 
-  ghc = ghc // {
-    withPackages = self.ghcWithPackages;
-    withHoogle = self.ghcWithHoogle;
+  # The compiler, as an attribute of the set. Kept as `ghc` for compatibility,
+  # and also exposed as `_wrappers.ghc`.
+  #
+  # These are not interchangeable once a set defines the GHC *library* -- see
+  # the note on `compiler` above `mkScope`. Anything that means "the compiler
+  # that builds this set" should say `_wrappers.ghc`; `ghc` may have been
+  # overlaid with the `ghc` package from Hackage.
+  ghc = compiler;
+
+  _wrappers = {
+    inherit compiler;
+    ghc = compiler;
   };
 
   wrapMhs = pkgs.callPackage ../compilers/microhs/wrapper.nix { };
@@ -773,11 +806,11 @@ package-set { inherit pkgs lib callPackage; } self
     configureFlags = drv.configureFlags or [ ] ++ [ "--ghc-option=-fllvm" ];
     buildTools =
       drv.buildTools or [ ]
-      ++ [ self.ghc.llvmPackages.llvm ]
+      ++ [ compiler.llvmPackages.llvm ]
       # GHC >= 9.10 needs LLVM specific assembler, i.e. clang
       # On Darwin clang is always required
-      ++ lib.optionals (lib.versionAtLeast self.ghc.version "9.10" || stdenv.hostPlatform.isDarwin) [
-        self.ghc.llvmPackages.clang
+      ++ lib.optionals (lib.versionAtLeast compiler.version "9.10" || stdenv.hostPlatform.isDarwin) [
+        compiler.llvmPackages.clang
       ];
   });
 }
