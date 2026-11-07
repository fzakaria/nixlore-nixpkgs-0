From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpm: 4.20.1 -> 6.1.0
Date: Sat, 07 Nov 2026 19:06:39 +0000
Message-ID: <584642.patch.0f604edf4a83@nixpkgs.nixlore.dev>
In-Reply-To: <584642@nixpkgs.nixlore.dev>
References: <584642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584642/commits/0f604edf4a83d622d6542c2c72948fe8a58c2916
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://rpm.org/releases/6.1.0
https://rpm.org/releases/6.0.0

The Darwin patch should not be needed anymore, upstream code now uses
sigaction() instead of signal().

Took the opportunity to build directly from the sources instead of
intermediary tarball.

Fixes #526344 (CVE-2026-44604)
Fixes #549784 (CVE-2026-44605)
---
 pkgs/by-name/rp/rpm/package.nix              | 50 ++++++++------------
 pkgs/by-name/rp/rpm/sighandler_t-macos.patch | 19 --------
 2 files changed, 19 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/rp/rpm/sighandler_t-macos.patch

diff --git a/pkgs/by-name/rp/rpm/package.nix b/pkgs/by-name/rp/rpm/package.nix
index 1b1d3a42599e..17d1250d8076 100644
--- a/pkgs/by-name/rp/rpm/package.nix
+++ b/pkgs/by-name/rp/rpm/package.nix
@@ -3,31 +3,29 @@
   lib,
   pkg-config,
   cmake,
-  fetchurl,
+  fetchFromGitHub,
   zlib,
   bzip2,
   file,
   elfutils,
   libarchive,
+  libcap_ng,
   readline,
   audit,
   popt,
   xz,
   python3,
-  lua5_4,
+  lua5_5,
   llvmPackages,
   sqlite,
   zstd,
   libcap,
-  darwinMinVersionHook,
-  openssl,
   #, libselinux
   rpm-sequoia,
   gettext,
   systemd,
-  bubblewrap,
-  autoconf,
   gnupg,
+  scdoc,
 
   # Disable the unshare RPM plugin, which can be useful if
   # RPM is ran within the Nix sandbox.
@@ -35,25 +33,25 @@
 }:
 
 let
-  lua = lua5_4;
+  lua = lua5_5;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rpm";
-  version = "4.20.1";
+  version = "6.1.0";
 
-  src = fetchurl {
-    url = "https://ftp.osuosl.org/pub/rpm/releases/rpm-${lib.versions.majorMinor version}.x/rpm-${version}.tar.bz2";
-    hash = "sha256-UmR+EmODZFM6tnHLyOSFyW+fCIidk/4O0QSmYyZhEk8=";
+  src = fetchFromGitHub {
+    owner = "rpm-software-management";
+    repo = "rpm";
+    tag = "rpm-${finalAttrs.version}-release";
+    hash = "sha256-+ugPW3dJ2qULYTIkgS1g6MU5otnF26SJe8ltsFrpUiE=";
   };
 
   postPatch = ''
     sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python3.sitePackages}#' python/CMakeLists.txt
     sed -i 's#PATHS ENV MYPATH#PATHS ENV PATH#' CMakeLists.txt
-  ''
-  # clang: error: unknown argument: '-fhardened'
-  + lib.optionalString stdenv.cc.isClang ''
+    # Compat symlinks assume CMAKE_INSTALL_BINDIR is relative
     substituteInPlace CMakeLists.txt \
-      --replace-fail "-fhardened" ""
+      --replace-fail "../../\''${CMAKE_INSTALL_BINDIR}" "\''${CMAKE_INSTALL_FULL_BINDIR}"
   '';
 
   outputs = [
@@ -68,11 +66,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    autoconf
     python3
     gettext
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ];
+    scdoc
+  ];
   buildInputs = [
     bzip2
     zlib
@@ -82,7 +79,6 @@ stdenv.mkDerivation rec {
     xz
     lua
     sqlite
-    openssl
     readline
     rpm-sequoia
     gnupg
@@ -92,10 +88,7 @@ stdenv.mkDerivation rec {
     libcap
     audit
     systemd
-  ];
-
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    ./sighandler_t-macos.patch
+    libcap_ng
   ];
 
   cmakeFlags = [
@@ -105,13 +98,7 @@ stdenv.mkDerivation rec {
 
     "-DCMAKE_INSTALL_LOCALSTATEDIR=/var"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-DMKTREE_BACKEND=rootfs"
-  ]
   ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    # Test suite rely on either podman or bubblewrap
-    "-DENABLE_TESTSUITE=OFF"
-
     "-DWITH_CAP=OFF"
     "-DWITH_AUDIT=OFF"
     "-DWITH_ACL=OFF"
@@ -131,6 +118,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform elfutils) elfutils;
 
   enableParallelBuilding = true;
+  __structuredAttrs = true;
 
   meta = {
     homepage = "https://www.rpm.org/";
@@ -142,4 +130,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
diff --git a/pkgs/by-name/rp/rpm/sighandler_t-macos.patch b/pkgs/by-name/rp/rpm/sighandler_t-macos.patch
deleted file mode 100644
index e406c8c23f41..000000000000
--- a/pkgs/by-name/rp/rpm/sighandler_t-macos.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Revert "signal() returns sighandler_t, not void *"
-
-sadly, on darwin, sighandler_t is not defined
-
-This reverts commit 7bb4dfd0bcadc7c6177d6fe88a4bcccf7fac98b9
-
-diff --git a/build/rpmfc.c b/build/rpmfc.c
-index 86dd36d14..48643a321 100644
---- a/build/rpmfc.c
-+++ b/build/rpmfc.c
-@@ -295,7 +295,7 @@ static int getOutputFrom(ARGV_t argv,
- 	return -1;
-     }
-     
--    sighandler_t oldhandler = signal(SIGPIPE, SIG_IGN);
-+    void *oldhandler = signal(SIGPIPE, SIG_IGN);
- 
-     child = fork();
-     if (child < 0) {
