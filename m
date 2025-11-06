From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] minimal-bootstrap.gzip-static: init at 1.13
Date: Thu, 06 Nov 2025 01:48:12 +0000
Message-ID: <459002.patch.97370d4eabfa@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/97370d4eabfae8f4f65ac9c043e4783fbf99e60d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../linux/minimal-bootstrap/gzip/static.nix   | 79 +++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 47ddd502a726..4582a932aa51 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -243,6 +243,12 @@ lib.makeScope
         gnutarBoot = gnutar-latest;
       };
 
+      gzip-static = callPackage ./gzip/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       gzip = callPackage ./gzip {
         bash = bash_2_05;
         tinycc = tinycc-bootstrappable;
@@ -377,6 +383,7 @@ lib.makeScope
         echo ${gnutar-musl.tests.get-version}
         echo ${gnutar-static.tests.get-version}
         echo ${gzip.tests.get-version}
+        echo ${gzip-static.tests.get-version}
         echo ${heirloom.tests.get-version}
         echo ${mes.compiler.tests.get-version}
         echo ${musl.tests.hello-world}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
new file mode 100644
index 000000000000..c3d266748670
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
@@ -0,0 +1,79 @@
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
+  gnused,
+  gnugrep,
+  gawk,
+  diffutils,
+  findutils,
+  gnutar,
+  xz,
+}:
+let
+  pname = "gzip-static";
+  version = "1.13";
+
+  src = fetchurl {
+    url = "mirror://gnu/gzip/gzip-${version}.tar.xz";
+    hash = "sha256-dFTraTXbF8ZlVXbC4bD6vv04tNCTbg+H9IzQYs6RoFc=";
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
+        ${result}/bin/gzip --version
+        mkdir $out
+      '';
+
+    meta = {
+      description = "GNU zip compression program";
+      homepage = "https://www.gnu.org/software/gzip";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.unix;
+      teams = [ lib.teams.minimal-bootstrap ];
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd gzip-${version}
+
+    # Configure
+    bash ./configure \
+      --prefix=$out \
+      --build=${buildPlatform.config} \
+      --host=${hostPlatform.config} \
+      CC=musl-gcc \
+      CFLAGS=-static
+
+    # Build
+    make -j $NIX_BUILD_CORES bin_SCRIPTS=
+
+    # Install
+    make -j $NIX_BUILD_CORES bin_SCRIPTS= install
+  ''
