From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] minimal-bootstrap.gnum4: init at 1.4.20
Date: Thu, 06 Nov 2025 01:48:00 +0000
Message-ID: <459002.patch.7337fbcf70b9@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002/commits/7337fbcf70b920bacabf58c3c1614186b3132bd4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../linux/minimal-bootstrap/gnum4/default.nix | 79 +++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 67a4c3db5acf..81ec77e88f89 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -134,6 +134,12 @@ lib.makeScope
         tinycc = tinycc-mes;
       };
 
+      gnum4 = callPackage ./gnum4 {
+        gcc = gcc-latest;
+        gnumake = gnumake-musl;
+        gnutar = gnutar-latest;
+      };
+
       gnumake = callPackage ./gnumake { tinycc = tinycc-bootstrappable; };
 
       gnumake-musl = callPackage ./gnumake/musl.nix {
@@ -280,6 +286,7 @@ lib.makeScope
         echo ${gcc8.tests.hello-world}
         echo ${gcc-latest.tests.hello-world}
         echo ${gnugrep.tests.get-version}
+        echo ${gnum4.tests.get-version}
         echo ${gnused.tests.get-version}
         echo ${gnused-mes.tests.get-version}
         echo ${gnutar.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix
new file mode 100644
index 000000000000..b999ce6369bf
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix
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
+  pname = "gnum4";
+  version = "1.4.20";
+
+  src = fetchurl {
+    url = "mirror://gnu/m4/m4-${version}.tar.xz";
+    hash = "sha256-4jbqOhzPX2wnCxxLtgcm83H6SUWajqrryQshazKNrys=";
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
+        ${result}/bin/m4 --version
+        mkdir $out
+      '';
+
+    meta = {
+      description = "GNU M4, a macro processor";
+      homepage = "https://www.gnu.org/software/m4/";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.unix;
+      mainProgram = "m4";
+      teams = [ lib.teams.minimal-bootstrap ];
+    };
+  }
+  ''
+    # Unpack
+    tar xf ${src}
+    cd m4-${version}
+
+    # Configure
+    bash ./configure \
+      --prefix=$out \
+      --build=${buildPlatform.config} \
+      --host=${hostPlatform.config} \
+      CC=musl-gcc
+
+    # Build
+    make -j $NIX_BUILD_CORES
+
+    # Install
+    make -j $NIX_BUILD_CORES install
+  ''
