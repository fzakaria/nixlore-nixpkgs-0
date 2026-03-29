From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrent-rasterbar: 2.0.11 -> 2.0.12
Date: Sun, 29 Mar 2026 02:35:27 +0000
Message-ID: <504569.patch.85cb4f8ce57f@nixpkgs.nixlore.dev>
In-Reply-To: <504569@nixpkgs.nixlore.dev>
References: <504569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504569/commits/85cb4f8ce57fa34b765c06beb24cbd327ad6510a
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../distutils.patch                           | 20 -------------------
 .../li/libtorrent-rasterbar-2_0_x/package.nix |  7 +++----
 .../python-destdir.patch                      | 13 ++++++++++++
 3 files changed, 16 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/li/libtorrent-rasterbar-2_0_x/distutils.patch
 create mode 100644 pkgs/by-name/li/libtorrent-rasterbar-2_0_x/python-destdir.patch

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/distutils.patch b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/distutils.patch
deleted file mode 100644
index 57c90b69808c..000000000000
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/distutils.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
-index 2f4de4854..a68d547e6 100644
---- a/bindings/python/CMakeLists.txt
-+++ b/bindings/python/CMakeLists.txt
-@@ -95,8 +95,13 @@ if (python-install-system-dir)
- else()
- 	execute_process(
- 		COMMAND "${Python3_EXECUTABLE}" -c [=[
--import distutils.sysconfig
--print(distutils.sysconfig.get_python_lib(prefix='', plat_specific=True))
-+try:
-+	import distutils.sysconfig
-+	print(distutils.sysconfig.get_python_lib(prefix='', plat_specific=True))
-+except ModuleNotFoundError:
-+	import os, sys
-+	version = f"{sys.version_info.major}.{sys.version_info.minor}"
-+	print(os.sep.join(["lib", f"python{version}", "site-packages"]))
- ]=]
- 		OUTPUT_VARIABLE _PYTHON3_SITE_ARCH
- 		OUTPUT_STRIP_TRAILING_WHITESPACE
diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
index f9c578dca6f9..82626adf9740 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
@@ -17,14 +17,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtorrent-rasterbar";
-  version = "2.0.11";
+  version = "2.0.12";
 
   src = fetchFromGitHub {
     owner = "arvidn";
     repo = "libtorrent";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-iph42iFEwP+lCWNPiOJJOejISFF6iwkGLY9Qg8J4tyo=";
+    hash = "sha256-JbNOKzB830VQkZjC8ZAmzbu/7nkAgyD8cOr22uYbIGQ=";
   };
 
   nativeBuildInputs = [
@@ -40,8 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   patches = [
-    # provide distutils alternative for python 3.12
-    ./distutils.patch
+    ./python-destdir.patch
   ];
 
   # https://github.com/arvidn/libtorrent/issues/6865
diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/python-destdir.patch b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/python-destdir.patch
new file mode 100644
index 000000000000..d1965bd1fa7a
--- /dev/null
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/python-destdir.patch
@@ -0,0 +1,13 @@
+diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
+index 4e8ee816b..ff1981d84 100644
+--- a/bindings/python/CMakeLists.txt
++++ b/bindings/python/CMakeLists.txt
+@@ -106,7 +106,7 @@ endif()
+ message(STATUS "Python 3 site packages: ${_PYTHON3_SITE_ARCH}")
+ message(STATUS "Python 3 extension suffix: ${Python3_SOABI}")
+ 
+-install(TARGETS python-libtorrent DESTINATION "${_PYTHON3_SITE_ARCH}")
++install(TARGETS python-libtorrent DESTINATION "\$ENV{DESTDIR}${_PYTHON3_SITE_ARCH}")
+ 
+ if (python-egg-info)
+ 	set(SETUP_PY_IN "${CMAKE_CURRENT_SOURCE_DIR}/setup.py.cmake.in")
