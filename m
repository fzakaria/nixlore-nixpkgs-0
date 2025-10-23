From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] various: refresh outdated nixos.org links
Date: Thu, 23 Oct 2025 06:35:44 +0000
Message-ID: <454790.patch.977d753e252c@nixpkgs.nixlore.dev>
In-Reply-To: <454790@nixpkgs.nixlore.dev>
References: <454790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454790/commits/977d753e252c8052559c71b37424c72ce2d910ff
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automated with:
  rg --hidden -l -0 'nixos.org/nix(os|pkgs)/manual' | xargs --null sed -i --regexp-extended -e '/nixos.org\/(nixos|nixpkgs)\/manual/s/(nixos.org)\/(nixos|nixpkgs)\/(manual)(\/index.html)?/\1\/\3\/\2\/stable/g'
---
 .editorconfig                                 |  2 +-
 CONTRIBUTING.md                               |  2 +-
 README.md                                     |  4 ++--
 default.nix                                   |  2 +-
 doc/build-helpers/testers.chapter.md          |  4 ++--
 doc/doc-support/epub.nix                      |  2 +-
 doc/preface.chapter.md                        |  2 +-
 .../adding-custom-packages.section.md         |  4 ++--
 .../configuration/linux-kernel.chapter.md     |  4 ++--
 nixos/doc/manual/default.nix                  |  2 +-
 .../option-declarations.section.md            |  6 +++---
 nixos/doc/manual/preface.md                   |  2 +-
 .../manual/release-notes/rl-1509.section.md   |  4 ++--
 .../manual/release-notes/rl-1703.section.md   |  8 ++++----
 .../manual/release-notes/rl-1709.section.md   |  2 +-
 .../manual/release-notes/rl-2009.section.md   |  2 +-
 nixos/modules/programs/zsh/oh-my-zsh.md       |  2 +-
 nixos/modules/services/editors/emacs.md       |  4 ++--
 nixos/tests/mattermost/default.nix            | 20 +++++++++----------
 nixos/tests/strongswan-swanctl.nix            |  2 +-
 pkgs/README.md                                |  2 +-
 .../networking/irc/weechat/default.nix        |  2 +-
 pkgs/by-name/ay/ayatana-webmail/package.nix   |  2 +-
 pkgs/by-name/bu/bubblemail/package.nix        |  2 +-
 .../compilers/elm/packages/README.md          |  2 +-
 .../libraries/libextractor/default.nix        |  2 +-
 .../python-modules/deep-chainmap/default.nix  |  2 +-
 .../development/r-modules/wrapper-rstudio.nix |  2 +-
 pkgs/stdenv/generic/make-derivation.nix       |  4 ++--
 .../tools/typesetting/tex/texlive/default.nix |  2 +-
 pkgs/top-level/all-packages.nix               |  4 ++--
 31 files changed, 53 insertions(+), 53 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index 6972df7013d6..3222a5a628f5 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -21,7 +21,7 @@ trim_trailing_whitespace = unset
 [.version]
 insert_final_newline = false
 
-# see https://nixos.org/nixpkgs/manual/#chap-conventions
+# see https://nixos.org/manual/nixpkgs/stable/#chap-conventions
 
 [*.{bash,css,js,json,lock,md,nix,pl,pm,py,rb,sh,xml}]
 indent_style = space
diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index d7a59925f5b0..fb3e3182c734 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -167,7 +167,7 @@ Only check the platforms you tested the build on in this section.
 Packages with automated tests are likely merged quicker, because they don’t require as much manual testing.
 If there are existing tests for the package, they should be run.
 NixOS tests can only be run on linux.
-For more details on writing and running tests, see the [section in the NixOS manual](https://nixos.org/nixos/manual/index.html#sec-nixos-tests).
+For more details on writing and running tests, see the [section in the NixOS manual](https://nixos.org/manual/nixos/stable#sec-nixos-tests).
 
 #### Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
 
diff --git a/README.md b/README.md
index 531af2643e5d..ffb95d5c9e96 100644
--- a/README.md
+++ b/README.md
@@ -18,8 +18,8 @@ It also implements [NixOS](https://nixos.org/nixos/), a purely-functional Linux
 
 # Manuals
 
-* [NixOS Manual](https://nixos.org/nixos/manual) - how to install, configure, and maintain a purely-functional Linux distribution
-* [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
+* [NixOS Manual](https://nixos.org/manual/nixos/stable) - how to install, configure, and maintain a purely-functional Linux distribution
+* [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
 * [Nix Package Manager Manual](https://nixos.org/nix/manual) - how to write Nix expressions (programs), and how to use Nix command line tools
 
 # Community
diff --git a/default.nix b/default.nix
index 5f759c13014d..6f0ded7424bd 100644
--- a/default.nix
+++ b/default.nix
@@ -22,7 +22,7 @@ if missingFeatures != [ ] then
           curl -L https://nixos.org/nix/install | sh
 
     For more information, please see the NixOS release notes at
-    https://nixos.org/nixos/manual or locally at
+    https://nixos.org/manual/nixos/stable or locally at
     ${toString ./nixos/doc/manual/release-notes}.
 
     If you need further help, see https://nixos.org/nixos/support.html
diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 49407c6e9b8e..193834b1774c 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -679,13 +679,13 @@ Run a NixOS VM network test using this evaluation of Nixpkgs.
 
 NOTE: This function is primarily for external use. NixOS itself uses `make-test-python.nix` directly. Packages defined in Nixpkgs [reuse NixOS tests via `nixosTests`, plural](#ssec-nixos-tests-linking).
 
-It is mostly equivalent to the function `import ./make-test-python.nix` from the [NixOS manual](https://nixos.org/nixos/manual/index.html#sec-nixos-tests), except that the current application of Nixpkgs (`pkgs`) will be used, instead of letting NixOS invoke Nixpkgs anew.
+It is mostly equivalent to the function `import ./make-test-python.nix` from the [NixOS manual](https://nixos.org/manual/nixos/stable#sec-nixos-tests), except that the current application of Nixpkgs (`pkgs`) will be used, instead of letting NixOS invoke Nixpkgs anew.
 
 If a test machine needs to set NixOS options under `nixpkgs`, it must set only the `nixpkgs.pkgs` option.
 
 ### Parameter {#tester-nixosTest-parameter}
 
-A [NixOS VM test network](https://nixos.org/nixos/manual/index.html#sec-nixos-tests), or path to it. Example:
+A [NixOS VM test network](https://nixos.org/manual/nixos/stable#sec-nixos-tests), or path to it. Example:
 
 ```nix
 {
diff --git a/doc/doc-support/epub.nix b/doc/doc-support/epub.nix
index 2b8d6b5f2470..3126c3bfd5d8 100644
--- a/doc/doc-support/epub.nix
+++ b/doc/doc-support/epub.nix
@@ -26,7 +26,7 @@ runCommand "manual.epub"
           <title>Temporarily unavailable</title>
           <para>
             The Nixpkgs manual is currently not available in EPUB format,
-            please use the <link xlink:href="https://nixos.org/nixpkgs/manual">HTML manual</link>
+            please use the <link xlink:href="https://nixos.org/manual/nixpkgs/stable">HTML manual</link>
             instead.
           </para>
           <para>
diff --git a/doc/preface.chapter.md b/doc/preface.chapter.md
index 5b4c54ef4cd6..296872d1552f 100644
--- a/doc/preface.chapter.md
+++ b/doc/preface.chapter.md
@@ -21,7 +21,7 @@ To discover other kinds of documentation:
 Nix expressions describe how to build packages from source and are collected in
 the [Nixpkgs repository](https://github.com/NixOS/nixpkgs). Also included in the
 collection are Nix expressions for
-[NixOS modules](https://nixos.org/nixos/manual/index.html#sec-writing-modules).
+[NixOS modules](https://nixos.org/manual/nixos/stable#sec-writing-modules).
 With these expressions the Nix package manager can build binary packages.
 
 Packages, including the Nix packages collection, are distributed through
diff --git a/nixos/doc/manual/configuration/adding-custom-packages.section.md b/nixos/doc/manual/configuration/adding-custom-packages.section.md
index 221f4ad526cc..54fdde0dd7fd 100644
--- a/nixos/doc/manual/configuration/adding-custom-packages.section.md
+++ b/nixos/doc/manual/configuration/adding-custom-packages.section.md
@@ -12,7 +12,7 @@ This can be done either in-tree or out-of-tree. For an in-tree build, you can
 clone the Nixpkgs repository, add the package to your clone, and (optionally)
 submit a patch or pull request to have it accepted into the main Nixpkgs
 repository. This is described in detail in the [Nixpkgs
-manual](https://nixos.org/nixpkgs/manual). In short, you clone Nixpkgs:
+manual](https://nixos.org/manual/nixpkgs/stable). In short, you clone Nixpkgs:
 
 ```ShellSession
 $ git clone https://github.com/NixOS/nixpkgs
@@ -115,5 +115,5 @@ If there are shared libraries missing add them with
 
 To make other pre-built executables work on NixOS, you need to package them
 with Nix and special helpers like `autoPatchelfHook` or `buildFHSEnv`. See
-the [Nixpkgs manual](https://nixos.org/nixpkgs/manual) for details. This
+the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable) for details. This
 is complex and often doing a source build is easier.
diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
index 2046fd38d291..58116e20e348 100644
--- a/nixos/doc/manual/configuration/linux-kernel.chapter.md
+++ b/nixos/doc/manual/configuration/linux-kernel.chapter.md
@@ -100,7 +100,7 @@ available parameters, run `sysctl -a`.
 
 ## Building a custom kernel {#sec-linux-config-customizing}
 
-Please refer to the Nixpkgs manual for the various ways of [building a custom kernel](https://nixos.org/nixpkgs/manual#sec-linux-kernel).
+Please refer to the Nixpkgs manual for the various ways of [building a custom kernel](https://nixos.org/manual/nixpkgs/stable#sec-linux-kernel).
 
 To use your custom kernel package in your NixOS configuration, set
 
@@ -130,7 +130,7 @@ can be enabled. In a NixOS configuration, set:
 
 ## Developing kernel modules {#sec-linux-config-developing-modules}
 
-This section was moved to the [Nixpkgs manual](https://nixos.org/nixpkgs/manual#sec-linux-kernel-developing-modules).
+This section was moved to the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable#sec-linux-kernel-developing-modules).
 
 ## ZFS {#sec-linux-zfs}
 
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index b552986f526b..e557f4853515 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -239,7 +239,7 @@ rec {
               <title>Temporarily unavailable</title>
               <para>
                 The NixOS manual is currently not available in EPUB format,
-                please use the <link xlink:href="https://nixos.org/nixos/manual">HTML manual</link>
+                please use the <link xlink:href="https://nixos.org/manual/nixos/stable">HTML manual</link>
                 instead.
               </para>
               <para>
diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
index e7755d22b20b..75ff34a41d3e 100644
--- a/nixos/doc/manual/development/option-declarations.section.md
+++ b/nixos/doc/manual/development/option-declarations.section.md
@@ -20,7 +20,7 @@ looks like this:
 
 The attribute names within the `name` attribute path must be camel
 cased in general but should, as an exception, match the [ package
-attribute name](https://nixos.org/nixpkgs/manual/#sec-package-naming)
+attribute name](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming)
 when referencing a Nixpkgs package. For example, the option
 `services.nix-serve.bindAddress` references the `nix-serve` Nixpkgs
 package.
@@ -48,7 +48,7 @@ The function `mkOption` accepts the following arguments.
     on other values or packages.
     Use `lib.literalExpression` for a Nix expression, `lib.literalMD` for
     a plain English description in [Nixpkgs-flavored Markdown](
-    https://nixos.org/nixpkgs/manual/#sec-contributing-markup) format.
+    https://nixos.org/manual/nixpkgs/stable/#sec-contributing-markup) format.
 
 `example`
 
@@ -59,7 +59,7 @@ The function `mkOption` accepts the following arguments.
 `description`
 
 :   A textual description of the option in [Nixpkgs-flavored Markdown](
-    https://nixos.org/nixpkgs/manual/#sec-contributing-markup) format that will be
+    https://nixos.org/manual/nixpkgs/stable/#sec-contributing-markup) format that will be
     included in the NixOS manual.
 
 ## Utility functions for common option patterns {#sec-option-declarations-util}
diff --git a/nixos/doc/manual/preface.md b/nixos/doc/manual/preface.md
index b33af979c5a9..6ccb9a1ea1c8 100644
--- a/nixos/doc/manual/preface.md
+++ b/nixos/doc/manual/preface.md
@@ -2,7 +2,7 @@
 
 This manual describes how to install, use and extend NixOS, a Linux distribution based on the purely functional package management system [Nix](https://nixos.org/nix), that is composed using modules and packages defined in the [Nixpkgs](https://nixos.org/nixpkgs) project.
 
-Additional information regarding the Nix package manager and the Nixpkgs project can be found in respectively the [Nix manual](https://nixos.org/nix/manual) and the [Nixpkgs manual](https://nixos.org/nixpkgs/manual).
+Additional information regarding the Nix package manager and the Nixpkgs project can be found in respectively the [Nix manual](https://nixos.org/nix/manual) and the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable).
 
 If you encounter problems, please report them on the [`Discourse`](https://discourse.nixos.org), the [Matrix room](https://matrix.to/#/%23nix:nixos.org), or on the [`#nixos` channel on Libera.Chat](irc://irc.libera.chat/#nixos). Alternatively, consider [contributing to this manual](#chap-contributing). Bugs should be reported in [NixOS’ GitHub issue tracker](https://github.com/NixOS/nixpkgs/issues).
 
diff --git a/nixos/doc/manual/release-notes/rl-1509.section.md b/nixos/doc/manual/release-notes/rl-1509.section.md
index 3982f2112f06..89406b384533 100644
--- a/nixos/doc/manual/release-notes/rl-1509.section.md
+++ b/nixos/doc/manual/release-notes/rl-1509.section.md
@@ -2,7 +2,7 @@
 
 In addition to numerous new and upgraded packages, this release has the following highlights:
 
-- The [Haskell](http://haskell.org/) packages infrastructure has been re-designed from the ground up ("Haskell NG"). NixOS now distributes the latest version of every single package registered on [Hackage](http://hackage.haskell.org/) -- well in excess of 8,000 Haskell packages. Detailed instructions on how to use that infrastructure can be found in the [User's Guide to the Haskell Infrastructure](https://nixos.org/nixpkgs/manual/#users-guide-to-the-haskell-infrastructure). Users migrating from an earlier release may find helpful information below, in the list of backwards-incompatible changes. Furthermore, we distribute 51(!) additional Haskell package sets that provide every single [LTS Haskell](http://www.stackage.org/) release since version 0.0 as well as the most recent [Stackage Nightly](http://www.stackage.org/) snapshot. The announcement ["Full Stackage Support in Nixpkgs"](https://nixos.org/nix-dev/2015-September/018138.html) gives additional details.
+- The [Haskell](http://haskell.org/) packages infrastructure has been re-designed from the ground up ("Haskell NG"). NixOS now distributes the latest version of every single package registered on [Hackage](http://hackage.haskell.org/) -- well in excess of 8,000 Haskell packages. Detailed instructions on how to use that infrastructure can be found in the [User's Guide to the Haskell Infrastructure](https://nixos.org/manual/nixpkgs/stable/#users-guide-to-the-haskell-infrastructure). Users migrating from an earlier release may find helpful information below, in the list of backwards-incompatible changes. Furthermore, we distribute 51(!) additional Haskell package sets that provide every single [LTS Haskell](http://www.stackage.org/) release since version 0.0 as well as the most recent [Stackage Nightly](http://www.stackage.org/) snapshot. The announcement ["Full Stackage Support in Nixpkgs"](https://nixos.org/nix-dev/2015-September/018138.html) gives additional details.
 
 - Nix has been updated to version 1.10, which among other improvements enables cryptographic signatures on binary caches for improved security.
 
@@ -213,7 +213,7 @@ nix-env -f "<nixpkgs>" -iA haskellPackages.pandoc
 
 Installing Haskell _libraries_ this way, however, is no longer supported. See the next item for more details.
 
-- Previous versions of NixOS came with a feature called `ghc-wrapper`, a small script that allowed GHC to transparently pick up on libraries installed in the user's profile. This feature has been deprecated; `ghc-wrapper` was removed from the distribution. The proper way to register Haskell libraries with the compiler now is the `haskellPackages.ghcWithPackages` function. The [User's Guide to the Haskell Infrastructure](https://nixos.org/nixpkgs/manual/#users-guide-to-the-haskell-infrastructure) provides more information about this subject.
+- Previous versions of NixOS came with a feature called `ghc-wrapper`, a small script that allowed GHC to transparently pick up on libraries installed in the user's profile. This feature has been deprecated; `ghc-wrapper` was removed from the distribution. The proper way to register Haskell libraries with the compiler now is the `haskellPackages.ghcWithPackages` function. The [User's Guide to the Haskell Infrastructure](https://nixos.org/manual/nixpkgs/stable/#users-guide-to-the-haskell-infrastructure) provides more information about this subject.
 
 - All Haskell builds that have been generated with version 1.x of the `cabal2nix` utility are now invalid and need to be re-generated with a current version of `cabal2nix` to function. The most recent version of this tool can be installed by running `nix-env -i cabal2nix`.
 
diff --git a/nixos/doc/manual/release-notes/rl-1703.section.md b/nixos/doc/manual/release-notes/rl-1703.section.md
index 3b757334b7be..166947674646 100644
--- a/nixos/doc/manual/release-notes/rl-1703.section.md
+++ b/nixos/doc/manual/release-notes/rl-1703.section.md
@@ -4,7 +4,7 @@
 
 In addition to numerous new and upgraded packages, this release has the following highlights:
 
-- Nixpkgs is now extensible through overlays. See the [Nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-overlays-install) for more information.
+- Nixpkgs is now extensible through overlays. See the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-install) for more information.
 
 - This release is based on Glibc 2.25, GCC 5.4.0 and systemd 232. The default Linux kernel is 4.9 and Nix is at 1.11.8.
 
@@ -16,9 +16,9 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Cross compilation has been rewritten. See the nixpkgs manual for details. The most obvious breaking change is that in derivations there is no `.nativeDrv` nor `.crossDrv` are now cross by default, not native.
 
-- The `overridePackages` function has been rewritten to be replaced by [ overlays](https://nixos.org/nixpkgs/manual/#sec-overlays-install)
+- The `overridePackages` function has been rewritten to be replaced by [ overlays](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-install)
 
-- Packages in nixpkgs can be marked as insecure through listed vulnerabilities. See the [Nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-allow-insecure) for more information.
+- Packages in nixpkgs can be marked as insecure through listed vulnerabilities. See the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-allow-insecure) for more information.
 
 - PHP now defaults to PHP 7.1
 
@@ -240,7 +240,7 @@ When upgrading from a previous release, please be aware of the following incompa
 
   this enables you to declare a SOCKS proxy for each uplink.
 
-- `overridePackages` function no longer exists. It is replaced by [ overlays](https://nixos.org/nixpkgs/manual/#sec-overlays-install). For example, the following code:
+- `overridePackages` function no longer exists. It is replaced by [ overlays](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-install). For example, the following code:
 
   ```nix
   let
diff --git a/nixos/doc/manual/release-notes/rl-1709.section.md b/nixos/doc/manual/release-notes/rl-1709.section.md
index bbbb675a8e5a..6ca4b8d48009 100644
--- a/nixos/doc/manual/release-notes/rl-1709.section.md
+++ b/nixos/doc/manual/release-notes/rl-1709.section.md
@@ -284,7 +284,7 @@ When upgrading from a previous release, please be aware of the following incompa
 
 ## Other Notable Changes {#sec-release-17.09-notable-changes}
 
-- Modules can now be disabled by using [ disabledModules](https://nixos.org/nixpkgs/manual/#sec-replace-modules), allowing another to take it's place. This can be used to import a set of modules from another channel while keeping the rest of the system on a stable release.
+- Modules can now be disabled by using [ disabledModules](https://nixos.org/manual/nixpkgs/stable/#sec-replace-modules), allowing another to take it's place. This can be used to import a set of modules from another channel while keeping the rest of the system on a stable release.
 
 - Updated to FreeType 2.7.1, including a new TrueType engine. The new engine replaces the Infinality engine which was the default in NixOS. The default font rendering settings are now provided by fontconfig-penultimate, replacing fontconfig-ultimate; the new defaults are less invasive and provide rendering that is more consistent with other systems and hopefully with each font designer's intent. Some system-wide configuration has been removed from the Fontconfig NixOS module where user Fontconfig settings are available.
 
diff --git a/nixos/doc/manual/release-notes/rl-2009.section.md b/nixos/doc/manual/release-notes/rl-2009.section.md
index 1515c313258b..8e18619f0e46 100644
--- a/nixos/doc/manual/release-notes/rl-2009.section.md
+++ b/nixos/doc/manual/release-notes/rl-2009.section.md
@@ -677,7 +677,7 @@ When upgrading from a previous release, please be aware of the following incompa
 
   - Many broken libraries have been removed.
 
-  See the [new documentation](https://nixos.org/nixpkgs/manual/#agda) for more information.
+  See the [new documentation](https://nixos.org/manual/nixpkgs/stable/#agda) for more information.
 
 - The `deepin` package set has been removed from nixpkgs. It was a work in progress to package the [Deepin Desktop Environment (DDE)](https://www.deepin.org/en/dde/), including libraries, tools and applications, and it was still missing a service to launch the desktop environment. It has shown to no longer be a feasible goal due to reasons discussed in [issue \#94870](https://github.com/NixOS/nixpkgs/issues/94870). The package `netease-cloud-music` has also been removed, as it depends on libraries from deepin.
 
diff --git a/nixos/modules/programs/zsh/oh-my-zsh.md b/nixos/modules/programs/zsh/oh-my-zsh.md
index 992e39cda3f4..eceedfbe13c3 100644
--- a/nixos/modules/programs/zsh/oh-my-zsh.md
+++ b/nixos/modules/programs/zsh/oh-my-zsh.md
@@ -61,7 +61,7 @@ it's also possible to generate this path from a list of Nix packages:
 ```
 Internally a single store path will be created using
 `buildEnv`. Please refer to the docs of
-[`buildEnv`](https://nixos.org/nixpkgs/manual/#sec-building-environment)
+[`buildEnv`](https://nixos.org/manual/nixpkgs/stable/#sec-building-environment)
 for further reference.
 
 *Please keep in mind that this is not compatible with
diff --git a/nixos/modules/services/editors/emacs.md b/nixos/modules/services/editors/emacs.md
index a0fe3e793d99..6257b0e05e4b 100644
--- a/nixos/modules/services/editors/emacs.md
+++ b/nixos/modules/services/editors/emacs.md
@@ -198,13 +198,13 @@ care of adding your {command}`emacs` to the {var}`PATH`
 environment variable (see [](#sec-changing-config)).
 
 <!-- fixme: i think the following is better done with config.nix
-https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides
+https://nixos.org/manual/nixpkgs/stable/#sec-modify-via-packageOverrides
 -->
 
 If you are not on NixOS or want to install this particular Emacs only for
 yourself, you can do so by putting `emacs.nix` in `~/.config/nixpkgs` and
 adding it to your {file}`~/.config/nixpkgs/config.nix` (see
-[Nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides)):
+[Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-modify-via-packageOverrides)):
 ::: {.example #module-services-emacs-config-nix}
 ### Custom Emacs in `~/.config/nixpkgs/config.nix`
 
diff --git a/nixos/tests/mattermost/default.nix b/nixos/tests/mattermost/default.nix
index 2783390b9082..bb371e511ae2 100644
--- a/nixos/tests/mattermost/default.nix
+++ b/nixos/tests/mattermost/default.nix
@@ -421,13 +421,13 @@ import ../make-test-python.nix (
           set_config(
             mutable,
             '.SupportSettings.AboutLink = "https://mattermost.com"',
-            '.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"'
+            '.SupportSettings.HelpLink = "https://nixos.org/manual/nixos/stable"'
           )
           ensure_post(mutable)
           restart_mattermost(mutable)
 
           # AboutLink and HelpLink should be changed, and the post should exist
-          expect_config(mutable, esr, '.AboutLink == "https://mattermost.com" and .HelpLink == "https://nixos.org/nixos/manual"')
+          expect_config(mutable, esr, '.AboutLink == "https://mattermost.com" and .HelpLink == "https://nixos.org/manual/nixos/stable"')
           ensure_post(mutable, fail_if_not_found=True)
 
           # Switch to the latest Mattermost version
@@ -435,7 +435,7 @@ import ../make-test-python.nix (
           wait_mattermost_up(mutable)
 
           # AboutLink and HelpLink should be changed, still, and the post should still exist
-          expect_config(mutable, latest, '.AboutLink == "https://mattermost.com" and .HelpLink == "https://nixos.org/nixos/manual"')
+          expect_config(mutable, latest, '.AboutLink == "https://mattermost.com" and .HelpLink == "https://nixos.org/manual/nixos/stable"')
           ensure_post(mutable, fail_if_not_found=True)
           shutdown_queue.put(mutable)
 
@@ -453,14 +453,14 @@ import ../make-test-python.nix (
           set_config(
             mostlyMutable,
             '.SupportSettings.AboutLink = "https://mattermost.com"',
-            '.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"',
+            '.SupportSettings.HelpLink = "https://nixos.org/manual/nixos/stable"',
             nixos_version='24.11' # Default 'mostlyMutable' config is an old version
           )
           ensure_post(mostlyMutable)
           restart_mattermost(mostlyMutable)
 
           # HelpLink should be changed but AboutLink should not, and the post should exist
-          expect_config(mostlyMutable, esr, '.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/nixos/manual"')
+          expect_config(mostlyMutable, esr, '.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/manual/nixos/stable"')
           ensure_post(mostlyMutable, fail_if_not_found=True)
 
           # Switch to the newer config and make sure the plugins directory is replaced with a directory,
@@ -471,21 +471,21 @@ import ../make-test-python.nix (
           wait_mattermost_up(mostlyMutable)
 
           # HelpLink should be changed, still, and the post should still exist
-          expect_config(mostlyMutable, esr, '.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/nixos/manual"')
+          expect_config(mostlyMutable, esr, '.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/manual/nixos/stable"')
           ensure_post(mostlyMutable, fail_if_not_found=True)
 
           # Edit the config and make a post
           set_config(
             mostlyMutable,
             '.SupportSettings.AboutLink = "https://mattermost.com/foo"',
-            '.SupportSettings.HelpLink = "https://nixos.org/nixos/manual/bar"',
+            '.SupportSettings.HelpLink = "https://nixos.org/manual/nixos/stable/bar"',
             '.PluginSettings.PluginStates."com.mattermost.plugin-todo".Enable = true'
           )
           ensure_post(mostlyMutable)
           restart_mattermost(mostlyMutable)
 
           # AboutLink should be overridden by NixOS configuration; HelpLink should be what we set above
-          expect_config(mostlyMutable, esr, '.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/nixos/manual/bar"')
+          expect_config(mostlyMutable, esr, '.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/manual/nixos/stable/bar"')
 
           # Single plugin that's now enabled.
           expect_plugins(mostlyMutable, 'length == 1')
@@ -498,7 +498,7 @@ import ../make-test-python.nix (
           wait_mattermost_up(mostlyMutable)
 
           # AboutLink should be overridden and the post should still exist
-          expect_config(mostlyMutable, latest, '.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/nixos/manual/bar"')
+          expect_config(mostlyMutable, latest, '.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/manual/nixos/stable/bar"')
           ensure_post(mostlyMutable, fail_if_not_found=True)
 
           shutdown_queue.put(mostlyMutable)
@@ -514,7 +514,7 @@ import ../make-test-python.nix (
           set_config(
             immutable,
             '.SupportSettings.AboutLink = "https://mattermost.com"',
-            '.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"'
+            '.SupportSettings.HelpLink = "https://nixos.org/manual/nixos/stable"'
           )
           ensure_post(immutable)
           restart_mattermost(immutable, "Patched Mattermost")
diff --git a/nixos/tests/strongswan-swanctl.nix b/nixos/tests/strongswan-swanctl.nix
index e5ef5f1d5ccf..31313cb3141e 100644
--- a/nixos/tests/strongswan-swanctl.nix
+++ b/nixos/tests/strongswan-swanctl.nix
@@ -14,7 +14,7 @@
 #   192.168.0.1         192.168.0.3  192.168.1.3           192.168.1.2
 #
 # See the NixOS manual for how to run this test:
-# https://nixos.org/nixos/manual/index.html#sec-running-nixos-tests-interactively
+# https://nixos.org/manual/nixos/stable#sec-running-nixos-tests-interactively
 
 { pkgs, ... }:
 
diff --git a/pkgs/README.md b/pkgs/README.md
index 4118b92c2e14..9a2507d3238c 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -513,7 +513,7 @@ The `meta` attribute set should always be placed last in the derivativion and an
   * When in doubt, ask for reviewer input.
 * `meta.maintainers` must be set for new packages.
 
-See the Nixpkgs manual for more details on [standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
+See the Nixpkgs manual for more details on [standard meta-attributes](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes).
 
 ## Import From Derivation
 
diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 3cea1541e636..7d047833a2ac 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -199,7 +199,7 @@ stdenv.mkDerivation rec {
     longDescription = ''
       You can find more documentation as to how to customize this package
       (e.g. adding python modules for scripts that would require them, etc.)
-      on https://nixos.org/nixpkgs/manual/#sec-weechat .
+      on https://nixos.org/manual/nixpkgs/stable/#sec-weechat .
     '';
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ ncfavier ];
diff --git a/pkgs/by-name/ay/ayatana-webmail/package.nix b/pkgs/by-name/ay/ayatana-webmail/package.nix
index a433a3985801..92482a64409a 100644
--- a/pkgs/by-name/ay/ayatana-webmail/package.nix
+++ b/pkgs/by-name/ay/ayatana-webmail/package.nix
@@ -79,7 +79,7 @@ python3Packages.buildPythonApplication rec {
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
-  # See https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues-double-wrapped
+  # See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
   dontWrapGApps = true;
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
diff --git a/pkgs/by-name/bu/bubblemail/package.nix b/pkgs/by-name/bu/bubblemail/package.nix
index cf05f04a0fb5..02b24091aec4 100644
--- a/pkgs/by-name/bu/bubblemail/package.nix
+++ b/pkgs/by-name/bu/bubblemail/package.nix
@@ -64,7 +64,7 @@ python3Packages.buildPythonApplication rec {
     pyxdg
   ];
 
-  # See https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues-double-wrapped
+  # See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
   dontWrapGApps = true;
 
   preFixup = ''
diff --git a/pkgs/development/compilers/elm/packages/README.md b/pkgs/development/compilers/elm/packages/README.md
index e182ddb54123..c58e6646a2cf 100644
--- a/pkgs/development/compilers/elm/packages/README.md
+++ b/pkgs/development/compilers/elm/packages/README.md
@@ -5,7 +5,7 @@ Mixtures of useful Elm lang tooling containing both Haskell and Node.js based ut
 ## Upgrades
 
 Haskell parts of the ecosystem are using [cabal2nix](https://github.com/NixOS/cabal2nix).
-Please refer to [nix documentation](https://nixos.org/nixpkgs/manual/#how-to-create-nix-builds-for-your-own-private-haskell-packages)
+Please refer to [nix documentation](https://nixos.org/manual/nixpkgs/stable/#how-to-create-nix-builds-for-your-own-private-haskell-packages)
 and [cabal2nix readme](https://github.com/NixOS/cabal2nix#readme) for more information. Elm-format [update scripts](https://github.com/avh4/elm-format/tree/master/package/nix)
 is part of its repository.
 
diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
index bb8888d130dd..1f0812d4f0e0 100644
--- a/pkgs/development/libraries/libextractor/default.nix
+++ b/pkgs/development/libraries/libextractor/default.nix
@@ -31,7 +31,7 @@
   # postInstall = ''
   #   wrapProgram $out/bin/extract --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
   # '';
-  # See also <https://nixos.org/nixpkgs/manual/#sec-language-gnome>.
+  # See also <https://nixos.org/manual/nixpkgs/stable/#sec-language-gnome>.
   gtkSupport ? true,
   glib,
   gtk3,
diff --git a/pkgs/development/python-modules/deep-chainmap/default.nix b/pkgs/development/python-modules/deep-chainmap/default.nix
index 5e1c1baeabb2..1819df96bc86 100644
--- a/pkgs/development/python-modules/deep-chainmap/default.nix
+++ b/pkgs/development/python-modules/deep-chainmap/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "deep_chainmap" ];
 
-  # See the guide for more information: https://nixos.org/nixpkgs/manual/#chap-meta
+  # See the guide for more information: https://nixos.org/manual/nixpkgs/stable/#chap-meta
   meta = with lib; {
     description = "Recursive subclass of ChainMap";
     homepage = "https://github.com/neutrinoceros/deep_chainmap";
diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index 817888a7ce50..1de24641005f 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -26,7 +26,7 @@ runCommand (rstudio.name + "-wrapper")
     ++ packages;
 
     # rWrapper points R to a specific set of packages by using a wrapper
-    # (as in https://nixos.org/nixpkgs/manual/#r-packages) which sets
+    # (as in https://nixos.org/manual/nixpkgs/stable/#r-packages) which sets
     # R_LIBS_SITE.  Ordinarily, it would be possible to make RStudio use
     # this same set of packages by simply overriding its version of R
     # with the wrapped one, however, RStudio internally overrides
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index b27e59860e39..a411dbc2adea 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -301,7 +301,7 @@ let
     #
     # See also:
     #
-    # * https://nixos.org/nixpkgs/manual/#sec-using-stdenv
+    # * https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv
     #   Details on how to use this mkDerivation function
     #
     # * https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations
@@ -763,7 +763,7 @@ let
     #
     # See also:
     #
-    # * https://nixos.org/nixpkgs/manual/#sec-using-stdenv
+    # * https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv
     #   Details on how to use this mkDerivation function
     #
     # * https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index ade00aa8a608..964e57199cf7 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -1,7 +1,7 @@
 /*
   TeX Live user docs
   - source: ../../../../../doc/languages-frameworks/texlive.xml
-  - current html: https://nixos.org/nixpkgs/manual/#sec-language-texlive
+  - current html: https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive
 */
 {
   lib,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3525f46c6f9..c423a4dfd154 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1993,7 +1993,7 @@ with pkgs;
 
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
 
-  # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
+  # TeX Live; see https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive
   texlive = callPackage ../tools/typesetting/tex/texlive { };
   inherit (texlive.schemes)
     texliveBasic
@@ -14285,7 +14285,7 @@ with pkgs;
     directly, even though it is possible to set config.nixpkgs.pkgs.
 
     For more information about writing NixOS modules, see
-    https://nixos.org/nixos/manual/index.html#sec-writing-modules
+    https://nixos.org/manual/nixos/stable#sec-writing-modules
 
     Note that you will need to have called Nixpkgs with the system
     parameter set to the right value for your deployment target.
