From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.py-libzfs: 25.10.1 -> 2.4.1-4, fix build
Date: Sun, 20 Sep 2026 16:09:08 +0000
Message-ID: <565276.patch.2b34ab964b51@nixpkgs.nixlore.dev>
In-Reply-To: <565276@nixpkgs.nixlore.dev>
References: <565276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565276/commits/2b34ab964b51ec3635b196167d723e868c5dc64e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to 45drives fork that is kinda maintained and builds with modern cython BUT
- configure script is still exceptionally cursed
- metadata in setup.py is wrong
- only consumer is cockpit-zfs from the same people
- upstream debian repo is literally just gone
- why is any of this Like This
---
 .../python-modules/py-libzfs/default.nix      | 61 ++++++++++---------
 .../python-modules/py-libzfs/python3.patch    | 27 ++++++++
 2 files changed, 60 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/py-libzfs/python3.patch

diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
index 7161f2bfe109..f03803c17213 100644
--- a/pkgs/development/python-modules/py-libzfs/default.nix
+++ b/pkgs/development/python-modules/py-libzfs/default.nix
@@ -1,51 +1,56 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
-  cython_0,
+  cython,
+  setuptools,
   zfs_2_3,
 }:
 
 buildPythonPackage rec {
-  pname = "py-libzfs";
-  version = "25.10.1";
-  format = "setuptools";
+  pname = "libzfs";
+  version = "2.4.1-4";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "truenas";
-    repo = "py-libzfs";
-    rev = "TS-${version}";
-    hash = "sha256-kme5qUG0Nsya8HxU/oMHP1AidoMMOob/EON8sZMzKKI=";
+    owner = "45Drives";
+    repo = "python3-libzfs";
+    rev = "v${version}";
+    hash = "sha256-0VSjCwGuo2khGKs7eTRhqpZBiFWGSwyRRyLPew4jAt8=";
   };
 
-  patches = [
-    # Upstream has open PR. Debian uses the patch.
-    # https://github.com/truenas/py-libzfs/pull/277
-    (fetchpatch2 {
-      url = "https://salsa.debian.org/python-team/packages/py-libzfs/-/raw/debian/0.0+git20240510.5ae7d5e-1/debian/patches/fix-compilation-on-gcc-14.patch";
-      hash = "sha256-KLxRx2k1LQGtmzMqJe9b84ApOnIXn8ZeBZun5BAxEjc=";
-    })
+  # Remove some leftover uses of `long`, which does not exist in Python 3
+  patches = [ ./python3.patch ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='1.1'" "version='${version}'"
+  '';
+
+  build-system = [
+    cython
+    setuptools
   ];
 
-  build-system = [ cython_0 ];
-  buildInputs = [ zfs_2_3 ];
+  # The configure script checks for ZFS headers specifically in $prefix
+  # and we don't actually use the generated install phase, so we can
+  # just lie to it in this stupid way.
+  configureFlags = [
+    "--prefix=${zfs_2_3.dev}"
+  ];
 
-  # Passing CFLAGS in configureFlags does not work, see https://github.com/truenas/py-libzfs/issues/107
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace configure \
-      --replace-fail \
-        'CFLAGS="-DCYTHON_FALLTHROUGH"' \
-        'CFLAGS="-DCYTHON_FALLTHROUGH -I${zfs_2_3.dev}/include/libzfs -I${zfs_2_3.dev}/include/libspl"' \
-      --replace-fail 'zof=false' 'zof=true'
-  '';
+  # The configure script also expects the compiler to just know where all the libraries are,
+  # so we have to help it. Also Wno-error away some constness errors.
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${zfs_2_3.dev}/include/libzfs -I${zfs_2_3.dev}/include/libspl -Wno-error=incompatible-pointer-types";
+    NIX_CFLAGS_LINK = "-L${zfs_2_3}/lib";
+  };
 
   pythonImportsCheck = [ "libzfs" ];
 
   meta = {
     description = "Python libzfs bindings";
-    homepage = "https://github.com/truenas/py-libzfs";
+    homepage = "https://github.com/45Drives/python3-libzfs";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ chuangzhu ];
     # The project also supports macOS (OpenZFS on OSX, O3X), FreeBSD and OpenSolaris
diff --git a/pkgs/development/python-modules/py-libzfs/python3.patch b/pkgs/development/python-modules/py-libzfs/python3.patch
new file mode 100644
index 000000000000..f78f0390fae0
--- /dev/null
+++ b/pkgs/development/python-modules/py-libzfs/python3.patch
@@ -0,0 +1,27 @@
+diff --git a/libzfs.pyx b/libzfs.pyx
+index 56aabfb..0ea0e9b 100644
+--- a/libzfs.pyx
++++ b/libzfs.pyx
+@@ -2428,7 +2428,7 @@ cdef class ZFSVdev(object):
+ 
+             if value.startswith(zfs.VDEV_TYPE_RAIDZ):
+                 self.nvlist['type'] = zfs.VDEV_TYPE_RAIDZ
+-                self.nvlist['nparity'] = long(value[-1])
++                self.nvlist['nparity'] = int(value[-1])
+ 
+     property guid:
+         def __get__(self):
+diff --git a/nvpair.pxi b/nvpair.pxi
+index 817cafa..6a32899 100644
+--- a/nvpair.pxi
++++ b/nvpair.pxi
+@@ -380,9 +380,6 @@ cdef class NVList(object):
+                 self.set(key, value, nvpair.DATA_TYPE_NVLIST_ARRAY)
+ 
+             if type(value[0]) is int:
+-                self.set(key, value, nvpair.DATA_TYPE_INT32_ARRAY)
+-
+-            if type(value[0]) is long:
+                 self.set(key, value, nvpair.DATA_TYPE_INT64_ARRAY)
+ 
+             if type(value[0]) is str or type(value) is unicode:
