From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] TODO: squash into previous commit after corrections
Date: Mon, 02 Mar 2026 23:39:55 +0000
Message-ID: <496013.patch.cdee7f049008@nixpkgs.nixlore.dev>
In-Reply-To: <496013@nixpkgs.nixlore.dev>
References: <496013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496013/commits/cdee7f0490081807d87879e0cfe54d89fbf58a80
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sparking joy with all the `?`s but I ain't smart enough in
Nix ways to ensure everything is satisfied with dependencies cleanly
---
 pkgs/by-name/de/deep-live-cam/package.nix     | 42 +++++++++----------
 .../python-modules/basicsr/default.nix        | 35 ++++++++--------
 .../python-modules/comtypes/default.nix       |  7 ++--
 .../python-modules/facexlib/default.nix       | 27 ++++++------
 .../python-modules/gfpgan/default.nix         | 31 +++++++-------
 .../python-modules/opennsfw2/default.nix      | 27 ++++++------
 .../python-modules/pygrabber/default.nix      | 11 ++---
 7 files changed, 93 insertions(+), 87 deletions(-)

diff --git a/pkgs/by-name/de/deep-live-cam/package.nix b/pkgs/by-name/de/deep-live-cam/package.nix
index e57e725431f9..b43425f8a0a6 100644
--- a/pkgs/by-name/de/deep-live-cam/package.nix
+++ b/pkgs/by-name/de/deep-live-cam/package.nix
@@ -1,35 +1,35 @@
 {
   basicsr ? python312Packages.basicsr,
   config,
-  customtkinter,
-  cv2-enumerate-cameras,
+  customtkinter ? python312Packages.customtkinter,
+  cv2-enumerate-cameras ? python312Packages.cv2-enumerate-cameras,
   fetchFromGitHub,
   fetchurl,
-  gfpgan,
-  insightface,
+  gfpgan ? python312Packages.gfpgan,
+  insightface ? python312Packages.insightface,
   lib,
-  numpy,
+  numpy ? python312Packages.numpy,
   onnx,
   onnxruntime,
-  opencv-python,
-  opencv-python-withCuda,
-  opennsfw2,
-  pillow,
+  opencv-python ? python312Packages.opencv-python,
+  opencv-python-withCuda ? python312Packages.opencv-python-withCuda,
+  opennsfw2 ? python312Packages.opennsfw2,
+  pillow ? python312Packages.pillow,
   protobuf,
-  psutil,
-  pygrabber,
+  psutil ? python312Packages.psutil,
+  pygrabber ? python312Packages.pygrabber,
   python312Packages,
-  setuptools,
-  tensorflow,
-  tensorflowWithCuda,
+  setuptools ? python312Packages.setuptools,
+  tensorflow ? python312Packages.tensorflow,
+  tensorflowWithCuda ? python312Packages.tensorflowWithCuda,
   tk,
-  tkinter,
-  torch,
-  torchWithCuda,
-  torchvision,
-  torchvisionWithCuda,
-  typing-extensions,
-  wheel,
+  tkinter ? python312Packages.tkinter,
+  torch ? python312Packages.torch,
+  torchWithCuda ? python312Packages.torchWithCuda,
+  torchvision ? python312Packages.torchvision,
+  torchvisionWithCuda ? python312Packages.torchvisionWithCuda,
+  typing-extensions ? python312Packages.typing-extensions,
+  wheel ? python312Packages.wheel,
 }:
 let
   /**
diff --git a/pkgs/development/python-modules/basicsr/default.nix b/pkgs/development/python-modules/basicsr/default.nix
index e838f8553080..48a78fe820ff 100644
--- a/pkgs/development/python-modules/basicsr/default.nix
+++ b/pkgs/development/python-modules/basicsr/default.nix
@@ -4,29 +4,30 @@
   - `pkgs.python313Packages` -> "error: future-1.0.0 not supported for interpreter python3.13"
 */
 {
-  addict,
+  addict ? python312Packages.addict,
   buildPythonPackage,
   config,
-  cython,
+  cython ? python312Packages.cython,
   fetchFromGitHub,
-  future,
+  future ? python312Packages.future,
   lib,
   lmdb,
-  numpy,
-  opencv-python,
-  opencv-python-withCuda,
-  pillow,
-  pyyaml,
-  requests,
-  scikit-image,
-  scipy,
-  setuptools,
+  numpy ? python312Packages.numpy,
+  opencv-python ? python312Packages.opencv-python,
+  opencv-python-withCuda ? python312Packages.opencv-python-withCuda,
+  pillow ? python312Packages.pillow,
+  python312Packages,
+  pyyaml ? python312Packages.pyyaml,
+  requests ? python312Packages.requests,
+  scikit-image ? python312Packages.scikit-image,
+  scipy ? python312Packages.scipy,
+  setuptools ? python312Packages.setuptools,
   tensorboard,
-  torch,
-  torchWithCuda,
-  torchvision,
-  torchvisionWithCuda,
-  tqdm,
+  torch ? python312Packages.torch,
+  torchWithCuda ? python312Packages.torchWithCuda,
+  torchvision ? python312Packages.torchvision,
+  torchvisionWithCuda ? python312Packages.torchvisionWithCuda,
+  tqdm ? python312Packages.tqdm,
   yapf,
 }:
 
diff --git a/pkgs/development/python-modules/comtypes/default.nix b/pkgs/development/python-modules/comtypes/default.nix
index d59a72b265ca..f438b4155949 100644
--- a/pkgs/development/python-modules/comtypes/default.nix
+++ b/pkgs/development/python-modules/comtypes/default.nix
@@ -3,9 +3,10 @@
   fetchFromGitHub,
   lib,
   mypy,
-  numpy,
-  setuptools,
-  wheel,
+  numpy ? python312Packages.numpy,
+  python312Packages,
+  setuptools ? python312Packages.setuptools,
+  wheel ? python312Packages.wheel,
 }:
 
 buildPythonPackage (finalAttrs: {
diff --git a/pkgs/development/python-modules/facexlib/default.nix b/pkgs/development/python-modules/facexlib/default.nix
index cb455e39072c..566f17c46778 100644
--- a/pkgs/development/python-modules/facexlib/default.nix
+++ b/pkgs/development/python-modules/facexlib/default.nix
@@ -1,21 +1,22 @@
 {
   buildPythonPackage,
   config,
-  cython,
+  cython ? python312Packages.cython,
   fetchFromGitHub,
-  filterpy,
+  filterpy ? python312Packages.filterpy,
   lib,
-  numba,
-  numpy,
-  opencv-python,
-  opencv-python-withCuda,
-  pillow,
-  scipy,
-  setuptools,
-  torch,
-  torchWithCuda,
-  torchvision,
-  torchvisionWithCuda,
+  numba ? python312Packages.numba,
+  numpy ? python312Packages.numpy,
+  opencv-python ? python312Packages.opencv-python,
+  opencv-python-withCuda ? python312Packages.opencv-python-withCuda,
+  pillow ? python312Packages.pillow,
+  python312Packages,
+  scipy ? python312Packages.filterpy,
+  setuptools ? python312Packages.setuptools,
+  torch ? python312Packages.torch,
+  torchWithCuda ? python312Packages.torchWithCuda,
+  torchvision ? python312Packages.torchvision,
+  torchvisionWithCuda ? python312Packages.torchvisionWithCuda,
   tqdm,
 }:
 
diff --git a/pkgs/development/python-modules/gfpgan/default.nix b/pkgs/development/python-modules/gfpgan/default.nix
index 4598349dbf48..bd1e7d9c90cd 100644
--- a/pkgs/development/python-modules/gfpgan/default.nix
+++ b/pkgs/development/python-modules/gfpgan/default.nix
@@ -1,24 +1,25 @@
 {
-  basicsr,
+  basicsr ? python312Packages.basicsr,
   buildPythonPackage,
   config,
-  cython,
-  facexlib,
+  cython ? python312Packages.cython,
+  facexlib ? python312Packages.facexlib,
   fetchFromGitHub,
   lib,
   lmdb,
-  numpy,
-  opencv-python,
-  opencv-python-withCuda,
-  pyyaml,
-  scipy,
-  setuptools,
-  tensorboard,
-  torch,
-  torchWithCuda,
-  torchvision,
-  torchvisionWithCuda,
-  tqdm,
+  numpy ? python312Packages.numpy,
+  opencv-python ? python312Packages.opencv-python,
+  opencv-python-withCuda ? python312Packages.opencv-python-withCuda,
+  python312Packages,
+  pyyaml ? python312Packages.pyyaml,
+  scipy ? python312Packages.scipy,
+  setuptools ? python312Packages.setuptools,
+  tensorboard ? python312Packages.tensorboard,
+  torch ? python312Packages.torch,
+  torchWithCuda ? python312Packages.torchWithCuda,
+  torchvision ? python312Packages.torchvision,
+  torchvisionWithCuda ? python312Packages.torchvisionWithCuda,
+  tqdm ? python312Packages.tqdm,
   yapf,
 }:
 
diff --git a/pkgs/development/python-modules/opennsfw2/default.nix b/pkgs/development/python-modules/opennsfw2/default.nix
index 1aaf7c611389..a18a6eadcdd4 100644
--- a/pkgs/development/python-modules/opennsfw2/default.nix
+++ b/pkgs/development/python-modules/opennsfw2/default.nix
@@ -4,20 +4,21 @@
   fetchPypi,
   ffmpeg,
   gdown,
-  keras,
-  kerasWithCuda,
+  keras ? python312Packages.keras,
+  kerasWithCuda ? python312Packages.kerasWithCuda,
   lib,
-  matplotlib,
-  numpy,
-  opencv-python,
-  opencv-python-withCuda,
-  pillow,
-  scikit-image,
-  setuptools,
-  tensorflow,
-  tensorflowWithCuda,
-  tqdm,
-  wheel,
+  matplotlib ? python312Packages.matplotlib,
+  numpy ? python312Packages.numpy,
+  opencv-python ? python312Packages.opencv-python,
+  opencv-python-withCuda ? python312Packages.opencv-python-withCuda,
+  pillow ? python312Packages.pillow,
+  python312Packages,
+  scikit-image ? python312Packages.scikit-image,
+  setuptools ? python312Packages.setuptools,
+  tensorflow ? python312Packages.tensorflow,
+  tensorflowWithCuda ? python312Packages.tensorflowWithCuda,
+  tqdm ? python312Packages.tqdm,
+  wheel ? python312Packages.wheel,
 }:
 
 buildPythonPackage (finalAttrs: {
diff --git a/pkgs/development/python-modules/pygrabber/default.nix b/pkgs/development/python-modules/pygrabber/default.nix
index 2a907fd8f46f..2e7f9f9e7404 100644
--- a/pkgs/development/python-modules/pygrabber/default.nix
+++ b/pkgs/development/python-modules/pygrabber/default.nix
@@ -4,11 +4,12 @@
   config,
   fetchPypi,
   lib,
-  numpy,
-  opencv-python,
-  opencv-python-withCuda,
-  setuptools,
-  wheel,
+  numpy ? python312Packages.numpy,
+  opencv-python ? python312Packages.opencv-python,
+  opencv-python-withCuda ? python312Packages.opencv-python-withCuda,
+  python312Packages,
+  setuptools ? python312Packages.setuptools,
+  wheel ? python312Packages.wheel,
 }:
 
 buildPythonPackage (finalAttrs: {
