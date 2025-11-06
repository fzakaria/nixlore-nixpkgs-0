From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] minimal-bootstrap.patchelf-static: init at 0.18.0
Date: Thu, 06 Nov 2025 01:48:14 +0000
Message-ID: <459002.patch.4049a1478fb2@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/4049a1478fb22e1a34e0816014fda9311c74217b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../minimal-bootstrap/patchelf/static.nix     | 79 +++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index d016e9ae87ad..750a841f272b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -298,6 +298,12 @@ lib.makeScope
         gnumake = gnumake-musl;
       };
 
+      patchelf-static = callPackage ./patchelf/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       python = callPackage ./python {
         gcc = gcc-latest;
         gnumake = gnumake-musl;
@@ -395,6 +401,7 @@ lib.makeScope
         echo ${heirloom.tests.get-version}
         echo ${mes.compiler.tests.get-version}
         echo ${musl.tests.hello-world}
+        echo ${patchelf-static.tests.get-version}
         echo ${python.tests.get-version}
         echo ${tinycc-mes.compiler.tests.chain}
         echo ${tinycc-musl.compiler.tests.hello-world}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
new file mode 100644
index 000000000000..bbc7ea0c6319
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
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
+  gzip,
+}:
+let
+  pname = "patchelf-static";
+  version = "0.18.0";
+
+  src = fetchurl {
+    url = "https://github.com/NixOS/patchelf/releases/download/${version}/patchelf-${version}.tar.gz";
+    sha256 = "sha256-ZN4Q5Ma4uDedt+h/WAMPM26nR8BRXzgRMugQ2/hKhuc=";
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
+      gzip
+    ];
+
+    passthru.tests.get-version =
+      result:
+      bash.runCommand "${pname}-get-version-${version}" { } ''
+        ${result}/bin/patchelf --version
+        mkdir $out
+      '';
+
+    meta = {
+      description = "A small utility to modify the dynamic linker and RPATH of ELF executables";
+      homepage = "https://github.com/NixOS/patchelf";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.unix;
+      teams = [ lib.teams.minimal-bootstrap ];
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd patchelf-${version}
+
+    # Configure
+    bash ./configure \
+      --prefix=$out \
+      --build=${buildPlatform.config} \
+      --host=${hostPlatform.config} \
+      CC=musl-gcc \
+      CXXFLAGS=-static
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install-strip
+  ''
