From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.32.0 -> 1.32.1
Date: Fri, 30 Oct 2026 10:12:15 +0000
Message-ID: <580907.patch.da8c5737addf@nixpkgs.nixlore.dev>
In-Reply-To: <580907@nixpkgs.nixlore.dev>
References: <580907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580907/commits/da8c5737addf36f0d484c21c289c10a50679d29c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cudnn-frontend/compare/v1.32.0...v1.32.1

Changelog: https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.32.1
---
 .../packages/cudnn-frontend/package.nix       |  4 ++--
 .../nvidia-cudnn-frontend/default.nix         | 20 ++++++++++++++++---
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index 9d74d29b56f9..6c10d509015c 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.32.0";
+  version = "1.32.1";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xrLk0gD5cvbX6qxdIFcFmHsHl6JpGTBG+U1Eu+3pJ1Q=";
+    hash = "sha256-GbaH5ARCZq7AAt7EPhClCLBNtXV7zgnEWdWTIMupUnc=";
   };
 
   # nlohmann_json should be the only vendored dependency.
diff --git a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
index c92243ef69e4..b9586be7bb12 100644
--- a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
+++ b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
@@ -42,8 +42,12 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     cudaPackages.cudnn-frontend.postPatch
     + ''
       substituteInPlace pyproject.toml \
-        --replace-fail '"ninja==1.11.1.1;' '"ninja;'
-
+        --replace-fail \
+          '"ninja==1.11.1.1;' \
+          '"ninja;'
+    ''
+    # Use dlpack from nixpkgs instead of fetching it at configure time
+    + ''
       sed -i '/cmake_args =/a\\f"-DCUDNN_FRONTEND_USE_SYSTEM_DLPACK=ON",' setup.py
     ''
     # The bindings include standard headers before Python.h, so pyconfig.h redefines the
@@ -51,13 +55,23 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     # That warning is an error under upstream's -Werror.
     + ''
       substituteInPlace CMakeLists.txt \
-        --replace-fail '-Wpedantic -Werror ' '-Wpedantic '
+        --replace-fail \
+          '-Wpedantic -Werror ' \
+          '-Wpedantic '
     ''
+    # Upstream looks for libcudnn in the nvidia-cudnn pip wheel; point it to nixpkgs' cudnn
     + ''
       substituteInPlace python/cudnn/__init__.py \
         --replace-fail \
           'os.path.join(sysconfig.get_path("purelib"), "nvidia/cudnn/lib/libcudnn.so.*[0-9]")' \
           '"${lib.getLib cudaPackages.cudnn}/lib/libcudnn.so"'
+    ''
+    # Upstream's v1.32.1 tag was cut from develop and still reports 1.33.0
+    + ''
+      substituteInPlace python/cudnn/__init__.py \
+        --replace-fail \
+          '__version__ = "1.33.0"' \
+          '__version__ = "${finalAttrs.version}"'
     '';
 
   build-system = [
