From: "Edoardo Signorini" <mail@edoars.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sage: drop cython relpaths workaround
Date: Mon, 19 Oct 2026 11:36:37 +0000
Message-ID: <575965.patch.cc792ef98aa0@nixpkgs.nixlore.dev>
In-Reply-To: <575965@nixpkgs.nixlore.dev>
References: <575965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575965/commits/cc792ef98aa0662fbb654a0dcbed999a8c9531f5
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/workaround-cython-relpaths.patch  | 32 -------------------
 pkgs/by-name/sa/sage/sage-src.nix             |  3 --
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/by-name/sa/sage/patches/workaround-cython-relpaths.patch

diff --git a/pkgs/by-name/sa/sage/patches/workaround-cython-relpaths.patch b/pkgs/by-name/sa/sage/patches/workaround-cython-relpaths.patch
deleted file mode 100644
index b79be489fc68..000000000000
--- a/pkgs/by-name/sa/sage/patches/workaround-cython-relpaths.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/src/sage/config.py.in b/src/sage/config.py.in
-index 3a95538d313..cdd551122fc 100644
---- a/src/sage/config.py.in
-+++ b/src/sage/config.py.in
-@@ -4,6 +4,8 @@ import sage
- 
- VERSION = "@PACKAGE_VERSION@"
- 
-+SAGE_BUILD_SRC = "@EDITABLE_SRC@/src"
-+
- # The following must not be used during build to determine source or installation
- # location of sagelib.  See comments in SAGE_ROOT/src/Makefile.in
- # These variables come first so that other substituted variable values can refer
-diff --git a/src/sage/misc/sageinspect.py b/src/sage/misc/sageinspect.py
-index c237af52c24..7a8e8291406 100644
---- a/src/sage/misc/sageinspect.py
-+++ b/src/sage/misc/sageinspect.py
-@@ -270,6 +270,14 @@ def _extract_embedded_position(docstring):
-         return None
- 
-     raw_filename = res.group('FILENAME')
-+
-+    # remove SAGE_BUILD_SRC prefix to workaround
-+    # https://github.com/cython/cython/pull/6755
-+    from sage.config import SAGE_BUILD_SRC
-+    from os.path import commonprefix, relpath
-+    if commonprefix([raw_filename, SAGE_BUILD_SRC]) == SAGE_BUILD_SRC:
-+        raw_filename = relpath(raw_filename, SAGE_BUILD_SRC)
-+
-     filename = raw_filename
- 
-     if not os.path.isabs(filename):
diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index b5c835f96a62..e017fdc8b73a 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -55,9 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Silence some warnings during docbuild. Imported from Arch.
     ./patches/sagedoc-silence-formatting-warnings.patch
 
-    # Workaround for https://github.com/cython/cython/pull/6755, adapted from Void. Can be removed after next Cython release.
-    ./patches/workaround-cython-relpaths.patch
-
     # Revert https://github.com/sagemath/sage/pull/40520. It causes
     # "undefined symbol: cblas_ctrmv" errors.
     ./patches/revert-blas-mesonification.patch
