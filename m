From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] minimal-bootstrap.findutils-static: init at 4.9.0
Date: Thu, 06 Nov 2025 01:48:09 +0000
Message-ID: <459002.patch.e20d10e02b44@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/e20d10e02b446f72910c6a590cba5f6a309aaf05
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  6 ++
 .../minimal-bootstrap/findutils/static.nix    | 80 +++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 6e3eef9d712d..3b1b73ed8170 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -107,6 +107,11 @@ lib.makeScope
         tinycc = tinycc-mes;
         gnused = gnused-mes;
       };
+      findutils-static = callPackage ./findutils/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
 
       gawk = callPackage ./gawk {
         bash = bash_2_05;
@@ -337,6 +342,7 @@ lib.makeScope
         echo ${diffutils.tests.get-version}
         echo ${diffutils-static.tests.get-version}
         echo ${findutils.tests.get-version}
+        echo ${findutils-static.tests.get-version}
         echo ${gawk.tests.get-version}
         echo ${gawk-mes.tests.get-version}
         echo ${gawk-static.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix
new file mode 100644
index 000000000000..cdace49dd296
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/findutils/static.nix
@@ -0,0 +1,80 @@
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
+  pname = "findutils-static";
+  version = "4.9.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/findutils/findutils-${version}.tar.xz";
+    hash = "sha256-or+4wJ1DZ3DtxZ9Q+kg+eFsWGjt7nVR1c8sIBl/UYv4=";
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
+        ${result}/bin/find --version
+        mkdir $out
+      '';
+
+    meta = {
+      description = "GNU Find Utilities, the basic directory searching utilities of the GNU operating system";
+      homepage = "https://www.gnu.org/software/findutils";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.unix;
+      teams = [ lib.teams.minimal-bootstrap ];
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd findutils-${version}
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
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install
+    rm $out/bin/updatedb
+  ''
