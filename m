From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] minimal-bootstrap.busybox-static: init at 1.36.1
Date: Thu, 06 Nov 2025 01:48:03 +0000
Message-ID: <459002.patch.298517c1d6d6@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/298517c1d6d6c68fccb8fb7bc8a77ad7271e2826
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../busybox/busybox-in-store.patch            | 23 +++++
 .../minimal-bootstrap/busybox/static.nix      | 92 +++++++++++++++++++
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 3 files changed, 122 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/busybox/busybox-in-store.patch
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/busybox/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/busybox/busybox-in-store.patch b/pkgs/os-specific/linux/minimal-bootstrap/busybox/busybox-in-store.patch
new file mode 100644
index 000000000000..2d356b66b3ae
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/busybox/busybox-in-store.patch
@@ -0,0 +1,23 @@
+Allow BusyBox to be invoked as "<something>-busybox". This is
+necessary when it's run from the Nix store as <hash>-busybox during
+stdenv bootstrap.
+--- a/libbb/appletlib.c
++++ b/libbb/appletlib.c
+@@ -947,7 +947,7 @@ void FAST_FUNC run_applet_no_and_exit(int applet_no, const char *name, char **ar
+ static NORETURN void run_applet_and_exit(const char *name, char **argv)
+ {
+ #  if ENABLE_BUSYBOX
+-	if (is_prefixed_with(name, "busybox"))
++	if (strstr(name, "busybox") != 0)
+ 		exit(busybox_main(/*unused:*/ 0, argv));
+ #  endif
+ #  if NUM_APPLETS > 0
+@@ -1045,7 +1045,7 @@ int main(int argc UNUSED_PARAM, char **argv)
+
+ 	lbb_prepare("busybox" IF_FEATURE_INDIVIDUAL(, argv));
+ # if !ENABLE_BUSYBOX
+-	if (argv[1] && is_prefixed_with(bb_basename(argv[0]), "busybox"))
++	if (argv[1] && strstr(bb_basename(argv[0]), "busybox") != 0)
+ 		argv++;
+ # endif
+ 	applet_name = argv[0];
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/busybox/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/busybox/static.nix
new file mode 100644
index 000000000000..6fc7b19dd3ae
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/busybox/static.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  fetchurl,
+  bash,
+  gcc,
+  musl,
+  binutils,
+  linux-headers,
+  gnumake,
+  gnupatch,
+  gnused,
+  gnugrep,
+  gawk,
+  diffutils,
+  findutils,
+  gnutar,
+  bzip2,
+}:
+let
+  pname = "busybox-static";
+  version = "1.36.1";
+
+  src = fetchurl {
+    url = "https://busybox.net/downloads/busybox-${version}.tar.bz2";
+    hash = "sha256-uMwkyVdNgJ5yecO+NJeVxdXOtv3xnKcJ+AzeUOR94xQ=";
+  };
+
+  patches = [
+    ./busybox-in-store.patch
+  ];
+
+  busyboxConfig = [
+    "CC=musl-gcc"
+    "HOSTCC=musl-gcc"
+    "CFLAGS=-I${linux-headers}/include"
+    "KCONFIG_NOTIMESTAMP=y"
+    "CONFIG_PREFIX=${placeholder "out"}"
+    "CONFIG_STATIC=y"
+  ];
+in
+bash.runCommand "${pname}-${version}"
+  {
+    inherit pname version;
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
+      bzip2
+    ];
+
+    passthru.tests.get-version =
+      result:
+      bash.runCommand "${pname}-get-version-${version}" { } ''
+        ${result}
+        mkdir $out
+      '';
+
+    meta = {
+      description = "Tiny versions of common UNIX utilities in a single small executable";
+      homepage = "https://busybox.net/";
+      license = lib.licenses.gpl2Only;
+      platforms = lib.platforms.linux;
+      teams = [ lib.teams.minimal-bootstrap ];
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd busybox-${version}
+
+    # Patch
+    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
+
+    # Configure
+    BUSYBOX_FLAGS="${lib.concatStringsSep " " busyboxConfig}"
+    make -j $NIX_BUILD_CORES $BUSYBOX_FLAGS defconfig
+
+    # Build
+    make -j $NIX_BUILD_CORES $BUSYBOX_FLAGS
+
+    # Install
+    cp busybox $out
+  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 70c374e96a3f..22e9e8e4249f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -58,6 +58,12 @@ lib.makeScope
         gnutar = gnutar-latest;
       };
 
+      busybox-static = callPackage ./busybox/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       bzip2 = callPackage ./bzip2 {
         tinycc = tinycc-musl;
         gnumake = gnumake-musl;
@@ -285,6 +291,7 @@ lib.makeScope
         echo ${binutils.tests.get-version}
         echo ${binutils-static.tests.get-version}
         echo ${bison.tests.get-version}
+        echo ${busybox-static.tests.get-version}
         echo ${bzip2.tests.get-version}
         echo ${coreutils-musl.tests.get-version}
         echo ${coreutils-static.tests.get-version}
