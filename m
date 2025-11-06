From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] minimal-bootstrap.bzip2-static: init at 1.0.8
Date: Thu, 06 Nov 2025 01:48:13 +0000
Message-ID: <459002.patch.eb6206413b48@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/eb6206413b48238df799bc1d0c4f8ea99f9e4323
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/bzip2/static.nix  | 63 +++++++++++++++++++
 .../linux/minimal-bootstrap/default.nix       |  8 +++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix
new file mode 100644
index 000000000000..a597724c871a
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchurl,
+  bash,
+  gcc,
+  musl,
+  binutils,
+  gnumake,
+  gnutar,
+  gzip,
+}:
+let
+  pname = "bzip2-static";
+  version = "1.0.8";
+
+  src = fetchurl {
+    url = "https://sourceware.org/pub/bzip2/bzip2-${version}.tar.gz";
+    sha256 = "0s92986cv0p692icqlw1j42y9nld8zd83qwhzbqd61p1dqbh6nmb";
+  };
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
+      gnutar
+      gzip
+    ];
+
+    passthru.tests.get-version =
+      result:
+      bash.runCommand "${pname}-get-version-${version}" { } ''
+        ${result}/bin/bzip2 --help
+        mkdir $out
+      '';
+
+    meta = {
+      description = "High-quality data compression program";
+      homepage = "https://www.sourceware.org/bzip2";
+      license = lib.licenses.bsdOriginal;
+      platforms = lib.platforms.unix;
+      teams = [ lib.teams.minimal-bootstrap ];
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd bzip2-${version}
+
+    # Build
+    make \
+      -j $NIX_BUILD_CORES \
+      CC=musl-gcc \
+      CFLAGS=-static \
+      bzip2 bzip2recover
+
+    # Install
+    make install -j $NIX_BUILD_CORES PREFIX=$out
+  ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 4582a932aa51..d016e9ae87ad 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -70,7 +70,14 @@ lib.makeScope
         gnutar = gnutar-musl;
       };
 
+      bzip2-static = callPackage ./bzip2/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       coreutils = callPackage ./coreutils { tinycc = tinycc-mes; };
+
       coreutils-musl = callPackage ./coreutils/musl.nix {
         bash = bash_2_05;
         tinycc = tinycc-musl;
@@ -355,6 +362,7 @@ lib.makeScope
         echo ${bison.tests.get-version}
         echo ${busybox-static.tests.get-version}
         echo ${bzip2.tests.get-version}
+        echo ${bzip2-static.tests.get-version}
         echo ${coreutils-musl.tests.get-version}
         echo ${coreutils-static.tests.get-version}
         echo ${diffutils.tests.get-version}
