From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] minimal-bootstrap.xz-static: init at 5.4.3
Date: Mon, 12 Jan 2026 12:18:40 +0000
Message-ID: <479322.patch.32d0401736c7@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322/commits/32d0401736c7fea20c98126b9dc6283877d12439
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  6 ++
 .../linux/minimal-bootstrap/xz/static.nix     | 87 +++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 25cedd7548b4..30087044872f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -355,6 +355,12 @@ lib.makeScope
         gnutar = gnutar-musl;
       };
 
+      xz-static = callPackage ./xz/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       zlib = callPackage ./zlib {
         gcc = gcc-latest;
         gnumake = gnumake-musl;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
new file mode 100644
index 000000000000..459722161829
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPlatform,
+  hostPlatform,
+  fetchurl,
+  bash,
+  binutils,
+  gcc,
+  gnumake,
+  gnused,
+  gnugrep,
+  gawk,
+  gnutar,
+  gzip,
+  musl,
+}:
+let
+  pname = "xz";
+  version = "5.8.2";
+
+  src = fetchurl {
+    url = "https://tukaani.org/xz/xz-${version}.tar.gz";
+    hash = "sha256-zgnFCllieGuD5do4nJDdLBXs0JgKJY3QH3D5585YqPE=";
+  };
+in
+bash.runCommand "${pname}-${version}"
+  {
+    inherit pname version;
+
+    nativeBuildInputs = [
+      binutils
+      gcc
+      musl
+      gnumake
+      gnused
+      gnugrep
+      gawk
+      gnutar
+      gzip
+    ];
+
+    passthru.tests.get-version =
+      result:
+      bash.runCommand "${pname}-get-version-${version}" { } ''
+        ${lib.getExe result} --version
+        mkdir $out
+      '';
+
+    meta = {
+      description = "General-purpose data compression software, successor of LZMA";
+      homepage = "https://tukaani.org/xz";
+      license = with lib.licenses; [
+        gpl2Plus
+        lgpl21Plus
+      ];
+      teams = [ lib.teams.minimal-bootstrap ];
+      platforms = lib.platforms.unix;
+      mainProgram = "xz";
+    };
+  }
+  ''
+    # Unpack
+    tar xzf ${src}
+    cd xz-${version}
+
+    # Configure
+    export CC=musl-gcc
+    export CFLAGS=-static
+    export CXXFLAGS=-static
+    export LDFLAGS=-static
+    bash ./configure \
+      --prefix=$out \
+      --build=${buildPlatform.config} \
+      --host=${hostPlatform.config} \
+      --disable-debug \
+      --disable-dependency-tracking \
+      --disable-silent-rules \
+      --disable-nls \
+      --disable-shared \
+      --disable-assembler
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install
+  ''
