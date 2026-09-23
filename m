From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cupy: 14.1.1 -> 14.2.0
Date: Wed, 23 Sep 2026 19:04:57 +0000
Message-ID: <566291.patch.2a53e7f0ebb3@nixpkgs.nixlore.dev>
In-Reply-To: <566291@nixpkgs.nixlore.dev>
References: <566291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566291/commits/2a53e7f0ebb303a3a82f0f45477eba15af8c7e72
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last hunk in `link-static-libraries.patch` was dropped because
upstream dropped that code block in:
https://github.com/cupy/cupy/commit/f93a1630cc5f8be5cc35402067428af2cbd0e0ee

Also unblocks build failure on `aarch64-linux` (that I know of).
---
 pkgs/development/python-modules/cupy/default.nix    | 13 ++-----------
 .../python-modules/cupy/link-static-libraries.patch | 12 ------------
 2 files changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index c1326581981d..cd14c844dd99 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   cudaPackages,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   cython,
@@ -20,7 +19,7 @@
 
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "cupy";
-  version = "14.1.1";
+  version = "14.2.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,21 +28,13 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     repo = "cupy";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-8jreEbQA24V7EAD87z3uFwlr3LPDoGRCvF5vbf2dKvI=";
+    hash = "sha256-EYje+FnIVIsd+rVrCkwXXyLp6jnPTTFpuRRri88XK0k=";
   };
 
   patches = [
     # Let cupy_setup_build.py find static libraries (.a) from buildInputs.
     # By default, it looks for them in `$CUDA_PATH/lib{64,}`.
     ./link-static-libraries.patch
-
-    # Fix test collection with pytest>=9
-    # https://github.com/cupy/cupy/pull/10020
-    (fetchpatch {
-      name = "pytest-9-compat.patch";
-      url = "https://github.com/cupy/cupy/commit/6f52f1541e0e047cdb84286793d6110567bce5c8.patch";
-      hash = "sha256-D4VjOL0XO8gnfItGC/2MjuWYCJ7eNJYFn8jIyM+EojM=";
-    })
   ];
 
   postPatch =
diff --git a/pkgs/development/python-modules/cupy/link-static-libraries.patch b/pkgs/development/python-modules/cupy/link-static-libraries.patch
index 205e2b890f0f..6615ba50b3af 100644
--- a/pkgs/development/python-modules/cupy/link-static-libraries.patch
+++ b/pkgs/development/python-modules/cupy/link-static-libraries.patch
@@ -16,15 +16,3 @@ finds them in the (nix) `buildInputs`.
 
          compile_args = s.setdefault('extra_compile_args', [])
          link_args = s.setdefault('extra_link_args', [])
-@@ -490,9 +487,8 @@
-             if (not no_cuda and not use_hip
-                     and PLATFORM_LINUX
-                     and f == 'cupy.cuda.function'):
--                s_file['extra_objects'] = (
--                    s_file.get('extra_objects', [])
--                    + [_find_static_library('cufilt')])
-+                s_file['libraries'] = (
-+                    ['cufilt'] + s_file.get('libraries', []))
-
-             sources = module_extension_sources(f, use_cython, no_cuda)
-             extension = setuptools.Extension(name, sources, **s_file)
