From: "Christopher Harrison" <christopher.harrison@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] chickenPackages_6.chickenEggs: fix and mark the Darwin failures
Date: Wed, 12 Aug 2026 22:13:38 +0000
Message-ID: <552047.patch.687bbd190232@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047/commits/687bbd1902328c4c7b81db6b477ef155b910e2fb
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building both egg sets on aarch64-darwin for the first time turns up four
CHICKEN 6 failures, three of them cases where a Darwin bundle has to resolve
every symbol at link time while a Linux shared object may leave them to the
loader.

bvconv binds to iconv, which is part of glibc but a library of its own on
Darwin.

constructive-solid-geometry names every OpenCASCADE library it uses except
TKBO, which defines the BRepAlgoAPI_* boolean operations it calls.  On Linux
that library arrives anyway, as a transitive dependency of TKBool, so the egg
both links and loads; the link option is added unconditionally, as the
dependency is real on either platform.

nutils calls mempcpy, a GNU extension that Darwin's libc does not provide, so
it is marked broken there, as is tkgui, which depends on it.

The three CHICKEN 5 eggs that fail on aarch64-darwin -- fusion-arrays,
hypergiant and libyaml -- fail identically at the base of this branch and are
left alone.

Also records why neither release runs its test suite on Darwin, which was
until now an unexplained condition inherited from the CHICKEN 5 expression:
CHICKEN 5's runtests.sh drives the compiler through /usr/bin/env, which the
sandbox denies, and CHICKEN 6's csc tests run binaries whose install name
install_name_tool has already rewritten to a $out that does not exist until
the install phase.

Assisted-by: Claude Code (claude-opus-5[1m])
---
 .../compilers/chicken/6/overrides.nix         | 24 +++++++++++++++++--
 .../compilers/chicken/common/chicken.nix      |  5 ++++
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
index 1a1a35657f79..b48611f1835b 100644
--- a/pkgs/development/compilers/chicken/6/overrides.nix
+++ b/pkgs/development/compilers/chicken/6/overrides.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   pkgs,
   lib,
 }:
@@ -18,11 +19,19 @@ let
     env.CSC_OPTIONS = lib.concatStringsSep " " ([ old.env.CSC_OPTIONS or "" ] ++ lib.toList opt);
   };
   broken = addMetaAttrs { broken = true; };
+  brokenOnDarwin = addMetaAttrs { broken = stdenv.hostPlatform.isDarwin; };
 in
 {
   # Eggs binding to a native library.
   blas = addToBuildInputsWithPkgConfig pkgs.blas;
   breadline = addToBuildInputs pkgs.readline;
+  # The egg binds to iconv, which is part of glibc but a library of its own on
+  # Darwin, where the bundle it produces has to resolve every symbol at link
+  # time rather than at load time.
+  bvconv =
+    old:
+    (addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libiconv) old)
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin (addToCscOptions "-L -liconv" old);
   espeak = addToBuildInputsWithPkgConfig pkgs.espeak-ng;
   ezxdisp = addToBuildInputsWithPkgConfig pkgs.libx11;
   icu = addToBuildInputsWithPkgConfig pkgs.icu;
@@ -44,11 +53,17 @@ in
 
   # The egg looks for the OpenCASCADE headers in /usr/{local/,}include/opencascade,
   # which the C compiler wrapper cannot make up for, as they are in a subdirectory
-  # of the include path it is given.
+  # of the include path it is given. It also names every OpenCASCADE library it
+  # needs except TKBO, which defines the BRepAlgoAPI_* boolean operations it calls;
+  # on Linux that library still arrives, as a transitive dependency of TKBool, but
+  # a Darwin bundle has to name it.
   constructive-solid-geometry =
     old:
     (addToBuildInputs pkgs.opencascade-occt old)
-    // (addToCscOptions "-C -I${lib.getDev pkgs.opencascade-occt}/include/opencascade" old);
+    // (addToCscOptions [
+      "-C -I${lib.getDev pkgs.opencascade-occt}/include/opencascade"
+      "-L -lTKBO"
+    ] old);
 
   # Unlike the CHICKEN 5 egg, which hardcoded /usr/include/subversion-1, this one
   # asks pkg-config for everything.
@@ -59,6 +74,11 @@ in
   ];
 
   # Mark broken.
+  # nutils calls mempcpy, which is a GNU extension that Darwin's libc does not
+  # provide, and tkgui depends on nutils.
+  nutils = brokenOnDarwin;
+  tkgui = brokenOnDarwin;
+
   # feathers is implemented in Tcl and its .egg declares no source for the
   # program it builds, so chicken-install falls back to a feathers.scm that the
   # tarball does not contain. It only fails here because the egg is built and
diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
index b7e429b93138..6c6f6c867ca5 100644
--- a/pkgs/development/compilers/chicken/common/chicken.nix
+++ b/pkgs/development/compilers/chicken/common/chicken.nix
@@ -79,6 +79,11 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.autoSignDarwinBinariesHook
   ];
 
+  # Neither release's test suite survives the Darwin sandbox, for a different
+  # reason each: CHICKEN 5's runtests.sh drives the compiler through
+  # /usr/bin/env, which the sandbox denies, and CHICKEN 6's csc tests run
+  # binaries whose install name install_name_tool has already rewritten to
+  # $out/lib/libchicken.dylib, which does not exist until the install phase.
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   # The generic check phase probes for a target with a bare `make check`, which
