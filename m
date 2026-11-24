From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] haskellPackages: enable __structuredAttrs by default
Date: Tue, 24 Nov 2026 13:25:07 +0000
Message-ID: <592570.patch.123eb9118a15@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570/commits/123eb9118a15d11c156318b5804b5ab7eb107350
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass it as a builder argument so the builder stays overridable.
Downside is that we still have to support classic attrs
(but that's not terribly inconvenient),
upside is that migrating is easy for downstream users.
---
 doc/languages-frameworks/haskell.section.md          | 10 ++++++++++
 doc/release-notes/rl-2705.section.md                 |  4 +++-
 pkgs/development/haskell-modules/generic-builder.nix |  3 +++
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index f2d51a888c2d..1891d1f802fc 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -227,6 +227,16 @@ If `null` (which is the default value), the one included in `src` is used.
 : Extra environment variables to set during the build.
 These will also be set inside the [development environment defined by the `passthru.env` attribute in the returned derivation](#haskell-development-environments), but will not be set inside a development environment built with [`shellFor`](#haskell-shellFor) that includes this package.
 
+`__structuredAttrs`
+: Enables [structured attributes (`{ __structuredAttrs = true; }`)](https://nix.dev/manual/nix/2.18/language/advanced-attributes.html#adv-attr-structuredAttrs).
+With this setting enabled, derivation attributes such as `*Flags` are passed as JSON and reach the build as a bash array.
+When you edit them in hooks such as `preConfigure`, `preHaddock` etc.,
+use `appendToVar`/`prependToVar` instead of space separated string interpolation;
+when you read them use e.g. `"${configureFlags[@]}"` (the whole array) instead of `$configureFlags` (only the first flag).
+Also ensure that all flags are passed separately through e.g. `appendConfigureFlag` or `configureFlags`,
+not several space-separated flags in one string such as `appendConfigureFlag "--ghc-option=-Wall --ghc-option=-Werror"`.
+Defaults to `true`, to opt out use e.g. `haskell.lib.compose.overrideCabal (_: { __structuredAttrs = false; })`.
+
 `configureFlags`
 : Extra flags passed when executing the `configure` command of `Setup.hs`.
 
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 824474d9a0d7..a739ee603e40 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -27,6 +27,9 @@
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
+- Haskell builders like `haskellPackages.mkDerivation`, `callCabal2nix`, `callHackage` etc. now use structured attributes by default.
+  For packages broken by this change, you can explicitly set `__structuredAttrs = false`.
+
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
@@ -56,4 +59,3 @@
 ### Additions and Improvements {#sec-nixpkgs-release-27.05-lib-additions-improvements}
 
 - Create the first release note entry in this section!
-
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index b0a3ae0b1a57..0211bb994f82 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -102,6 +102,7 @@ in
   # Extra environment variables to set during the build.
   # See: `../../../doc/languages-frameworks/haskell.section.md`
   env ? { },
+  __structuredAttrs ? true,
   buildDepends ? [ ],
   setupHaskellDepends ? [ ],
   libraryHaskellDepends ? [ ],
@@ -685,6 +686,7 @@ lib.fix (
           LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
         }
         // env';
+      inherit __structuredAttrs;
 
       prePatch =
         optionalString (editedCabalFile != null) ''
@@ -724,6 +726,7 @@ lib.fix (
         packageConfDir="$builddir/package.conf.d"
         mkdir -p $packageConfDir
 
+        # Not a derivation attribute, therefore untouched by __structuredAttrs
         setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
 
         # Pass in configure flags that are only known at this phase
