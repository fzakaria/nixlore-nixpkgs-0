From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.cudnn-frontend: 1.31.0 -> 1.32.0
Date: Fri, 23 Oct 2026 17:07:24 +0000
Message-ID: <577950.patch.b5dcf4aa2eb3@nixpkgs.nixlore.dev>
In-Reply-To: <577950@nixpkgs.nixlore.dev>
References: <577950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577950/commits/b5dcf4aa2eb3557081cbe8aff75c27ad14a7e20a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.32.0

1.32.0 contains the fix for a crash at process exit
(https://github.com/NVIDIA/cudnn-frontend/commit/473a2c8f767a4681915c7dc16b874f1877534413,
from NVIDIA/cudnn-frontend#1565). 1.31.0 releases plans recorded into
CUDA graphs through get_cuda_symbol(), whose library handle map is a
function-local static. A static cache destroyed after that map at exit,
such as TransformerEngine's fused-attention graph cache, then reads freed
memory, and its processes can crash with SIGSEGV
(NVIDIA/cudnn-frontend#1486).

python3Packages.nvidia-cudnn-frontend builds from the same source. Its
Python bindings now use nanobind instead of pybind11 and require
nanobind>=3.0.1,<4, so it builds with nanobind_3, and the ninja pin it
relaxes now carries a platform marker. The bindings include standard
headers before Python.h, so pyconfig.h redefines the _POSIX_C_SOURCE and
_XOPEN_SOURCE that glibc 2.44 defines with other values, which upstream's
-Werror makes an error; the Python build drops -Werror.

It also takes cudnn-frontend's update script, run on
cudaPackages.cudnn-frontend: the nix-update script it inherited from
buildPythonPackage can't update a version and source it inherits.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../packages/cudnn-frontend/package.nix       |  4 ++--
 .../nvidia-cudnn-frontend/default.nix         | 19 +++++++++++++++----
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index affa958ed6d5..9d74d29b56f9 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.31.0";
+  version = "1.32.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/KMprsFaxKdNRJ9APbb+NH7bL1izSayO6l9BVRxOCRE=";
+    hash = "sha256-xrLk0gD5cvbX6qxdIFcFmHsHl6JpGTBG+U1Eu+3pJ1Q=";
   };
 
   # nlohmann_json should be the only vendored dependency.
diff --git a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
index 2ac8e4993d84..c92243ef69e4 100644
--- a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
+++ b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
@@ -5,8 +5,8 @@
 
   # build-system
   cmake,
+  nanobind_3,
   ninja,
-  pybind11,
   setuptools,
 
   # nativeBuildInputs
@@ -42,11 +42,17 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     cudaPackages.cudnn-frontend.postPatch
     + ''
       substituteInPlace pyproject.toml \
-        --replace-fail '"ninja==1.11.1.1"' '"ninja"' \
-        --replace-fail '"pybind11[global]>=2.13,<3"' '"pybind11"'
+        --replace-fail '"ninja==1.11.1.1;' '"ninja;'
 
       sed -i '/cmake_args =/a\\f"-DCUDNN_FRONTEND_USE_SYSTEM_DLPACK=ON",' setup.py
     ''
+    # The bindings include standard headers before Python.h, so pyconfig.h redefines the
+    # _POSIX_C_SOURCE and _XOPEN_SOURCE that glibc already defined, with different values.
+    # That warning is an error under upstream's -Werror.
+    + ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail '-Wpedantic -Werror ' '-Wpedantic '
+    ''
     + ''
       substituteInPlace python/cudnn/__init__.py \
         --replace-fail \
@@ -56,8 +62,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
 
   build-system = [
     cmake
+    nanobind_3
     ninja
-    pybind11
     setuptools
   ];
 
@@ -101,4 +107,9 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     requiredSystemFeatures = [ "cuda" ];
     doCheck = true;
   };
+
+  # The version and source are cudaPackages.cudnn-frontend's, so updating it updates this package too.
+  passthru.updateScript = cudaPackages.cudnn-frontend.updateScript // {
+    attrPath = "cudaPackages.cudnn-frontend";
+  };
 })
