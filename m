From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] minimal-bootstrap.libiberty: init at 16.2.0
Date: Wed, 25 Feb 2026 18:18:53 +0000
Message-ID: <494106.patch.125775829101@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/125775829101338551665d1da7bc19907d8556de
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |   6 ++
 .../linux/minimal-bootstrap/gcc/libiberty.nix | 100 ++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/libiberty.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index a187688943d1..d0844361a17f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -299,6 +299,12 @@ lib.makeScope
           gnutar = gnutar-latest;
         };
 
+        libiberty = callPackage ./gcc/libiberty.nix {
+          gcc = gcc10;
+          gnumake = gnumake-musl;
+          gnutar = gnutar-latest;
+        };
+
         libmpc = callPackage ./gcc/mpc.nix {
           gcc = gcc10;
           gnumake = gnumake-musl;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libiberty.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libiberty.nix
new file mode 100644
index 000000000000..0d270dc89a9f
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libiberty.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  bash,
+  coreutils,
+  gcc,
+  binutils,
+  gnupatch,
+  gnumake,
+  gnused,
+  gnugrep,
+  gawk,
+  diffutils,
+  findutils,
+  gnutar,
+  gzip,
+  bzip2,
+  xz,
+}:
+let
+  common = import ./common.nix {
+    inherit
+      lib
+      bash
+      fetchurl
+      gnutar
+      xz
+      gnupatch
+      ;
+  };
+  pname = "libiberty";
+
+  binutilsTargetPrefix = lib.optionalString (
+    hostPlatform.config != buildPlatform.config
+  ) "${hostPlatform.config}-";
+in
+bash.runCommand "${pname}-${common.version}"
+  {
+    inherit pname;
+    inherit (common) version meta;
+
+    nativeBuildInputs = [
+      gcc
+      binutils
+      gnumake
+      gnused
+      gnugrep
+      gawk
+      diffutils
+      findutils
+      gnutar
+      gzip
+      bzip2
+      xz
+    ];
+  }
+  ''
+    # Unpack
+    pushd ${common.monorepoSrc}
+
+    mkdir -p "$out/gcc"
+    cp gcc/BASE-VER gcc/DATESTAMP "$out/gcc"
+    cp -r include libiberty "$out"
+    cp config.guess config.rpath config.sub config-ml.in \
+       ltmain.sh install-sh mkinstalldirs "$out"
+    [[ -f MD5SUMS ]]; cp MD5SUMS "$out"
+
+    popd
+
+    ${common.monorepoSrc}/libiberty/configure \
+      --build=${buildPlatform.config} \
+      --host=${hostPlatform.config} \
+      --prefix="$out" \
+      --enable-install-libiberty \
+      enable_host_pie=yes
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    chmod -R +w "$out/include"
+
+    # Install
+    make -j $NIX_BUILD_CORES install-strip
+
+    # Intentionally providing plain libiberty.a in place of libiberty_pic.a1
+    cp pic/libiberty.a $out/lib/libiberty.a
+    cp pic/libiberty.a $out/lib/libiberty_pic.a
+    if [ -d "$out/lib64" ]; then
+      shopt -s dotglob
+      for lib in $out/lib64/*; do
+        mv --no-clobber "$lib" "$out/lib/"
+      done
+      shopt -u dotglob
+      rm -rf "$out/lib64"
+      ln -s lib "$out/lib64"
+    fi
+    find $out/lib -type f -exec ${binutilsTargetPrefix}strip --strip-debug {} + || true
+  ''
