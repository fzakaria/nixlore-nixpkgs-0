From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.{shiboken2,pyside2}: fix build
Date: Sat, 21 Nov 2026 21:52:43 +0000
Message-ID: <591488.patch.09354c850b13@nixpkgs.nixlore.dev>
In-Reply-To: <591488@nixpkgs.nixlore.dev>
References: <591488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591488/commits/09354c850b13f62b0ec073c3ff2b8c04a1b42467
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Support-building-with-Python-3.13.patch   | 30 +++++++++++++++++++
 .../python-modules/pyside2/default.nix        |  1 +
 .../python-modules/shiboken2/default.nix      |  2 +-
 3 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pyside2/Support-building-with-Python-3.13.patch

diff --git a/pkgs/development/python-modules/pyside2/Support-building-with-Python-3.13.patch b/pkgs/development/python-modules/pyside2/Support-building-with-Python-3.13.patch
new file mode 100644
index 000000000000..4642014f3d2d
--- /dev/null
+++ b/pkgs/development/python-modules/pyside2/Support-building-with-Python-3.13.patch
@@ -0,0 +1,30 @@
+Python 3.13 removed the private _PyLong_AsInt() from its headers and added
+the public PyLong_AsInt(). Use the public function there.
+
+The build scripts refuse to run on a Python version that is not listed in
+the classifiers, so list 3.13.
+
+--- a/build_scripts/config.py
++++ b/build_scripts/config.py
+@@ -96,6 +96,7 @@
+             'Programming Language :: Python :: 3.10',
+             'Programming Language :: Python :: 3.11',
+             'Programming Language :: Python :: 3.12',
++            'Programming Language :: Python :: 3.13',
+         ]
+ 
+         self.setup_script_dir = None
+--- a/sources/shiboken2/libshiboken/pep384impl.h
++++ b/sources/shiboken2/libshiboken/pep384impl.h
+@@ -184,7 +184,11 @@
+ #ifdef Py_LIMITED_API
+ LIBSHIBOKEN_API int _PepLong_AsInt(PyObject *);
+ #else
++#if PY_VERSION_HEX >= 0x030d0000
++#define _PepLong_AsInt PyLong_AsInt
++#else
+ #define _PepLong_AsInt _PyLong_AsInt
+ #endif
++#endif
+
+ /*****************************************************************************
diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
index 560221978cca..5fb3c852e30c 100644
--- a/pkgs/development/python-modules/pyside2/default.nix
+++ b/pkgs/development/python-modules/pyside2/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
     ./Final-details-to-enable-3.12-wheel-compatibility.patch
     ./Python-3.12-Fix-the-structure-of-class-property.patch
     ./Support-running-PySide-on-Python-3.12.patch
+    ./Support-building-with-Python-3.13.patch
     ./shiboken2-clang-Fix-and-simplify-resolveType-helper.patch
     ./shiboken2-clang-Fix-build-with-clang-16.patch
     ./shiboken2-clang-Fix-clashes-between-type-name-and-enumera.patch
diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index 9adee3dd4187..76e4f17d4a45 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -69,6 +69,6 @@ stdenv.mkDerivation {
     ];
     homepage = "https://wiki.qt.io/Qt_for_Python";
     maintainers = [ ];
-    broken = python.pythonAtLeast "3.13";
+    broken = python.pythonAtLeast "3.14";
   };
 }
