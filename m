From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] ocamlPackages.buildDunePackage: split dev output by default
Date: Sun, 27 Sep 2026 07:22:47 +0000
Message-ID: <567354.patch.dcb01557143c@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/dcb01557143c1ee43ddcf498b8fe9d0b9a19e899
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml libraries, and the dependencies they propagate, are only needed to
build other packages. Install them into a separate "dev" output, so that
"out" only contains executables, man pages and documentation, and no
longer retains build-time only OCaml dependencies in its closure. For
example, the closure of patdiff shrinks from 1.6 GiB to 63.4 MiB.

The dev output is selected automatically when a package is used as a
build input, and it propagates "out", so executables remain available.

Packages that set outputs themselves or override installPhase are
unchanged.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 doc/languages-frameworks/ocaml.section.md | 20 +++++++++++++++++++-
 doc/release-notes/rl-2611.section.md      |  4 ++++
 pkgs/build-support/ocaml/dune.nix         | 20 ++++++++++++++++++++
 3 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 2e392b20c3d6..ed3bcfc95630 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -31,7 +31,7 @@ pkgs.mkShell {
 
 ## Packaging guide {#sec-language-ocaml-packaging}
 
-OCaml libraries should be installed in `$(out)/lib/ocaml/${ocaml.version}/site-lib/`. Such directories are automatically added to the `$OCAMLPATH` environment variable when building another package that depends on them or when opening a `nix-shell`.
+OCaml libraries should be installed in `$(out)/lib/ocaml/${ocaml.version}/site-lib/` (or in the same directory of the `dev` output, see `buildDunePackage` below). Such directories are automatically added to the `$OCAMLPATH` environment variable when building another package that depends on them or when opening a `nix-shell`.
 
 Given that most of the OCaml ecosystem is now built with dune, nixpkgs includes a convenience build support function called `buildDunePackage` that will build an OCaml package using dune, OCaml and findlib and any additional dependencies provided as `buildInputs` or `propagatedBuildInputs`.
 
@@ -139,6 +139,24 @@ buildDunePackage (finalAttrs: {
 })
 ```
 
+Unless the package sets `outputs` or overrides `installPhase`, `buildDunePackage`
+builds two outputs (and sets `$OCAMLFIND_DESTDIR` accordingly during the install phase):
+
+- `out` contains what the package produces for use at runtime: executables, man
+  pages and documentation.
+- `dev` contains the OCaml libraries and the propagated dependencies needed to
+  build other packages against them. It is selected automatically when the
+  package is used as a build input.
+
+This keeps build-time only OCaml dependencies out of the runtime closure of
+executables. Code that refers to the library directory of such a package must
+use its `dev` output, for example `${lib.getDev menhirLib}/lib/ocaml` or
+`lib.makeSearchPathOutput "dev" "lib/ocaml/${ocaml.version}/site-lib"`.
+
+Packages whose executables need their own OCaml library at runtime, such as
+toplevels or programs that load plugins, can't be split this way: the two
+outputs would refer to each other. They must set `outputs = [ "out" ];`.
+
 The build will automatically fail if two distinct versions of the same library
 are added to `buildInputs` (which usually happens transitively because of
 `propagatedBuildInputs`). Set `dontDetectOcamlConflicts` to true to disable this
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ea817d1b158f..792fa2c03020 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -51,6 +51,10 @@
   By the time of this release, Homebrew will offer only limited [Tier 3](https://docs.brew.sh/Support-Tiers#tier-3) support for the platform, but MacPorts will likely continue to support it for a long time.
   We also recommend users consider installing NixOS, which should continue to run on essentially all Intel Macs, especially after Apple stops security support for macOS 26 in 2028.
 
+- `ocamlPackages.buildDunePackage` now builds packages with `out` and `dev` outputs by default, unless they set `outputs` or override `installPhase`.
+  The OCaml libraries are installed into `dev`, and `out` only contains executables, man pages and documentation, which removes build-time only OCaml dependencies from the closure of tools like `patdiff`.
+  Code that refers to `${ocamlPackages.foo}/lib/ocaml` must use `${lib.getDev ocamlPackages.foo}/lib/ocaml` instead.
+
 - `bundlerApp` now sets `__structuredAttrs = true` for its result package.
   Out-of-tree packages passing `postBuild` to `bundlerApp` should examine if their `postBuild` commands are compatible with structured attributes.
 
diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index acc8ae190fe5..0ae0ba0ad784 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -45,6 +45,23 @@ lib.extendMkDerivation {
 
         strictDeps = true;
 
+        # OCaml libraries, and the dependencies they propagate, are only needed
+        # to build other packages. Install them into "dev", so that they stay
+        # out of the runtime closure of "out". Packages with a custom
+        # installPhase have to opt in by setting outputs themselves.
+        outputs =
+          args.outputs or (
+            if args ? installPhase then
+              [ "out" ]
+            else
+              [
+                "out"
+                "dev"
+              ]
+          );
+        # Dune packages that ship a configure script don't expect autoconf flags.
+        setOutputFlags = args.setOutputFlags or false;
+
         inherit enableParallelBuilding;
         dontAddStaticConfigureFlags = true;
         configurePlatforms = [ ];
@@ -66,12 +83,15 @@ lib.extendMkDerivation {
         installPhase =
           args.installPhase or ''
             runHook preInstall
+            export OCAMLFIND_DESTDIR="''${!outputDev}/lib/ocaml/${ocaml.version}/site-lib/"
             dune install --prefix $out --libdir $OCAMLFIND_DESTDIR ${lib.concatStringsSep " " dunePackages} \
              ${lib.optionalString (lib.versionAtLeast Dune.version "2.9") ''
                --docdir "''${!outputDoc}/share/doc" --mandir "''${!outputMan}/share/man" \
              ''} ${lib.optionalString (lib.versionAtLeast Dune.version "3.0") ''
                --bindir "''${!outputBin}/bin"
              ''}
+            # Libraries without executables or docs don't install anything into $out.
+            mkdir -p "$out"
             runHook postInstall
           '';
 
