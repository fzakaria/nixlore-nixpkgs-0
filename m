From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ath9k-htc-blobless-firmware-unstable: fix version
Date: Tue, 28 Jul 2026 22:30:07 +0000
Message-ID: <546851.patch.a96b9b6cb656@nixpkgs.nixlore.dev>
In-Reply-To: <546851@nixpkgs.nixlore.dev>
References: <546851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546851/commits/a96b9b6cb6564686c4beed5c1fd4d7e333a9146f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/ath9k/default.nix          |  2 +-
 ...s-and-hashes-1.4.0-unstable-2022-05-22.nix | 26 +++++++++++++++++++
 .../urls-and-hashes-unstable-2022-05-22.nix   | 26 -------------------
 3 files changed, 27 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0-unstable-2022-05-22.nix
 delete mode 100644 pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 08569929b794..4b70e7e0acd9 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -16,7 +16,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ath9k-htc-blobless-firmware";
-  version = if enableUnstable then "unstable-2022-05-22" else stableVersion;
+  version = if enableUnstable then "${stableVersion}-unstable-2022-05-22" else stableVersion;
 
   src = fetchFromGitHub (
     {
diff --git a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0-unstable-2022-05-22.nix b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0-unstable-2022-05-22.nix
new file mode 100644
index 000000000000..3a94eff77cfd
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0-unstable-2022-05-22.nix
@@ -0,0 +1,26 @@
+rec {
+  BASEDIR = "$NIX_BUILD_TOP";
+  BINUTILS_URL = "https://ftp.gnu.org/gnu/binutils/binutils-${BINUTILS_VER}.tar.bz2";
+  DL_DIR = "${TOOLCHAIN_DIR}/dl";
+  GMP_SUM = "f51c99cb114deb21a60075ffb494c1a210eb9d7cb729ed042ddb7de9534451ea";
+  GMP_URL = "https://ftp.gnu.org/gnu/gmp/gmp-${GMP_VER}.tar.bz2";
+  GCC_URL = "https://ftp.gnu.org/gnu/gcc/gcc-${GCC_VER}/gcc-${GCC_VER}.tar.gz";
+  BINUTILS_DIR = "binutils-${BINUTILS_VER}";
+  GCC_VER = "10.2.0";
+  MPFR_URL = "https://ftp.gnu.org/gnu/mpfr/mpfr-${MPFR_VER}.tar.bz2";
+  MPC_VER = "1.1.0";
+  GMP_DIR = "gmp-${GMP_VER}";
+  MPC_URL = "https://ftp.gnu.org/gnu/mpc/mpc-${MPC_VER}.tar.gz";
+  GCC_DIR = "gcc-${GCC_VER}";
+  MPC_SUM = "6985c538143c1208dcb1ac42cedad6ff52e267b47e5f970183a3e75125b43c2e";
+  GCC_SUM = "27e879dccc639cd7b0cc08ed575c1669492579529b53c9ff27b0b96265fa867d";
+  BINUTILS_SUM = "7d24660f87093670738e58bcc7b7b06f121c0fcb0ca8fc44368d675a5ef9cff7";
+  MPFR_DIR = "mpfr-${MPFR_VER}";
+  MPC_DIR = "mpc-${MPC_VER}";
+  MPFR_VER = "4.1.0";
+  GMP_VER = "6.2.0";
+  BINUTILS_VER = "2.35";
+  BUILD_DIR = "${TOOLCHAIN_DIR}/build";
+  MPFR_SUM = "feced2d430dd5a97805fa289fed3fc8ff2b094c02d05287fd6133e7f1f0ec926";
+  TOOLCHAIN_DIR = "${BASEDIR}/toolchain";
+}
diff --git a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix
deleted file mode 100644
index 3a94eff77cfd..000000000000
--- a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-rec {
-  BASEDIR = "$NIX_BUILD_TOP";
-  BINUTILS_URL = "https://ftp.gnu.org/gnu/binutils/binutils-${BINUTILS_VER}.tar.bz2";
-  DL_DIR = "${TOOLCHAIN_DIR}/dl";
-  GMP_SUM = "f51c99cb114deb21a60075ffb494c1a210eb9d7cb729ed042ddb7de9534451ea";
-  GMP_URL = "https://ftp.gnu.org/gnu/gmp/gmp-${GMP_VER}.tar.bz2";
-  GCC_URL = "https://ftp.gnu.org/gnu/gcc/gcc-${GCC_VER}/gcc-${GCC_VER}.tar.gz";
-  BINUTILS_DIR = "binutils-${BINUTILS_VER}";
-  GCC_VER = "10.2.0";
-  MPFR_URL = "https://ftp.gnu.org/gnu/mpfr/mpfr-${MPFR_VER}.tar.bz2";
-  MPC_VER = "1.1.0";
-  GMP_DIR = "gmp-${GMP_VER}";
-  MPC_URL = "https://ftp.gnu.org/gnu/mpc/mpc-${MPC_VER}.tar.gz";
-  GCC_DIR = "gcc-${GCC_VER}";
-  MPC_SUM = "6985c538143c1208dcb1ac42cedad6ff52e267b47e5f970183a3e75125b43c2e";
-  GCC_SUM = "27e879dccc639cd7b0cc08ed575c1669492579529b53c9ff27b0b96265fa867d";
-  BINUTILS_SUM = "7d24660f87093670738e58bcc7b7b06f121c0fcb0ca8fc44368d675a5ef9cff7";
-  MPFR_DIR = "mpfr-${MPFR_VER}";
-  MPC_DIR = "mpc-${MPC_VER}";
-  MPFR_VER = "4.1.0";
-  GMP_VER = "6.2.0";
-  BINUTILS_VER = "2.35";
-  BUILD_DIR = "${TOOLCHAIN_DIR}/build";
-  MPFR_SUM = "feced2d430dd5a97805fa289fed3fc8ff2b094c02d05287fd6133e7f1f0ec926";
-  TOOLCHAIN_DIR = "${BASEDIR}/toolchain";
-}
