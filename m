From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskell-modules: let a bootstrapping package set force the splice
Date: Wed, 02 Sep 2026 15:50:21 +0000
Message-ID: <559193.patch.ce3c99facece@nixpkgs.nixlore.dev>
In-Reply-To: <559193@nixpkgs.nixlore.dev>
References: <559193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559193/commits/ce3c99facecef3b0adca9231ae857c4a3312e67d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Haskell set that bootstraps has a build set distinct from itself whatever
the platforms are doing: a staged GHC's stage2 is built by stage1 and compiles
its `Setup.hs` files with an earlier rung still, natively as much as cross.

`make-package-set` already splices `pkgsBuildHost = scope.buildHaskellPackages`,
and that is exactly the substitution such a set needs --
`setupHaskellDepends` and `libraryToolDepends` become `nativeBuildInputs`,
which resolve through `__spliced.buildHost`. But `splicePackages` skips the
work when `pkgs == buildPackages`, so on a native build the machinery is
switched off and the set gets its own copies: libraries the build compiler
cannot read, and tools it would have to build with the compiler under
construction.

So `alwaysSplice`, passed through to the `actuallySplice` argument added in
the previous commit. Off by default -- forcing the splice where the indices
really do coincide buys nothing and costs an attribute-set merge per package,
which is what the short-circuit exists to avoid.

No set in tree opts in as of this commit, so nothing changes:
`haskellPackages.aeson`, `pandoc` and `haskell.packages.ghc984.lens` are
untouched, as are their cross builds.

Claude-Session: https://claude.ai/code/session_01BwQR9EYka93ezNSwykVXN3
---
 pkgs/development/haskell-modules/default.nix  |  3 ++
 .../haskell-modules/make-package-set.nix      | 34 ++++++++++++++-----
 2 files changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 08ee6219edff..d7f0684cf454 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -6,6 +6,8 @@
   ghc,
   all-cabal-hashes,
   buildHaskellPackages,
+  # See `alwaysSplice` in ./make-package-set.nix.
+  alwaysSplice ? false,
   compilerConfig ? (self: super: { }),
   packageSetConfig ? (self: super: { }),
   overrides ? (self: super: { }),
@@ -33,6 +35,7 @@ let
       extensible-self
       all-cabal-hashes
       buildHaskellPackages
+      alwaysSplice
       ;
   };
 
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 0256e7d853be..6c20e1c7fb46 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -9,6 +9,21 @@
   # build-time uses.
   buildHaskellPackages,
 
+  # Splice the scope even when `pkgs == buildPackages`, where `splicePackages`
+  # would otherwise short-circuit to the identity.
+  #
+  # That short-circuit assumes the build set and this set coincide whenever the
+  # platforms do. For a set that bootstraps they do not: `ghc/ng`'s stage2 is
+  # built by stage1 and compiles its `Setup.hs` files with the tools rung,
+  # natively as much as cross. Without this, `setupHaskellDepends` and
+  # `libraryToolDepends` resolve to this set's own copies -- libraries the
+  # build compiler cannot read, and tools it would have to build with the
+  # compiler under construction.
+  #
+  # Off by default: forcing it where the indices genuinely coincide buys
+  # nothing and costs an attribute-set merge per package.
+  alwaysSplice ? false,
+
   # package-set used for non-haskell dependencies (all of nixpkgs)
   pkgs,
 
@@ -180,14 +195,17 @@ let
     let
       ps = pkgs.__splicedPackages;
       scopeSpliced =
-        pkgs.splicePackages {
-          pkgsBuildBuild = scope.buildHaskellPackages.buildHaskellPackages;
-          pkgsBuildHost = scope.buildHaskellPackages;
-          pkgsBuildTarget = { };
-          pkgsHostHost = { };
-          pkgsHostTarget = scope;
-          pkgsTargetTarget = { };
-        }
+        pkgs.splicePackages (
+          {
+            pkgsBuildBuild = scope.buildHaskellPackages.buildHaskellPackages;
+            pkgsBuildHost = scope.buildHaskellPackages;
+            pkgsBuildTarget = { };
+            pkgsHostHost = { };
+            pkgsHostTarget = scope;
+            pkgsTargetTarget = { };
+          }
+          // lib.optionalAttrs alwaysSplice { actuallySplice = true; }
+        )
         // {
           # Don't splice these
           #
