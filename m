From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libzfs: rename from py-libzfs
Date: Mon, 16 Nov 2026 23:40:09 +0000
Message-ID: <589235.patch.3f7e5b997259@nixpkgs.nixlore.dev>
In-Reply-To: <589235@nixpkgs.nixlore.dev>
References: <589235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589235/commits/3f7e5b997259e4f3e7e97dee0c4768a7e83f0c69
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-zfs/package.nix       |  2 +-
 .../python-modules/libzfs/default.nix         | 60 +++++++++++++++++++
 .../python-modules/libzfs/python3.patch       | 27 +++++++++
 .../python-modules/py-libzfs/default.nix      | 60 -------------------
 .../python-modules/py-libzfs/python3.patch    | 27 ---------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 7 files changed, 91 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/development/python-modules/libzfs/default.nix
 create mode 100644 pkgs/development/python-modules/libzfs/python3.patch
 delete mode 100644 pkgs/development/python-modules/py-libzfs/default.nix
 delete mode 100644 pkgs/development/python-modules/py-libzfs/python3.patch

diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
index 7b533110ef35..d6628963a625 100644
--- a/pkgs/by-name/co/cockpit-zfs/package.nix
+++ b/pkgs/by-name/co/cockpit-zfs/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
     zfs
     cockpit.passthru.python3Packages.pyudev
-    cockpit.passthru.python3Packages.py-libzfs
+    cockpit.passthru.python3Packages.libzfs
   ];
 
   env = {
diff --git a/pkgs/development/python-modules/libzfs/default.nix b/pkgs/development/python-modules/libzfs/default.nix
new file mode 100644
index 000000000000..f03803c17213
--- /dev/null
+++ b/pkgs/development/python-modules/libzfs/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  setuptools,
+  zfs_2_3,
+}:
+
+buildPythonPackage rec {
+  pname = "libzfs";
+  version = "2.4.1-4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "45Drives";
+    repo = "python3-libzfs";
+    rev = "v${version}";
+    hash = "sha256-0VSjCwGuo2khGKs7eTRhqpZBiFWGSwyRRyLPew4jAt8=";
+  };
+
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
+  ];
+
+  # The configure script checks for ZFS headers specifically in $prefix
+  # and we don't actually use the generated install phase, so we can
+  # just lie to it in this stupid way.
+  configureFlags = [
+    "--prefix=${zfs_2_3.dev}"
+  ];
+
+  # The configure script also expects the compiler to just know where all the libraries are,
+  # so we have to help it. Also Wno-error away some constness errors.
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${zfs_2_3.dev}/include/libzfs -I${zfs_2_3.dev}/include/libspl -Wno-error=incompatible-pointer-types";
+    NIX_CFLAGS_LINK = "-L${zfs_2_3}/lib";
+  };
+
+  pythonImportsCheck = [ "libzfs" ];
+
+  meta = {
+    description = "Python libzfs bindings";
+    homepage = "https://github.com/45Drives/python3-libzfs";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ chuangzhu ];
+    # The project also supports macOS (OpenZFS on OSX, O3X), FreeBSD and OpenSolaris
+    # I don't have a machine to test out, thus only packaged for Linux
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/libzfs/python3.patch b/pkgs/development/python-modules/libzfs/python3.patch
new file mode 100644
index 000000000000..f78f0390fae0
--- /dev/null
+++ b/pkgs/development/python-modules/libzfs/python3.patch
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
diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
deleted file mode 100644
index f03803c17213..000000000000
--- a/pkgs/development/python-modules/py-libzfs/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  cython,
-  setuptools,
-  zfs_2_3,
-}:
-
-buildPythonPackage rec {
-  pname = "libzfs";
-  version = "2.4.1-4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "45Drives";
-    repo = "python3-libzfs";
-    rev = "v${version}";
-    hash = "sha256-0VSjCwGuo2khGKs7eTRhqpZBiFWGSwyRRyLPew4jAt8=";
-  };
-
-  # Remove some leftover uses of `long`, which does not exist in Python 3
-  patches = [ ./python3.patch ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "version='1.1'" "version='${version}'"
-  '';
-
-  build-system = [
-    cython
-    setuptools
-  ];
-
-  # The configure script checks for ZFS headers specifically in $prefix
-  # and we don't actually use the generated install phase, so we can
-  # just lie to it in this stupid way.
-  configureFlags = [
-    "--prefix=${zfs_2_3.dev}"
-  ];
-
-  # The configure script also expects the compiler to just know where all the libraries are,
-  # so we have to help it. Also Wno-error away some constness errors.
-  env = {
-    NIX_CFLAGS_COMPILE = "-I${zfs_2_3.dev}/include/libzfs -I${zfs_2_3.dev}/include/libspl -Wno-error=incompatible-pointer-types";
-    NIX_CFLAGS_LINK = "-L${zfs_2_3}/lib";
-  };
-
-  pythonImportsCheck = [ "libzfs" ];
-
-  meta = {
-    description = "Python libzfs bindings";
-    homepage = "https://github.com/45Drives/python3-libzfs";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ chuangzhu ];
-    # The project also supports macOS (OpenZFS on OSX, O3X), FreeBSD and OpenSolaris
-    # I don't have a machine to test out, thus only packaged for Linux
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/python-modules/py-libzfs/python3.patch b/pkgs/development/python-modules/py-libzfs/python3.patch
deleted file mode 100644
index f78f0390fae0..000000000000
--- a/pkgs/development/python-modules/py-libzfs/python3.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/libzfs.pyx b/libzfs.pyx
-index 56aabfb..0ea0e9b 100644
---- a/libzfs.pyx
-+++ b/libzfs.pyx
-@@ -2428,7 +2428,7 @@ cdef class ZFSVdev(object):
- 
-             if value.startswith(zfs.VDEV_TYPE_RAIDZ):
-                 self.nvlist['type'] = zfs.VDEV_TYPE_RAIDZ
--                self.nvlist['nparity'] = long(value[-1])
-+                self.nvlist['nparity'] = int(value[-1])
- 
-     property guid:
-         def __get__(self):
-diff --git a/nvpair.pxi b/nvpair.pxi
-index 817cafa..6a32899 100644
---- a/nvpair.pxi
-+++ b/nvpair.pxi
-@@ -380,9 +380,6 @@ cdef class NVList(object):
-                 self.set(key, value, nvpair.DATA_TYPE_NVLIST_ARRAY)
- 
-             if type(value[0]) is int:
--                self.set(key, value, nvpair.DATA_TYPE_INT32_ARRAY)
--
--            if type(value[0]) is long:
-                 self.set(key, value, nvpair.DATA_TYPE_INT64_ARRAY)
- 
-             if type(value[0]) is str or type(value) is unicode:
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3947fab6dd62..c772f3e8b81f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -562,6 +562,7 @@ mapAliases {
   py-eth-sig-utils = throw "py-eth-sig-utils has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   py-key-value-shared = throw "'py-key-value-shared' has been integrated into 'py-key-value-aio'; use 'py-key-value-aio' instead"; # Added 2026-08-17
   py-key-value-shared-test = throw "'py-key-value-shared-test' has been integrated into 'py-key-value-aio'; use 'py-key-value-aio' instead"; # Added 2026-08-17
+  py-libzfs = libzfs; # added 2026-11-16
   py-multiaddr = multiaddr; # added 2026-06-27
   py-scrypt = scrypt; # added 2025-08-07
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f1fb30a009f..4496862e40f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10002,6 +10002,8 @@ self: super: with self; {
       }
     )).py;
 
+  libzfs = callPackage ../development/python-modules/libzfs { };
+
   liccheck = callPackage ../development/python-modules/liccheck { };
 
   license-expression = callPackage ../development/python-modules/license-expression { };
@@ -14533,8 +14535,6 @@ self: super: with self; {
 
   py-libnuma = callPackage ../development/python-modules/py-libnuma { };
 
-  py-libzfs = callPackage ../development/python-modules/py-libzfs { };
-
   py-lru-cache = callPackage ../development/python-modules/py-lru-cache { };
 
   py-machineid = callPackage ../development/python-modules/py-machineid { };
