From: "Raven Hallsby" <raven@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] octavePackages.communications: Provide pkg-config for bootstrap
Date: Tue, 06 Oct 2026 16:47:13 +0000
Message-ID: <570937.patch.b3453e86044f@nixpkgs.nixlore.dev>
In-Reply-To: <570937@nixpkgs.nixlore.dev>
References: <570937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570937/commits/b3453e86044f54abe95bba9aa62124413632589f
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg-config provides autoconf macros, e.g., PKG_CHECK_MODULES. These
are used to find the provided HDF5 library.

Run autoreconfHook so we re-generate all Octave-version-dependent
files. This fixes the "missing #include <octave/gripes.h>" problem.
The autoconf script detects gripes.h or errwarn.h and chooses the
right one.
---
 pkgs/by-name/qr/qrupdate/package.nix           |  6 ++++++
 .../octave-modules/communications/default.nix  | 18 ++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/pkgs/by-name/qr/qrupdate/package.nix b/pkgs/by-name/qr/qrupdate/package.nix
index f7851bf34926..b362bb7f2fb8 100644
--- a/pkgs/by-name/qr/qrupdate/package.nix
+++ b/pkgs/by-name/qr/qrupdate/package.nix
@@ -53,6 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     which
     gfortran
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # work around for `ld: file not found: @rpath/libquadmath.0.dylib`
+    # when linking C examples against libgfortran, see
+    # https://github.com/NixOS/nixpkgs/pull/370526
+    gfortran.cc
   ];
 
   buildInputs = [
diff --git a/pkgs/development/octave-modules/communications/default.nix b/pkgs/development/octave-modules/communications/default.nix
index 0083b2b12296..649fdd9780b9 100644
--- a/pkgs/development/octave-modules/communications/default.nix
+++ b/pkgs/development/octave-modules/communications/default.nix
@@ -2,6 +2,8 @@
   buildOctavePackage,
   lib,
   fetchurl,
+  autoreconfHook,
+  pkg-config,
   signal,
   hdf5,
 }:
@@ -15,6 +17,11 @@ buildOctavePackage rec {
     sha256 = "sha256-UXaoV45mdmA7n2cB8J3S+/8Nt7uhokyv2MVBm+FK5lw=";
   };
 
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
   buildInputs = [
     hdf5
   ];
@@ -23,6 +30,17 @@ buildOctavePackage rec {
     signal
   ];
 
+  # autoreconfHook provides an autoreconfPhase that is run as a
+  # preconfigurePhase, which means it runs AFTER the source is un-tarred, and
+  # before buildOctavePackage's buildPhase re-tars it up into a format for later
+  # consumption by Octave's "pkg build" command.
+  preAutoreconf = ''
+    pushd src
+  '';
+  postAutoreconf = ''
+    popd
+  '';
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/communications/";
     license = lib.licenses.gpl3Plus;
