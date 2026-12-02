From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nccl4py: 0.6.0 -> 0.7.0
Date: Wed, 02 Dec 2026 22:06:45 +0000
Message-ID: <596824.patch.1b94eb2c6908@nixpkgs.nixlore.dev>
In-Reply-To: <596824@nixpkgs.nixlore.dev>
References: <596824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596824/commits/1b94eb2c690872f5a0269cc64c9cd7be20adcd47
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nccl/compare/nccl4py-v0.6.0...nccl4py-v0.7.0

Changelog: https://github.com/NVIDIA/nccl/releases/tag/nccl4py-v0.7.0
---
 .../python-modules/nccl4py/default.nix        | 47 ++++++++++++-------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
index 0a26ee9871f4..7dd14ee1ae5e 100644
--- a/pkgs/development/python-modules/nccl4py/default.nix
+++ b/pkgs/development/python-modules/nccl4py/default.nix
@@ -24,34 +24,45 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   pname = "nccl4py";
   # `nccl4py` is versioned independently of `nccl` and should be the same as the `nccl4py-v*` tag
   # the sources are fetched from.
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nccl";
     tag = "nccl4py-v${finalAttrs.version}";
-    hash = "sha256-CzKSEhz/etQsEQ0m1IDJQC4Sp7vQjbk+Z/tJpcRqNZI=";
+    hash = "sha256-JXdsmGdtLZ3kZGJcQVMwaYZP5AWAHcA2Mqe4HndW+Cs=";
   };
   sourceRoot = "${finalAttrs.src.name}/bindings/nccl4py";
 
-  postPatch = ''
+  postPatch =
     # Upstream infers the version from the git metadata of the `nccl` repository, which is not
     # available when building from the source tarball.
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        'dynamic = ["version"]' \
-        'version = "${finalAttrs.version}"' \
-      --replace-fail '"setuptools-scm>=10.2,<11",' ""
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail \
+          'dynamic = ["version"]' \
+          'version = "${finalAttrs.version}"' \
+        --replace-fail '"setuptools-scm>=10.2,<11",' ""
+    ''
+    # `cuda.pathfinder` cannot locate `libnccl` in the nix store
+    + ''
+      substituteInPlace nccl/bindings/_internal/nccl_linux.pyx \
+        --replace-fail \
+          'from cuda.pathfinder import load_nvidia_dynamic_lib' \
+          'from posix.dlfcn cimport dlopen, RTLD_GLOBAL, RTLD_NOW' \
+        --replace-fail \
+          'cdef uintptr_t handle = load_nvidia_dynamic_lib("nccl")._handle_uint' \
+          'cdef uintptr_t handle = <uintptr_t>dlopen("${lib.getLib cudaPackages.nccl}/lib/libnccl.so.2", RTLD_NOW | RTLD_GLOBAL)'
 
-    substituteInPlace nccl/bindings/_internal/nccl_linux.pyx \
-      --replace-fail \
-        'from cuda.pathfinder import load_nvidia_dynamic_lib' \
-        'from posix.dlfcn cimport dlopen, RTLD_GLOBAL, RTLD_NOW' \
-      --replace-fail \
-        'cdef uintptr_t handle = load_nvidia_dynamic_lib("nccl")._handle_uint' \
-        'cdef uintptr_t handle = <uintptr_t>dlopen("${lib.getLib cudaPackages.nccl}/lib/libnccl.so.2", RTLD_NOW | RTLD_GLOBAL)'
-  '';
+      substituteInPlace nccl/core/utils.py \
+        --replace-fail \
+          'from cuda.pathfinder import load_nvidia_dynamic_lib' \
+          "" \
+        --replace-fail \
+          'load_nvidia_dynamic_lib("nccl").abs_path' \
+          '"${lib.getLib cudaPackages.nccl}/lib/libnccl.so.2"'
+    '';
 
   build-system = [
     cython
@@ -97,7 +108,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
         }
         ''
           LD_LIBRARY_PATH="${lib.getLib cudaPackages.cuda_cudart}/lib/stubs" \
-              python -c 'from nccl.bindings import nccl; print(nccl.get_version())'
+              python -c 'from nccl.core import get_version; v = get_version(); print(v); assert v.libnccl is not None'
           touch $out
         '';
   };
@@ -111,7 +122,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     changelog = "https://github.com/NVIDIA/nccl/releases/tag/${finalAttrs.src.tag}";
     # `cudaPackages.nccl` is BSD3 but the bindings are licensed under
     # Apache License 2.0
-    license = lib.licenses.bsd3;
+    license = lib.licenses.asl20;
     teams = [ lib.teams.cuda ];
     maintainers = with lib.maintainers; [
       GaetanLepage
