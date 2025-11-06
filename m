From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] minimal-bootstrap.binutils-static: init at 2.41
Date: Thu, 06 Nov 2025 01:47:57 +0000
Message-ID: <459002.patch.f50c0e7c8c42@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/f50c0e7c8c4210436b8795b5b2f8cdec16215388
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../minimal-bootstrap/binutils/common.nix     |  10 ++
 .../minimal-bootstrap/binutils/default.nix    |  11 +-
 .../minimal-bootstrap/binutils/static.nix     | 101 ++++++++++++++++++
 .../linux/minimal-bootstrap/default.nix       |   7 ++
 4 files changed, 120 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/binutils/common.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/common.nix
new file mode 100644
index 000000000000..64982339f3fc
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/common.nix
@@ -0,0 +1,10 @@
+{ lib }:
+{
+  meta = {
+    description = "Tools for manipulating binaries (linker, assembler, etc.)";
+    homepage = "https://www.gnu.org/software/binutils";
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.minimal-bootstrap ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
index 8cee29b10634..a84d35f09b56 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
@@ -18,6 +18,7 @@
 
 let
   # Based on https://github.com/ZilchOS/bootstrap-from-tcc/blob/2e0c68c36b3437386f786d619bc9a16177f2e149/using-nix/2a1-static-binutils.nix
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "binutils";
   version = "2.41";
 
@@ -53,7 +54,7 @@ let
 in
 bash.runCommand "${pname}-${version}"
   {
-    inherit pname version;
+    inherit pname version meta;
 
     nativeBuildInputs = [
       tinycc.compiler
@@ -73,14 +74,6 @@ bash.runCommand "${pname}-${version}"
         ${result}/bin/ld --version
         mkdir $out
       '';
-
-    meta = {
-      description = "Tools for manipulating binaries (linker, assembler, etc.)";
-      homepage = "https://www.gnu.org/software/binutils";
-      license = lib.licenses.gpl3Plus;
-      teams = [ lib.teams.minimal-bootstrap ];
-      platforms = lib.platforms.unix;
-    };
   }
   ''
     # Unpack
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
new file mode 100644
index 000000000000..b33f296e89a5
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  bash,
+  gcc,
+  musl,
+  binutils,
+  gnumake,
+  gnupatch,
+  gnused,
+  gnugrep,
+  gawk,
+  diffutils,
+  findutils,
+  gnutar,
+  xz,
+}:
+let
+  inherit (import ./common.nix { inherit lib; }) meta;
+  pname = "binutils-static";
+  version = "2.41";
+
+  src = fetchurl {
+    url = "mirror://gnu/binutils/binutils-${version}.tar.xz";
+    hash = "sha256-rppXieI0WeWWBuZxRyPy0//DHAMXQZHvDQFb3wYAdFA=";
+  };
+
+  patches = [
+    # Make binutils output deterministic by default.
+    ./deterministic.patch
+  ];
+
+  configureFlags = [
+    "CC=musl-gcc"
+    "LDFLAGS=--static"
+    "--prefix=${placeholder "out"}"
+    "--build=${buildPlatform.config}"
+    "--host=${hostPlatform.config}"
+
+    "--with-sysroot=/"
+    "--enable-deterministic-archives"
+    # depends on bison
+    "--disable-gprofng"
+
+    # Turn on --enable-new-dtags by default to make the linker set
+    # RUNPATH instead of RPATH on binaries.  This is important because
+    # RUNPATH can be overridden using LD_LIBRARY_PATH at runtime.
+    "--enable-new-dtags"
+
+    # By default binutils searches $libdir for libraries. This brings in
+    # libbfd and libopcodes into a default visibility. Drop default lib
+    # path to force users to declare their use of these libraries.
+    "--with-lib-path=:"
+  ];
+in
+bash.runCommand "${pname}-${version}"
+  {
+    inherit pname version meta;
+
+    nativeBuildInputs = [
+      gcc
+      musl
+      binutils
+      gnumake
+      gnupatch
+      gnused
+      gnugrep
+      gawk
+      diffutils
+      findutils
+      gnutar
+      xz
+    ];
+
+    passthru.tests.get-version =
+      result:
+      bash.runCommand "${pname}-get-version-${version}" { } ''
+        ${result}/bin/ld --version
+        mkdir $out
+      '';
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd binutils-${version}
+
+    # Patch
+    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
+
+    # Configure
+    bash ./configure ${lib.concatStringsSep " " configureFlags}
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    # strip to remove build dependency store path references
+    make -j $NIX_BUILD_CORES install-strip
+  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 5caa3759a537..c8e502c7b7be 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -46,6 +46,12 @@ lib.makeScope
         gnutar = gnutar-musl;
       };
 
+      binutils-static = callPackage ./binutils/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       bzip2 = callPackage ./bzip2 {
         tinycc = tinycc-musl;
         gnumake = gnumake-musl;
@@ -249,6 +255,7 @@ lib.makeScope
         echo ${bash.tests.get-version}
         echo ${bash_2_05.tests.get-version}
         echo ${binutils.tests.get-version}
+        echo ${binutils-static.tests.get-version}
         echo ${bzip2.tests.get-version}
         echo ${coreutils-musl.tests.get-version}
         echo ${coreutils-static.tests.get-version}
