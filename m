From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] minimal-bootstrap.gnupatch-static: init at 2.8
Date: Thu, 06 Nov 2025 01:48:11 +0000
Message-ID: <459002.patch.ba4c121062af@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/ba4c121062afb361ed037a2839093d5048db0606
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../minimal-bootstrap/gnupatch/static.nix     | 80 +++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 2e421222d5b1..47ddd502a726 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -195,6 +195,12 @@ lib.makeScope
 
       gnupatch = callPackage ./gnupatch { tinycc = tinycc-mes; };
 
+      gnupatch-static = callPackage ./gnupatch/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       gnused = callPackage ./gnused {
         bash = bash_2_05;
         tinycc = tinycc-musl;
@@ -362,6 +368,7 @@ lib.makeScope
         echo ${gnum4.tests.get-version}
         echo ${gnumake-musl.tests.get-version}
         echo ${gnumake-static.tests.get-version}
+        echo ${gnupatch-static.tests.get-version}
         echo ${gnused.tests.get-version}
         echo ${gnused-mes.tests.get-version}
         echo ${gnused-static.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix
new file mode 100644
index 000000000000..7dcd3798c26a
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix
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
+  pname = "gnupatch-static";
+  version = "2.8";
+
+  src = fetchurl {
+    url = "mirror://gnu/patch/patch-${version}.tar.xz";
+    hash = "sha256-+Hzuae7CtPy/YKOWsDCtaqNBXxkqpffuhMrV4R9/WuM=";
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
+        ${result}/bin/patch --version
+        mkdir $out
+      '';
+
+    meta = {
+      description = "GNU Patch, a program to apply differences to files";
+      homepage = "https://www.gnu.org/software/patch";
+      license = lib.licenses.gpl3Plus;
+      mainProgram = "patch";
+      platforms = lib.platforms.unix;
+      teams = [ lib.teams.minimal-bootstrap ];
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd patch-${version}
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
+  ''
