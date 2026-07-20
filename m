From: "Enjeck C." <patrathewhiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] doc: fix grammatical errors
Date: Mon, 20 Jul 2026 03:13:23 +0000
Message-ID: <543687.patch.1d7f1ae13b2a@nixpkgs.nixlore.dev>
In-Reply-To: <543687@nixpkgs.nixlore.dev>
References: <543687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543687/commits/1d7f1ae13b2a1aa47637cb4df2d5da0916969b66
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 55 ++++++++++-----------
 1 file changed, 27 insertions(+), 28 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index c45f786efc0d..55f4bca99b93 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -15,10 +15,10 @@ effort and to improve performance. (More details in the subsection
 The compiler and most build tools are exposed at the top level:
 
 * `ghc` is the default version of GHC
-* Language specific tools: `cabal-install`, `stack`, `hpack`, …
+* Language-specific tools: `cabal-install`, `stack`, `hpack`, …
 
 Many “normal” user-facing packages written in Haskell, like `niv` or `cachix`,
-are also exposed at the top level, and there is nothing Haskell specific to
+are also exposed at the top level, and there is nothing Haskell-specific to
 installing and using them.
 
 All of these packages are originally defined in the `haskellPackages` package set.
@@ -30,12 +30,11 @@ See [](#chap-language-support) for techniques to explore package sets.
 
 The `haskellPackages` set includes at least one version of every package from [Hackage](https://hackage.haskell.org/) as well as some manually injected packages.
 
-The attribute names in `haskellPackages` always correspond with their name on
+The attribute names in `haskellPackages` always correspond to their names on
 Hackage. Since Hackage allows names that are not valid Nix without escaping,
 you need to take care when handling attribute names like `3dmodels`.
 
-For packages that are part of [Stackage] (a curated set of known to be
-compatible packages), Nixpkgs uses the version prescribed by a Stackage snapshot
+For packages that are part of [Stackage] (a curated set of compatible packages), Nixpkgs uses the version prescribed by a Stackage snapshot
 (usually the current LTS snapshot) as the default version. For all other packages Nixpkgs uses the latest version from [Hackage](https://hackage.org) (the repository of
 all open source Haskell packages). See [](#haskell-available-versions) for a few more details on this.
 
@@ -64,13 +63,13 @@ Every package set also re-exposes the GHC used to build its packages as `haskell
 ### Available package versions {#haskell-available-versions}
 
 Nixpkgs aims for a “blessed” package set which only contains one version of each
-package, like [Stackage], which is a curated set of known to be compatible
+package, like [Stackage], which is a curated set of known-to-be-compatible
 packages. Nixpkgs uses the version information from Stackage snapshots and extends it
 with more packages. Normally in Nixpkgs the number of building Haskell packages
 is roughly two to three times the size of Stackage. For choosing the version to
 use for a certain package Nixpkgs uses the following rules:
 
-1. By default, for `haskellPackages.foo` is the newest version of the package
+1. By default, `haskellPackages.foo` is the newest version of the package
 `foo` found on [Hackage](https://hackage.org), which is the central registry
 of all open source Haskell packages. Nixpkgs contains a reference to a pinned
 Hackage snapshot, thus Nixpkgs uses the state of Hackage as of the last time it
@@ -81,14 +80,14 @@ default version for that package.](https://github.com/NixOS/nixpkgs/blob/haskell
 3. For some packages that are not on Stackage, Nixpkgs has [manual
 overrides to set the default version to a version older than the newest on
 Hackage.](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml)
-4. For all packages, for which the newest Hackage version is not the default
+4. For all packages for which the newest Hackage version is not the default
 version, there is also a `haskellPackages.foo_x_y_z` package with the
-newest version. The `x_y_z` part encodes the version with dots replaced by
-underscores. When the newest version changes by a new release to Hackage the
+newest version. The `x_y_z` part encodes the version, with dots replaced by
+underscores. When the newest version changes with a new release to Hackage, the
 old package disappears under that name and is replaced by a newer one under
-the name with the new version. The package name including the version also disappears when the default version e.g. from Stackage catches up with the
-newest version from Hackage. E.g. if `haskellPackages.foo` gets updated from
-1.0.0 to 1.1.0 the package `haskellPackages.foo_1_1_0` becomes obsolete and
+the name with the new version. The package name including the version also disappears when the default version, e.g., from Stackage, catches up with the
+newest version from Hackage. E.g., if `haskellPackages.foo` gets updated from
+1.0.0 to 1.1.0, the package `haskellPackages.foo_1_1_0` becomes obsolete and
 gets dropped.
 5. For some packages, Nixpkgs also [manually adds other `haskellPackages.foo_x_y_z`
 versions](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml),
@@ -101,7 +100,7 @@ set update.
 them to the docs. -->
 
 All `haskell.packages.*` package sets use the same package descriptions and the same sets
-of versions by default. There are however GHC version specific override `.nix`
+of versions by default. There are however GHC-version-specific override `.nix`
 files to loosen this.
 
 ### Dependency resolution {#haskell-dependency-resolution}
@@ -113,13 +112,13 @@ exactly one version. Those versions need to satisfy all the version constraints
 given in the `.cabal` file of your package and all its dependencies.
 
 The [Haskell builder in Nixpkgs](#haskell-mkderivation) does no such thing.
-It takes as input packages with names of the desired dependencies
-and checks whether they fulfill the version bounds and fails if they don’t
-(by default, see `jailbreak` to circumvent this).
+It takes as input packages with the names of the desired dependencies
+and checks whether they fulfill the version bounds, and fails if they don’t
+(by default; see `jailbreak` to circumvent this).
 
 The `haskellPackages.callPackage` function does the package resolution.
-It uses, e.g., `haskellPackages.aeson`which has the default version as
-described above for a package input of name `aeson`. (More general:
+It uses, e.g., `haskellPackages.aeson` which has the default version as
+described above for a package input of name `aeson`. (More generally:
 `<packages>.callPackage f` calls `f` with named inputs provided from the
 package set `<packages>`.)
 While this is the default behavior, it is possible to override the dependencies
@@ -286,7 +285,7 @@ package. Disabled by default.
 : Whether to build static libraries. Enabled by default if supported.
 
 `enableDeadCodeElimination`
-: Whether to enable linker based dead code elimination in GHC.
+: Whether to enable linker-based dead code elimination in GHC.
 Enabled by default if supported.
 
 `enableHsc2hsViaAsm`
@@ -506,7 +505,7 @@ modules.
 
 For more detail on how to store and use incremental build products, see
 [Gabriella Gonzalez’ blog post “Nixpkgs support for incremental Haskell
-builds”.][incremental-builds] motivation behind this feature.
+builds”][incremental-builds] for the motivation behind this feature.
 
 An incremental build for [the `turtle` package][turtle] can be performed like
 so:
@@ -571,7 +570,7 @@ The environment contains a GHC which is set up so it finds all
 dependencies of `random`. This environment does not mirror
 the environment used to build the package. It is a convenient tool for development and simple debugging. `env` relies on the `ghcWithPackages`
 wrapper which automatically injects a pre-populated package-db into every
-GHC invocation. In contrast, using `nix-shell -A haskellPackages.random` does not result in an environment in which the dependencies are in GHCs package
+GHC invocation. In contrast, using `nix-shell -A haskellPackages.random` does not result in an environment in which the dependencies are in GHC's package
 database. Instead, the Haskell builder passes in all dependencies explicitly
 via configure flags.
 
@@ -585,7 +584,7 @@ via [](#haskell-shellFor).
 When using `cabal-install` for dependency resolution, take care to achieve build purity. `cabal-install` finds and uses all
 dependencies installed from the packages `env` via Nix. It may also consult Hackage to download and compile dependencies if it cannot find a valid build plan locally. To prevent this you can either never run
 `cabal update`, remove the cabal database from your `~/.cabal` folder or run
-`cabal` with `--offline`. Note though, that for some usecases `cabal2nix` needs
+`cabal` with `--offline`. Note though, that for some use cases `cabal2nix` needs
 the local Hackage db.
 
 Often you won't work on a package that is already part of `haskellPackages` or
@@ -629,7 +628,7 @@ development environment inside `nix-shell`:
 : This argument is used to select the packages for which to build the
 development environment. This is a function that takes a Haskell package
 set and returns a list of packages. `shellFor` passes the used package set to
-this function and include all dependencies of the returned package in the build
+this function and includes all dependencies of the returned packages in the build
 environment. This means you can reuse Nix expressions of packages included in
 nixpkgs, but also use local Nix expressions like this: `hpkgs: [
 (hpkgs.callPackage ./my-project.nix { }) ]`.
@@ -741,7 +740,7 @@ version used by the project you are working on (by asking e.g. cabal or
 stack) and picks the appropriate versioned binary from your path.
 
 Be careful when installing HLS globally and using a pinned nixpkgs for a
-Haskell project in a `nix-shell`. If the Nixpkgs versions deviate to much
+Haskell project in a `nix-shell`. If the Nixpkgs versions deviate too much
 (e.g., use different `glibc` versions) the `haskell-language-server-?.?.?`
 executable tries to detect these situations and refuses to start. It is
 recommended to obtain HLS via `nix-shell` from the Nixpkgs version pinned in
@@ -749,8 +748,8 @@ there instead.
 
 The top level `pkgs.haskell-language-server` attribute is just a convenience
 wrapper to make it possible to install HLS for multiple GHC versions at the
-same time. If you know, that you only use one GHC version, e.g., in a project
-specific `nix-shell` you can use
+same time. If you know that you only use one GHC version, e.g., in a project-specific
+`nix-shell`, you can use
 `pkgs.haskellPackages.haskell-language-server` or
 `pkgs.haskell.packages.*.haskell-language-server` from the package set you use.
 
@@ -1111,7 +1110,7 @@ Some library functions depend on packages from the Haskell package sets. Thus th
 exposed from those instead of from `haskell.lib.compose` which can only access what is
 passed directly to it. When using the functions below, make sure that you are obtaining them
 from the same package set (`haskellPackages`, `haskell.packages.ghc948` etc.) as the packages
-you are working with or – even better – from the `self`/`final` fix point of your overlay to
+you are working with or – even better – from the `self`/`final` fixpoint of your overlay to
 `haskellPackages`.
 
 Note: Some functions like `shellFor` that are not intended for overriding per se, are omitted
