From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] minimal-bootstrap.libmpc: init at 1.3.1
Date: Thu, 06 Aug 2026 12:54:37 +0000
Message-ID: <549867.patch.da19a96b0979@nixpkgs.nixlore.dev>
In-Reply-To: <549867@nixpkgs.nixlore.dev>
References: <549867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549867/commits/da19a96b09793c6cce046dee4da939f2f519c889
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  6 ++
 .../linux/minimal-bootstrap/gcc/mpc.nix       | 77 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/mpc.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 7f11a5add96f..60242ac986c8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -281,6 +281,12 @@ lib.makeScope
           gnutar = gnutar-latest;
         };
 
+        libmpc = callPackage ./gcc/mpc.nix {
+          gcc = gcc-latest;
+          gnumake = gnumake-musl;
+          gnutar = gnutar-latest;
+        };
+
         libmpfr = callPackage ./gcc/mpfr.nix {
           gcc = gcc-latest;
           gnumake = gnumake-musl;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/mpc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/mpc.nix
new file mode 100644
index 000000000000..0bba4f4498f3
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/mpc.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  bash,
+  coreutils,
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
+  libgmp,
+  libmpfr,
+}:
+let
+  pname = "mpc";
+  version = "1.3.1";
+  src = fetchurl {
+    url = "mirror://gnu/mpc/mpc-${version}.tar.gz";
+    hash = "sha256-q2QkkvXPiCt0qgy3MM1BCoHtzb7IlRg86TDnBsHHWbg=";
+  };
+in
+bash.runCommand "${pname}-${version}"
+  {
+    inherit pname version;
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
+
+    meta = {
+      description = "GNU Multiple Precision Complex Library, version ${version}";
+      homepage = "https://www.multiprecision.org/";
+      license = lib.licenses.lgpl3Plus;
+      teams = [ lib.teams.minimal-bootstrap ];
+      platforms = lib.platforms.unix;
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd mpc-${version}
+
+    # Configure
+    bash ./configure \
+      --prefix=$out \
+      --build=${buildPlatform.config} \
+      --host=${hostPlatform.config} \
+      --disable-dependency-tracking \
+      --with-gmp=${libgmp} \
+      --with-mpfr=${libmpfr}
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install-strip
+  ''
