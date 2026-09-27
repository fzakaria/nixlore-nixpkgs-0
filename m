From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] ocamlPackages.buildDunePackage: split dev output by default
Date: Sun, 27 Sep 2026 09:38:21 +0000
Message-ID: <567406.patch.3e6b0398db2c@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/3e6b0398db2cb8ccb000a8c895b794ca1936fbce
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
OCAMLFIND_DESTDIR points to the dev output as well, so that hooks that
install additional library files put them next to the rest of the
library.

With several outputs, multiple-outputs.sh passes autoconf-style flags to
./configure, which the hand-written configure scripts of dune packages
reject, so set setOutputFlags to false. It has no effect on packages
with a single output.

Packages that set outputs themselves are unchanged.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 doc/languages-frameworks/ocaml.section.md | 23 ++++++++++++++++++++++-
 doc/release-notes/rl-2611.section.md      |  5 +++++
 pkgs/build-support/ocaml/dune.nix         | 23 +++++++++++++++++++++++
 3 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 2e392b20c3d6..ca4a8787edc6 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -31,7 +31,7 @@ pkgs.mkShell {
 
 ## Packaging guide {#sec-language-ocaml-packaging}
 
-OCaml libraries should be installed in `$(out)/lib/ocaml/${ocaml.version}/site-lib/`. Such directories are automatically added to the `$OCAMLPATH` environment variable when building another package that depends on them or when opening a `nix-shell`.
+OCaml libraries are installed in `$out/lib/ocaml/${ocaml.version}/site-lib/`, or in the same directory of the `dev` output (see `buildDunePackage` below). Such directories are automatically added to the `$OCAMLPATH` environment variable when building another package that depends on them or when opening a `nix-shell`.
 
 Given that most of the OCaml ecosystem is now built with dune, nixpkgs includes a convenience build support function called `buildDunePackage` that will build an OCaml package using dune, OCaml and findlib and any additional dependencies provided as `buildInputs` or `propagatedBuildInputs`.
 
@@ -139,6 +139,27 @@ buildDunePackage (finalAttrs: {
 })
 ```
 
+Unless the package sets `outputs`, `buildDunePackage` builds two outputs, and
+points `$OCAMLFIND_DESTDIR` to `dev`:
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
+Likewise, installing the library into a profile or environment requires its
+`dev` output, e.g. `ocamlPackages.menhirLib.dev`.
+
+Toplevels and programs that load plugins need their own OCaml library at
+runtime, and the two outputs would refer to each other. Set
+`outputs = [ "out" ];` for such packages, and for packages whose custom
+`installPhase` installs everything into `$out`.
+
 The build will automatically fail if two distinct versions of the same library
 are added to `buildInputs` (which usually happens transitively because of
 `propagatedBuildInputs`). Set `dontDetectOcamlConflicts` to true to disable this
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 561b0ae4f4d8..af968a3c5d87 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -77,6 +77,11 @@
   By the time of this release, Homebrew will offer only limited [Tier 3](https://docs.brew.sh/Support-Tiers#tier-3) support for the platform, but MacPorts will likely continue to support it for a long time.
   We also recommend users consider installing NixOS, which should continue to run on essentially all Intel Macs, especially after Apple stops security support for macOS 26 in 2028.
 
+- `ocamlPackages.buildDunePackage` now builds packages with `out` and `dev` outputs by default, unless they set `outputs`.
+  The OCaml libraries are installed into `dev`, and `out` only contains executables, man pages and documentation, which removes build-time only OCaml dependencies from the closure of tools like `patdiff`.
+  Code that refers to `${ocamlPackages.foo}/lib/ocaml` must use `${lib.getDev ocamlPackages.foo}/lib/ocaml` instead.
+  Installing such a library into a profile or environment (for example with `home.packages`, `environment.systemPackages` or `nix profile add`) no longer provides its `lib/ocaml` directory; install `ocamlPackages.foo.dev` instead.
+
 - `bundlerApp` now sets `__structuredAttrs = true` for its result package.
   Out-of-tree packages passing `postBuild` to `bundlerApp` should examine if their `postBuild` commands are compatible with structured attributes.
 
diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 898304776ee9..8cb6d0797b7e 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -45,6 +45,22 @@ lib.extendMkDerivation {
 
         strictDeps = true;
 
+        # OCaml libraries, and the dependencies they propagate, are only needed
+        # to build other packages. Unless the package chooses its outputs,
+        # those are installed into "dev", rather than "out", to minimize the
+        # "out" runtime closure.
+        outputs = args.outputs or [
+          "out"
+          "dev"
+        ];
+
+        # The findlib setup hook always points OCAMLFIND_DESTDIR at $out, so
+        # override it after all setup hooks have run.
+        postHook = ''
+          export OCAMLFIND_DESTDIR="''${!outputDev}/lib/ocaml/${ocaml.version}/site-lib/"
+        ''
+        + args.postHook or "";
+
         inherit enableParallelBuilding;
         dontAddStaticConfigureFlags = true;
         configurePlatforms = [ ];
@@ -72,6 +88,8 @@ lib.extendMkDerivation {
              ''} ${lib.optionalString (lib.versionAtLeast Dune.version "3.0") ''
                --bindir "''${!outputBin}/bin" --datadir "$out/share"
              ''}
+            # Libraries without executables or docs don't install anything into $out.
+            mkdir -p "$out"
             runHook postInstall
           '';
 
@@ -82,6 +100,11 @@ lib.extendMkDerivation {
             runHook postCheck
           '';
 
+        # With several outputs, multiple-outputs.sh passes autoconf-style
+        # --bindir/--libdir/--mandir/... flags to ./configure. The configure
+        # scripts shipped by dune packages are hand-written and reject them.
+        setOutputFlags = args.setOutputFlags or false;
+
         meta = (args.meta or { }) // {
           platforms = args.meta.platforms or ocaml.meta.platforms;
         };
