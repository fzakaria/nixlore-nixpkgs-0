From: "Christopher Harrison" <christopher.harrison@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] chickenPackages_6.chickenEggs: add overrides
Date: Wed, 12 Aug 2026 22:13:34 +0000
Message-ID: <552047.patch.8f5a8a4ec484@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047/commits/8f5a8a4ec484303010a34786f9e20f7064bab755
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derived from building the whole set: 213 of the 216 eggs now build, and the
three that do not are marked broken with a reason.

Only 10 of the 96 entries in the CHICKEN 5 overrides file are needed, as most
of the eggs they refer to have not been ported to CHICKEN 6 yet, and one of
them needs a different fix: svn-client's build script no longer hardcodes
/usr/include/subversion-1, so it just needs pkg-config and the libraries,
rather than the substitution the CHICKEN 5 override performs.

The helpers are carried over unchanged, minus the ones nothing uses yet, so
the two files stay recognisably the same.

Assisted-by: Claude Code (claude-opus-5[1m])
---
 .../compilers/chicken/6/overrides.nix         | 68 ++++++++++++++++++-
 1 file changed, 66 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
index 6fd595d49c39..17a53566c825 100644
--- a/pkgs/development/compilers/chicken/6/overrides.nix
+++ b/pkgs/development/compilers/chicken/6/overrides.nix
@@ -1,4 +1,68 @@
-{ }:
-# Per-egg fixups, keyed by egg name; see ../5/overrides.nix for the shape.
 {
+  pkgs,
+  lib,
+}:
+let
+  inherit (lib) addMetaAttrs;
+  addToNativeBuildInputs = pkg: old: {
+    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ lib.toList pkg;
+  };
+  addToBuildInputs = pkg: old: {
+    buildInputs = (old.buildInputs or [ ]) ++ lib.toList pkg;
+  };
+  addPkgConfig = old: {
+    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.pkg-config ];
+  };
+  addToBuildInputsWithPkgConfig = pkg: old: (addPkgConfig old) // (addToBuildInputs pkg old);
+  addToCscOptions = opt: old: {
+    env.CSC_OPTIONS = lib.concatStringsSep " " ([ old.env.CSC_OPTIONS or "" ] ++ lib.toList opt);
+  };
+  broken = addMetaAttrs { broken = true; };
+in
+{
+  # Eggs binding to a native library.
+  blas = addToBuildInputsWithPkgConfig pkgs.blas;
+  breadline = addToBuildInputs pkgs.readline;
+  espeak = addToBuildInputsWithPkgConfig pkgs.espeak-ng;
+  icu = addToBuildInputsWithPkgConfig pkgs.icu;
+  # The egg bundles the leptonica headers it needs, but not the library.
+  leptonic = addToBuildInputs pkgs.leptonica;
+  openssl = addToBuildInputs pkgs.openssl;
+  postgresql = addToBuildInputsWithPkgConfig pkgs.libpq;
+
+  # fltk-config has to be on PATH: the egg runs it to get its compiler flags.
+  # Those flags include -lGL and -lGLU, which fltk does not pull in itself.
+  bb =
+    old:
+    (addToBuildInputs [
+      pkgs.fltk
+      pkgs.libGL
+      pkgs.libGLU
+    ] old)
+    // (addToNativeBuildInputs pkgs.fltk old);
+
+  # The egg looks for the OpenCASCADE headers in /usr/{local/,}include/opencascade,
+  # which the C compiler wrapper cannot make up for, as they are in a subdirectory
+  # of the include path it is given.
+  constructive-solid-geometry =
+    old:
+    (addToBuildInputs pkgs.opencascade-occt old)
+    // (addToCscOptions "-C -I${lib.getDev pkgs.opencascade-occt}/include/opencascade" old);
+
+  # Unlike the CHICKEN 5 egg, which hardcoded /usr/include/subversion-1, this one
+  # asks pkg-config for everything.
+  svn-client = addToBuildInputsWithPkgConfig [
+    pkgs.subversion
+    pkgs.apr
+    pkgs.aprutil
+  ];
+
+  # Mark broken.
+  # feathers is implemented in Tcl and its .egg declares no source for the
+  # program it builds, so chicken-install falls back to a feathers.scm that the
+  # tarball does not contain. It only fails here because the egg is built and
+  # installed by two separate chicken-install runs. Upstream is deprecating it.
+  feathers = broken;
+  transducers = broken; # unresolved identifiers in the transducers.numbers module
+  generalized-arrays = broken; # depends on transducers
 }
