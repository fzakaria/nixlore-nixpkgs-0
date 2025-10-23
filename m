From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Thu, 23 Oct 2025 12:12:27 +0000
Message-ID: <454872.patch.4d45e9d901b1@nixpkgs.nixlore.dev>
In-Reply-To: <454872@nixpkgs.nixlore.dev>
References: <454872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454872/commits/4d45e9d901b15422d43c7b1181e5a1ac7e1e0904
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffs:
https://github.com/vllm-project/vllm/compare/v0.11.0...v0.11.1
https://github.com/vllm-project/vllm/compare/v0.11.1...v0.11.2

Changelogs:
https://github.com/vllm-project/vllm/releases/tag/v0.11.1
https://github.com/vllm-project/vllm/releases/tag/v0.11.2
---
 ...up.py-nix-support-respect-cmakeFlags.patch | 40 ++++-------
 .../vllm/0003-propagate-pythonpath.patch      | 13 ++--
 .../vllm/0005-drop-intel-reqs.patch           |  4 +-
 .../python-modules/vllm/default.nix           | 70 ++++++++++++-------
 .../development/python-modules/vllm/update.py | 12 +++-
 5 files changed, 79 insertions(+), 60 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
index e7a4bcd45761..6012a5aa03b7 100644
--- a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
+++ b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
@@ -1,40 +1,26 @@
-From 10b7e8330bdba319a4162cceb8e5dd4280215b04 Mon Sep 17 00:00:00 2001
-From: SomeoneSerge <else@someonex.net>
-Date: Wed, 31 Jul 2024 12:06:15 +0000
-Subject: [PATCH 2/2] setup.py: nix-support (respect cmakeFlags)
-
----
- setup.py | 10 ++++++++++
- 1 file changed, 10 insertions(+)
-
 diff --git a/setup.py b/setup.py
-index 01e006f9..14762146 100644
+index 990fe4cde3ca7c605b40ff2a9078feed2dedde48..91ce3bba0b2dcddd540aa76ebf2cb4a83c200eb6 100644
 --- a/setup.py
 +++ b/setup.py
-@@ -15,6 +15,15 @@ from setuptools import Extension, find_packages, setup
- from setuptools.command.build_ext import build_ext
- from torch.utils.cpp_extension import CUDA_HOME
+@@ -20,6 +20,12 @@ from setuptools.command.build_ext import build_ext
+ from setuptools_scm import get_version
+ from torch.utils.cpp_extension import CUDA_HOME, ROCM_HOME
  
-+import os
-+import json
-+
 +if "NIX_ATTRS_JSON_FILE" in os.environ:
 +    with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
 +        NIX_ATTRS = json.load(f)
 +else:
-+    NIX_ATTRS = { "cmakeFlags": os.environ.get("cmakeFlags", "").split() }
++    NIX_ATTRS = {"cmakeFlags": os.environ.get("cmakeFlags", "").split()}
 +
  
  def load_module_from_path(module_name, path):
      spec = importlib.util.spec_from_file_location(module_name, path)
-@@ -159,6 +168,7 @@ class cmake_build_ext(build_ext):
-             '-DCMAKE_LIBRARY_OUTPUT_DIRECTORY={}'.format(outdir),
-             '-DCMAKE_ARCHIVE_OUTPUT_DIRECTORY={}'.format(self.build_temp),
-             '-DVLLM_TARGET_DEVICE={}'.format(VLLM_TARGET_DEVICE),
-+            *NIX_ATTRS["cmakeFlags"],
-         ]
+@@ -213,6 +219,8 @@ class cmake_build_ext(build_ext):
+         if other_cmake_args:
+             cmake_args += other_cmake_args.split()
  
-         verbose = envs.VERBOSE
--- 
-2.45.1
-
++        cmake_args += NIX_ATTRS["cmakeFlags"]
++
+         subprocess.check_call(
+             ["cmake", ext.cmake_lists_dir, *build_tool, *cmake_args],
+             cwd=self.build_temp,
diff --git a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
index 59267a8f0548..d929f44dd977 100644
--- a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
+++ b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
@@ -1,12 +1,13 @@
 diff --git a/vllm/model_executor/models/registry.py b/vllm/model_executor/models/registry.py
-index 81623def..2a6e2c92 100644
+index 617854c8548fccec3b26b990e52c1ffb442e5156..3920b719b4585553d3633be02e5d9cd46f4e72e3 100644
 --- a/vllm/model_executor/models/registry.py
 +++ b/vllm/model_executor/models/registry.py
-@@ -521,6 +521,7 @@ def _run_in_subprocess(fn: Callable[[], _T]) -> _T:
+@@ -1109,7 +1109,7 @@ def _run_in_subprocess(fn: Callable[[], _T]) -> _T:
+         # cannot use `sys.executable __file__` here because the script
          # contains relative imports
-         returned = subprocess.run(_SUBPROCESS_COMMAND,
-                                   input=input_bytes,
-+                                  env={'PYTHONPATH': ':'.join(sys.path)},
-                                   capture_output=True)
+         returned = subprocess.run(
+-            _SUBPROCESS_COMMAND, input=input_bytes, capture_output=True
++            _SUBPROCESS_COMMAND, input=input_bytes, capture_output=True, env={'PYTHONPATH': ':'.join(sys.path)}
+         )
  
          # check if the subprocess is successful
diff --git a/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch b/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
index 4314aff33fb9..708a94bcdddd 100644
--- a/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
+++ b/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
@@ -1,8 +1,8 @@
 diff --git a/requirements/cpu.txt b/requirements/cpu.txt
-index 2db6d87ee..37f816170 100644
+index d53ab3649308ad6cf7d00496d391fdaada583b5d..03d3eb105afb659e80742ad426116b2d25ddbc02 100644
 --- a/requirements/cpu.txt
 +++ b/requirements/cpu.txt
-@@ -21,9 +21,6 @@ torchvision; platform_machine != "ppc64le" and platform_machine != "s390x"
+@@ -20,9 +20,6 @@ torchvision; platform_machine != "ppc64le" and platform_machine != "s390x"
  torchvision==0.23.0; platform_machine == "ppc64le"
  datasets # for benchmark scripts
  
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 8e5361fc60db..6b354f7593fc 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -72,6 +72,7 @@
   py-libnuma,
   setproctitle,
   openai-harmony,
+  anthropic,
 
   # internal dependency - for overriding in overlays
   vllm-flash-attn ? null,
@@ -100,8 +101,8 @@ let
   cutlass = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
-    tag = "v4.0.0";
-    hash = "sha256-HJY+Go1viPkSVZPEs/NyMtYJzas4mMLiIZF3kNX+WgA=";
+    tag = "v4.2.1";
+    hash = "sha256-iP560D5Vwuj6wX1otJhwbvqe/X4mYVeKTpK533Wr5gY=";
   };
 
   # FlashMLA's Blackwell (SM100) kernels were developed against CUTLASS v3.9.0
@@ -128,8 +129,8 @@ let
     src = fetchFromGitHub {
       owner = "vllm-project";
       repo = "FlashMLA";
-      rev = "5f65b85703c7ed75fda01e06495077caad207c3f";
-      hash = "sha256-DO9EFNSoAgyfRRc095v1UjT+Zdzk4cFY0+n28FVEwI0=";
+      rev = "46d64a8ebef03fa50b4ae74937276a5c940e3f95";
+      hash = "sha256-jtMzWB5hKz8mJGsdK6q4YpQbGp9IrQxbwmB3a64DIl0=";
     };
 
     dontConfigure = true;
@@ -145,6 +146,33 @@ let
     '';
   };
 
+  qutlass = stdenv.mkDerivation {
+    pname = "qutlass";
+    # https://github.com/IST-DASLab/qutlass/blob/${src.rev}/setup.py
+    version = "0.1.0";
+
+    # grep for GIT_TAG in the following file
+    # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/qutlass.cmake
+    src = fetchFromGitHub {
+      owner = "iST-DASLab";
+      repo = "qutlass";
+      rev = "830d2c4537c7396e14a02a46fbddd18b5d107c65";
+      hash = "sha256-aG4qd0vlwP+8gudfvHwhtXCFmBOJKQQTvcwahpEqC84=";
+    };
+
+    dontConfigure = true;
+
+    # qutlass normally relies on `git submodule update` to fetch cutlass
+    buildPhase = ''
+      rm -rf third_party/cutlass
+      ln -sf ${cutlass} third_party/cutlass
+    '';
+
+    installPhase = ''
+      cp -rva . $out
+    '';
+  };
+
   vllm-flash-attn' = lib.defaultTo (stdenv.mkDerivation {
     pname = "vllm-flash-attn";
     # https://github.com/vllm-project/flash-attention/blob/${src.rev}/vllm_flash_attn/__init__.py
@@ -155,8 +183,8 @@ let
     src = fetchFromGitHub {
       owner = "vllm-project";
       repo = "flash-attention";
-      rev = "ee4d25bd84e0cbc7e0b9b9685085fd5db2dcb62a";
-      hash = "sha256-2r0Habd/kBpvM4/aQFIYyj+uQAa3M9gjk3DcBZHFNfA=";
+      rev = "58e0626a692f09241182582659e3bf8f16472659";
+      hash = "sha256-ewdZd7LuBKBV0y3AaGRWISJzjg6cu59D2OtgqoDjrbM=";
     };
 
     patches = [
@@ -192,7 +220,7 @@ let
 
   cpuSupport = !cudaSupport && !rocmSupport;
 
-  # https://github.com/pytorch/pytorch/blob/v2.8.0/torch/utils/cpp_extension.py#L2411-L2414
+  # https://github.com/pytorch/pytorch/blob/v2.9.1/torch/utils/cpp_extension.py#L2407-L2410
   supportedTorchCudaCapabilities =
     let
       real = [
@@ -284,7 +312,7 @@ in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.11.0";
+  version = "0.11.2";
   pyproject = true;
 
   stdenv = torch.stdenv;
@@ -293,24 +321,13 @@ buildPythonPackage rec {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${version}";
-    hash = "sha256-47TPvvPQvVbh6Gm2yvi+xhWZ8tSma91rp9hp/SBrEY8=";
+    hash = "sha256-DoSlkFmR3KKEtfSfdRB++0CZeeXgxmM3zZjONlxbe8U=";
   };
 
   patches = [
     ./0002-setup.py-nix-support-respect-cmakeFlags.patch
     ./0003-propagate-pythonpath.patch
     ./0005-drop-intel-reqs.patch
-    # TODO: Remove the below patches when included in vLLM release
-    (fetchpatch {
-      url = "https://github.com/vllm-project/vllm/commit/9705fba7b727a3b9c275b012258608531e2223d1.patch";
-      hash = "sha256-DxRGLiwkegMlMjqFmFc0igpaVv06/Y2WjL+ISoIOET4=";
-    })
-    # patch above is previous commit needed to apply patch below
-    # oneDNN / CPU fix from https://github.com/vllm-project/vllm/pull/26401
-    (fetchpatch {
-      url = "https://github.com/vllm-project/vllm/commit/d7be1f2a480bdc62a6a1ec0126a401e3d42985fe.patch";
-      hash = "sha256-Zi1k5wiOPjsbWHFKpcLq9Ns43wIP37Mbvesi5K80zaQ=";
-    })
   ];
 
   postPatch = ''
@@ -318,13 +335,16 @@ buildPythonPackage rec {
     rm vllm/third_party/pynvml.py
     substituteInPlace tests/utils.py \
       --replace-fail "from vllm.third_party.pynvml import" "from pynvml import"
-    substituteInPlace vllm/utils/__init__.py \
+    substituteInPlace vllm/utils/import_utils.py \
       --replace-fail "import vllm.third_party.pynvml" "import pynvml"
 
     # pythonRelaxDeps does not cover build-system
     substituteInPlace pyproject.toml \
-      --replace-fail "torch ==" "torch >=" \
-      --replace-fail "setuptools>=77.0.3,<80.0.0" "setuptools"
+      --replace-fail "torch ==" "torch >="
+
+    p='setuptools>=[0-9.,<>]*' f='pyproject.toml'
+    grep --quiet "$p" "$f" || { echo "Error: pattern '$p' not found in $f" >&2; false; }
+    sed --in-place "0,/$p/s//setuptools/" "$f"
 
     # Ignore the python version check because it hard-codes minor versions and
     # lags behind `ray`'s python interpreter support
@@ -440,6 +460,7 @@ buildPythonPackage rec {
     openai-harmony
     # vLLM needs Torch's compiler to be present in order to use torch.compile
     torch.stdenv.cc
+    anthropic
   ]
   ++ uvicorn.optional-dependencies.standard
   ++ aioprometheus.optional-dependencies.starlette
@@ -459,6 +480,7 @@ buildPythonPackage rec {
   ++ lib.optionals cudaSupport [
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${lib.getDev cutlass}")
     (lib.cmakeFeature "FLASH_MLA_SRC_DIR" "${lib.getDev flashmla}")
+    (lib.cmakeFeature "QUTLASS_SRC_DIR" "${lib.getDev qutlass}")
     (lib.cmakeFeature "VLLM_FLASH_ATTN_SRC_DIR" "${lib.getDev vllm-flash-attn'}")
     (lib.cmakeFeature "TORCH_CUDA_ARCH_LIST" "${gpuTargetString}")
     (lib.cmakeFeature "CUTLASS_NVCC_ARCHS_ENABLED" "${cudaPackages.flags.cmakeCudaArchitecturesString}")
@@ -488,7 +510,7 @@ buildPythonPackage rec {
     };
 
   preConfigure = ''
-    # See: https://github.com/vllm-project/vllm/blob/v0.7.1/setup.py#L75-L109
+    # See: https://github.com/vllm-project/vllm/blob/v0.11.2/setup.py#L105
     # There's also NVCC_THREADS but Nix/Nixpkgs doesn't really have this concept.
     export MAX_JOBS="$NIX_BUILD_CORES"
   '';
diff --git a/pkgs/development/python-modules/vllm/update.py b/pkgs/development/python-modules/vllm/update.py
index 4a428a1cc850..dba65258b7cd 100755
--- a/pkgs/development/python-modules/vllm/update.py
+++ b/pkgs/development/python-modules/vllm/update.py
@@ -2,7 +2,7 @@
 #! nix-shell -i python3 -p python3 python3Packages.sh sd nix-prefetch-github common-updater-scripts
 
 """
-Updates the main vLLM package and three external dependencies.
+Updates the main vLLM package and four external dependencies.
 """
 
 import argparse
@@ -44,6 +44,16 @@ DEPENDENCIES = {
             'update_pattern': r'(flashmla = stdenv\.mkDerivation.*?version = ")[^"]+(";)',
         },
     },
+    'iST-DASLab/qutlass': {
+        'upstream_file': 'cmake/external_projects/qutlass.cmake',
+        'upstream_pattern': r'GIT_TAG ([a-f0-9]+)',
+        'update_pattern': r'(qutlass = stdenv\.mkDerivation.*?rev = ")[^"]+(";.*?hash = ")[^"]+(";)',
+        'version_config': {
+            'source_file': 'setup.py',
+            'version_pattern': r"version='([0-9]+\.[0-9]+\.[0-9]+)'",
+            'update_pattern': r'(qutlass = stdenv\.mkDerivation.*?version = ")[^"]+(";)',
+        },
+    },
     'vllm-project/flash-attention': {
         'upstream_file': 'cmake/external_projects/vllm_flash_attn.cmake',
         'upstream_pattern': r'GIT_TAG ([a-f0-9]+)',
