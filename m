From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] minimal-bootstrap.libgmp: init at 6.3.0
Date: Thu, 06 Aug 2026 12:54:35 +0000
Message-ID: <549867.patch.945300a3251a@nixpkgs.nixlore.dev>
In-Reply-To: <549867@nixpkgs.nixlore.dev>
References: <549867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549867/commits/945300a3251ade9b117a2a412f3d0ee759c80aa7
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../linux/minimal-bootstrap/gcc/gmp.nix       | 83 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/gmp.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index ac31f89dfa66..6e0ff3eb8551 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -274,6 +274,13 @@ lib.makeScope
 
         heirloom-devtools = callPackage ./heirloom-devtools { tinycc = tinycc-mes; };
 
+        libgmp = callPackage ./gcc/gmp.nix {
+          gcc-buildbuild = gcc-latest;
+          gcc = gcc-latest;
+          gnumake = gnumake-musl;
+          gnutar = gnutar-latest;
+        };
+
         linux-headers = callPackage ./linux-headers {
           gcc = gcc-latest;
           gnumake = gnumake-musl;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/gmp.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/gmp.nix
new file mode 100644
index 000000000000..87f205ebe9af
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/gmp.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  bash,
+  coreutils,
+  gcc-buildbuild,
+  gcc,
+  binutils,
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
+  pname = "gmp";
+  version = "6.3.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/gmp/gmp-${version}.tar.xz";
+    hash = "sha256-o8K4AgG4nmhhb0rTC8Zq7kknw85Q4zkpyoGdXENTiJg=";
+  };
+in
+bash.runCommand "${pname}-${version}"
+  {
+    inherit pname version;
+
+    nativeBuildInputs = [
+      gcc
+      gcc-buildbuild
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
+
+    meta = {
+      description = "The GNU Multiple Precision Arithmetic Library, version ${version}";
+      homepage = "https://gmplib.org/";
+      license = with lib.licenses; [
+        lgpl3Only
+        gpl2Only
+      ];
+      teams = [ lib.teams.minimal-bootstrap ];
+      platforms = lib.platforms.unix;
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd gmp-${version}
+
+    # Configure
+    bash ./configure \
+      --prefix=$out \
+      --build=${buildPlatform.config} \
+      --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
+      --with-pic \
+      --disable-assembly \
+      CFLAGS=-std=c99 \
+      M4=false
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install-strip
+  ''
