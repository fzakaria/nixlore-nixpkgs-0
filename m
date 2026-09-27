From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] ocamlPackages.buildDunePackage: split man and doc outputs by default
Date: Sun, 27 Sep 2026 09:38:22 +0000
Message-ID: <567406.patch.744f994f42d7@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/744f994f42d7f799226aa427963d12eda8a1b0ec
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install man pages and documentation into separate "man" and "doc"
outputs, following the usual nixpkgs conventions. "man" is part of
meta.outputsToInstall, so man pages are still installed by default.

Not every package has man pages or documentation, so the install phase
creates all outputs, even if they stay empty.

Packages often copy meta from a related package, which may have other
outputs. Drop the entries of meta.outputsToInstall that name outputs the
package doesn't have, and keep the default if none are left.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 doc/languages-frameworks/ocaml.section.md | 10 ++++---
 doc/release-notes/rl-2611.section.md      |  4 +--
 pkgs/build-support/ocaml/dune.nix         | 35 ++++++++++++++++-------
 3 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index ca4a8787edc6..b70dca6b528e 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -139,14 +139,16 @@ buildDunePackage (finalAttrs: {
 })
 ```
 
-Unless the package sets `outputs`, `buildDunePackage` builds two outputs, and
-points `$OCAMLFIND_DESTDIR` to `dev`:
+Unless the package sets `outputs`, `buildDunePackage` builds separate outputs,
+and points `$OCAMLFIND_DESTDIR` to `dev`:
 
-- `out` contains what the package produces for use at runtime: executables, man
-  pages and documentation.
+- `out` contains what the package produces for use at runtime, such as
+  executables.
 - `dev` contains the OCaml libraries and the propagated dependencies needed to
   build other packages against them. It is selected automatically when the
   package is used as a build input.
+- `man` contains the man pages. Like `out`, it is installed by default.
+- `doc` contains the documentation, such as the README and license files.
 
 This keeps build-time only OCaml dependencies out of the runtime closure of
 executables. Code that refers to the library directory of such a package must
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index af968a3c5d87..f514d86693ea 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -77,8 +77,8 @@
   By the time of this release, Homebrew will offer only limited [Tier 3](https://docs.brew.sh/Support-Tiers#tier-3) support for the platform, but MacPorts will likely continue to support it for a long time.
   We also recommend users consider installing NixOS, which should continue to run on essentially all Intel Macs, especially after Apple stops security support for macOS 26 in 2028.
 
-- `ocamlPackages.buildDunePackage` now builds packages with `out` and `dev` outputs by default, unless they set `outputs`.
-  The OCaml libraries are installed into `dev`, and `out` only contains executables, man pages and documentation, which removes build-time only OCaml dependencies from the closure of tools like `patdiff`.
+- `ocamlPackages.buildDunePackage` now builds packages with `out`, `dev`, `man` and `doc` outputs by default, unless they set `outputs`.
+  The OCaml libraries are installed into `dev`, man pages into `man`, documentation into `doc`, and `out` only contains what is needed at runtime, such as executables. This removes build-time only OCaml dependencies from the closure of tools like `patdiff`.
   Code that refers to `${ocamlPackages.foo}/lib/ocaml` must use `${lib.getDev ocamlPackages.foo}/lib/ocaml` instead.
   Installing such a library into a profile or environment (for example with `home.packages`, `environment.systemPackages` or `nix profile add`) no longer provides its `lib/ocaml` directory; install `ocamlPackages.foo.dev` instead.
 
diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 8cb6d0797b7e..18fb515b619b 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -48,11 +48,15 @@ lib.extendMkDerivation {
         # OCaml libraries, and the dependencies they propagate, are only needed
         # to build other packages. Unless the package chooses its outputs,
         # those are installed into "dev", rather than "out", to minimize the
-        # "out" runtime closure.
-        outputs = args.outputs or [
-          "out"
-          "dev"
-        ];
+        # "out" runtime closure. Man pages and documentation go to "man" and
+        # "doc".
+        outputs =
+          args.outputs or [
+            "out"
+            "dev"
+            "man"
+            "doc"
+          ];
 
         # The findlib setup hook always points OCAMLFIND_DESTDIR at $out, so
         # override it after all setup hooks have run.
@@ -88,8 +92,10 @@ lib.extendMkDerivation {
              ''} ${lib.optionalString (lib.versionAtLeast Dune.version "3.0") ''
                --bindir "''${!outputBin}/bin" --datadir "$out/share"
              ''}
-            # Libraries without executables or docs don't install anything into $out.
-            mkdir -p "$out"
+            # Not every package installs something into each output.
+            for output in $(getAllOutputNames); do
+              mkdir -p "''${!output}"
+            done
             runHook postInstall
           '';
 
@@ -105,8 +111,17 @@ lib.extendMkDerivation {
         # scripts shipped by dune packages are hand-written and reject them.
         setOutputFlags = args.setOutputFlags or false;
 
-        meta = (args.meta or { }) // {
-          platforms = args.meta.platforms or ocaml.meta.platforms;
-        };
+        meta =
+          let
+            meta = args.meta or { };
+            # meta is often copied from another package, which may have other
+            # outputs. Keep the default if none of them are left.
+            outputsToInstall = lib.intersectLists finalAttrs.outputs (meta.outputsToInstall or [ ]);
+          in
+          removeAttrs meta [ "outputsToInstall" ]
+          // {
+            platforms = meta.platforms or ocaml.meta.platforms;
+          }
+          // lib.optionalAttrs (outputsToInstall != [ ]) { inherit outputsToInstall; };
       };
 }
