From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] minimal-bootstrap.gnugrep-static: init at 3.11
Date: Thu, 06 Nov 2025 01:48:04 +0000
Message-ID: <459002.patch.58ed7d66a685@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/58ed7d66a68538a50e2a923b208877acf71db6b1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../minimal-bootstrap/gnugrep/static.nix      | 81 +++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 22e9e8e4249f..132ac09afbe1 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -146,6 +146,12 @@ lib.makeScope
         tinycc = tinycc-mes;
       };
 
+      gnugrep-static = callPackage ./gnugrep/static.nix {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       gnum4 = callPackage ./gnum4 {
         gcc = gcc-latest;
         gnumake = gnumake-musl;
@@ -304,6 +310,7 @@ lib.makeScope
         echo ${gcc8.tests.hello-world}
         echo ${gcc-latest.tests.hello-world}
         echo ${gnugrep.tests.get-version}
+        echo ${gnugrep-static.tests.get-version}
         echo ${gnum4.tests.get-version}
         echo ${gnused.tests.get-version}
         echo ${gnused-mes.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
new file mode 100644
index 000000000000..696a70a3faff
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
@@ -0,0 +1,81 @@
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
+  pname = "gnugrep-static";
+  version = "3.11";
+
+  src = fetchurl {
+    url = "mirror://gnu/grep/grep-${version}.tar.xz";
+    hash = "sha256-HbKu3eidDepCsW2VKPiUyNFdrk4ZC1muzHj1qVEnbqs=";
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
+        ${result}/bin/grep --version
+        mkdir $out
+      '';
+
+    meta = {
+      description = "GNU implementation of the Unix grep command";
+      homepage = "https://www.gnu.org/software/grep";
+      license = lib.licenses.gpl3Plus;
+      mainProgram = "grep";
+      platforms = lib.platforms.unix;
+      teams = [ lib.teams.minimal-bootstrap ];
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd grep-${version}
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
+    rm $out/bin/{egrep,fgrep}
+  ''
