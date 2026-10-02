From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroaring: link against nixpkgs croaring, not vendored amalgamation
Date: Fri, 02 Oct 2026 15:05:11 +0000
Message-ID: <569480.patch.6dce11161ebc@nixpkgs.nixlore.dev>
In-Reply-To: <569480@nixpkgs.nixlore.dev>
References: <569480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569480/commits/6dce11161ebcc634acb5dd46d6bc23a20484088d
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setup.py always compiled the bundled pyroaring/roaring.c amalgamation
(CRoaring v4.2.3) into the extension regardless of any CFLAGS/LDFLAGS,
and croaring.dev/croaring.lib don't exist since croaring is a
single-output derivation. Patch setup.py to link against system
libroaring instead, fix croaring.pxd's include path to
roaring/roaring.h (nixpkgs' croaring installs headers under
include/roaring/), remove the vendored roaring.c/.h, and add croaring
to buildInputs so the compiler/linker pick it up via the standard
setup hooks.

Assisted-by: Claude <noreply@anthropic.com>
---
 .../python-modules/pyroaring/default.nix      | 14 ++++++-
 .../pyroaring/use-system-croaring.patch       | 40 +++++++++++++++++++
 2 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pyroaring/use-system-croaring.patch

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index 7e13361143c7..db1f82240e86 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -4,11 +4,11 @@
   fetchFromGitHub,
   cython,
   setuptools,
+  croaring,
   hypothesis,
   pytestCheckHook,
   nix-update-script,
 }:
-
 buildPythonPackage rec {
   pname = "pyroaring";
   version = "1.1.0";
@@ -21,11 +21,23 @@ buildPythonPackage rec {
     hash = "sha256-hCllqGcyPRVC7Bh4gvXv0NYRCD7Hqh0OMB6Ab3miA6o=";
   };
 
+  patches = [
+    # Link against nixpkgs' croaring instead of building the vendored
+    # amalgamation (pyroaring/roaring.{c,h}).
+    ./use-system-croaring.patch
+  ];
+
+  postPatch = ''
+    rm pyroaring/roaring.c pyroaring/roaring.h
+  '';
+
   build-system = [
     cython
     setuptools
   ];
 
+  buildInputs = [ croaring ];
+
   pythonImportsCheck = [ "pyroaring" ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/development/python-modules/pyroaring/use-system-croaring.patch b/pkgs/development/python-modules/pyroaring/use-system-croaring.patch
new file mode 100644
index 000000000000..7e086d236ae8
--- /dev/null
+++ b/pkgs/development/python-modules/pyroaring/use-system-croaring.patch
@@ -0,0 +1,40 @@
+diff --git c/pyroaring/croaring.pxd i/pyroaring/croaring.pxd
+index 9b94de5..aae5cd6 100644
+--- c/pyroaring/croaring.pxd
++++ i/pyroaring/croaring.pxd
+@@ -1,7 +1,7 @@
+ from libc.stdint cimport uint8_t, int32_t, uint32_t, uint64_t, int64_t
+ from libcpp cimport bool
+ 
+-cdef extern from "roaring.h":
++cdef extern from "roaring/roaring.h":
+     ctypedef struct roaring_array_t:
+         pass
+     ctypedef struct roaring_bitmap_t:
+diff --git c/setup.py i/setup.py
+index 270a9cf..1c779e2 100755
+--- c/setup.py
++++ i/setup.py
+@@ -64,20 +64,11 @@ else:
+         'pyroaring',
+         sources=[os.path.join(PKG_DIR, 'pyroaring.pyx')],
+         extra_compile_args=compile_args + ["-std=c++11"],
++        libraries=['roaring'],
+         language='c++',
+     )
+ 
+-    # Because we compile croaring with a c compiler with sometimes incompatible arguments,
+-    # define croaring compilation with an extra argument for the c11 standard, which is
+-    # required for atomic support.
+-    croaring = (
+-        'croaring',
+-        {
+-            'sources': [os.path.join(PKG_DIR, 'roaring.c')],
+-            "extra_compile_args": compile_args + ["-std=c11"],
+-        },
+-    )
+-    libraries = [croaring]
++    libraries = None
+ 
+ setup(
+     name='pyroaring',
