From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/55] cfitsio: 4.4.1 -> 4.6.2
Date: Fri, 12 Sep 2025 07:46:24 +0000
Message-ID: <442290.patch.86b0cab11f3e@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/86b0cab11f3ee3398fa1a9de42f806e1d162343b
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enabled testing and utility tools
- Split outputs
- Switched to cmake
- Removed obsolete darwin patch
- Added patch for pkg-config file fixing paths
---
 .../by-name/cf/cfitsio/cfitsio-pc-cmake.patch | 14 +++++
 .../cf/cfitsio/darwin-rpath-universal.patch   | 21 -------
 pkgs/by-name/cf/cfitsio/package.nix           | 55 ++++++++++++++-----
 3 files changed, 55 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch
 delete mode 100644 pkgs/by-name/cf/cfitsio/darwin-rpath-universal.patch

diff --git a/pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch b/pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch
new file mode 100644
index 000000000000..4a3bdb81f246
--- /dev/null
+++ b/pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch
@@ -0,0 +1,14 @@
+diff --git a/cfitsio.pc.cmake b/cfitsio.pc.cmake
+index 949b80e..6ffcaa6 100644
+--- a/cfitsio.pc.cmake
++++ b/cfitsio.pc.cmake
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir="@CMAKE_INSTALL_FULL_LIBDIR@"
++includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+ 
+ Name: cfitsio
+ Description: FITS File Subroutine Library
diff --git a/pkgs/by-name/cf/cfitsio/darwin-rpath-universal.patch b/pkgs/by-name/cf/cfitsio/darwin-rpath-universal.patch
deleted file mode 100644
index 0ea3b55ef708..000000000000
--- a/pkgs/by-name/cf/cfitsio/darwin-rpath-universal.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff -ruN cfitsio/configure cfitsio-rpath-universal/configure
---- cfitsio/configure	2018-05-09 21:16:00.000000000 +0200
-+++ cfitsio-rpath-universal/configure	2021-10-27 12:02:25.000000000 +0200
-@@ -4829,16 +4829,7 @@
-     SHLIB_SUFFIX=".dylib"
-     CFITSIO_SHLIB="lib\${PACKAGE}.\${CFITSIO_SONAME}.\${CFITSIO_MAJOR}.\${CFITSIO_MINOR}\${SHLIB_SUFFIX}"
-     CFITSIO_SHLIB_SONAME="lib\${PACKAGE}.\${CFITSIO_SONAME}\${SHLIB_SUFFIX}"
--    case $host in
--        *darwin[56789]*)
--            SHLIB_LD="$CC -dynamiclib -install_name lib\${PACKAGE}.\${CFITSIO_SONAME}\${SHLIB_SUFFIX} -compatibility_version \${CFITSIO_SONAME} -current_version \${CFITSIO_SONAME}.\${CFITSIO_MAJOR}.\${CFITSIO_MINOR}.\${CFITSIO_MICRO}"
--            ;;
--        *)
--            # Build 'Universal' binaries (i386 & x86_64 architectures) and
--            # use rpath token on Darwin 10.x or newer:
--            SHLIB_LD="$CC -dynamiclib $C_UNIV_SWITCH -headerpad_max_install_names -install_name @rpath/lib\${PACKAGE}.\${CFITSIO_SONAME}\${SHLIB_SUFFIX} -compatibility_version \${CFITSIO_SONAME} -current_version \${CFITSIO_SONAME}.\${CFITSIO_MAJOR}.\${CFITSIO_MINOR}.\${CFITSIO_MICRO}"
--            ;;
--    esac
-+    SHLIB_LD="$CC -dynamiclib -install_name ${out}/lib/lib\${PACKAGE}.\${CFITSIO_SONAME}\${SHLIB_SUFFIX} -compatibility_version \${CFITSIO_SONAME} -current_version \${CFITSIO_SONAME}.\${CFITSIO_MAJOR}.\${CFITSIO_MINOR}"
- 
-     lhea_shlib_cflags="-fPIC -fno-common"
-     ;;
diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index 679d01068bfa..dcd247d9aba4 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -1,7 +1,8 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
+  cmake,
   bzip2,
   curl,
   zlib,
@@ -9,15 +10,28 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cfitsio";
-  version = "4.4.1";
+  version = "4.6.2";
 
-  src = fetchurl {
-    url = "https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/c/cfitsio-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ZqHcPyGAD57qvZ6sV3uR/N2aq7pnj7ujuFJzGRENHSU=";
+  src = fetchFromGitHub {
+    owner = "HEASARC";
+    repo = finalAttrs.pname;
+    tag = "${finalAttrs.pname}-${finalAttrs.version}";
+    hash = "sha256-WLsX23hNhaITjCvMEV7NUEvyDfQiObSJt1qFC12z7wY=";
   };
 
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "doc"
+  ];
+
   patches = [
-    ./darwin-rpath-universal.patch
+    ./cfitsio-pc-cmake.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
   ];
 
   buildInputs = [
@@ -26,9 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  configureFlags = [
-    "--with-bzip2=${bzip2.out}"
-    "--enable-reentrant"
+  cmakeFlags = [
+    "-DUSE_PTHREADS=ON"
+    "-DTESTS=ON"
+    "-DUTILS=ON"
+    "-DUSE_BZIP2=ON"
   ];
 
   env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
@@ -36,14 +52,25 @@ stdenv.mkDerivation (finalAttrs: {
     # not showing us gethostbyname()
     NIX_CFLAGS_COMPILE = "-D__BSD_VISIBLE=1";
   };
-
   hardeningDisable = [ "format" ];
 
-  # Shared-only build
-  buildFlags = [ "shared" ];
+  doCheck = true;
+  doInstallCheck = true;
+
+  # On testing cfitsio: https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/c/README
+  installCheckPhase = ''
+    ./TestProg > testprog.lis
+    diff -s testprog.lis ../testprog.out
+    cmp testprog.fit ../testprog.std
+  '';
 
-  postPatch = ''
-    sed -e '/^install:/s/libcfitsio.a //' -e 's@/bin/@@g' -i Makefile.in
+  # Fixup installation
+  # Remove installed test tools and benchmark
+  postInstall = ''
+    install -Dm644 -t "$out/share/doc/${finalAttrs.pname}" ../docs/*.pdf
+    rm "$out/bin/cookbook"
+    rmdir "$out/bin"
+    rm "$bin/bin/smem" "$bin/bin/speed"
   '';
 
   meta = {
