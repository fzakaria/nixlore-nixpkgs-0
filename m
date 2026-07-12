From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mokuro: fix build by patching out pkg_resources
Date: Sun, 12 Jul 2026 22:08:44 +0000
Message-ID: <541223.patch.9ca1c1e56ead@nixpkgs.nixlore.dev>
In-Reply-To: <541223@nixpkgs.nixlore.dev>
References: <541223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541223/commits/9ca1c1e56eada66912d2fde8d00f96c8d63e23f7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/mokuro/dont-use-pkg-resources.patch    | 35 +++++++++++++++++++
 pkgs/by-name/mo/mokuro/package.nix            |  3 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/mo/mokuro/dont-use-pkg-resources.patch

diff --git a/pkgs/by-name/mo/mokuro/dont-use-pkg-resources.patch b/pkgs/by-name/mo/mokuro/dont-use-pkg-resources.patch
new file mode 100644
index 000000000000..3781ea407ae1
--- /dev/null
+++ b/pkgs/by-name/mo/mokuro/dont-use-pkg-resources.patch
@@ -0,0 +1,35 @@
+diff --git a/comic_text_detector/utils/yolov5_utils.py b/comic_text_detector/utils/yolov5_utils.py
+index 2173263..e12d614 100644
+--- a/comic_text_detector/utils/yolov5_utils.py
++++ b/comic_text_detector/utils/yolov5_utils.py
+@@ -1,7 +1,7 @@
+ import math
+ import torch
+ import torch.nn as nn
+-import pkg_resources as pkg
++from packaging.version import Version
+ import torch.nn.functional as F
+ import cv2
+ import numpy as np
+@@ -73,7 +73,7 @@ def intersect_dicts(da, db, exclude=()):
+ 
+ def check_version(current='0.0.0', minimum='0.0.0', name='version ', pinned=False, hard=False):
+     # Check version vs. required version
+-    current, minimum = (pkg.parse_version(x) for x in (current, minimum))
++    current, minimum = (Version(x) for x in (current, minimum))
+     result = (current == minimum) if pinned else (current >= minimum)  # bool
+     if hard:  # assert min requirements met
+         assert result, f'{name}{minimum} required by YOLOv5, but {name}{current} is currently installed'
+diff --git a/pyproject.toml b/pyproject.toml
+index 7d96687..5abe0d6 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -23,7 +23,7 @@ dependencies = [
+     "pyclipper",
+     "requests",
+     "scipy",
+-    "setuptools<81",
++    "packaging",
+     "shapely",
+     "torch>=1.7.0",
+     "torchsummary",
diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
index 82a2039dbee0..cbf2fe640f84 100644
--- a/pkgs/by-name/mo/mokuro/package.nix
+++ b/pkgs/by-name/mo/mokuro/package.nix
@@ -17,6 +17,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [ ./dont-use-pkg-resources.patch ];
+
   build-system = with python3Packages; [ setuptools-scm ];
 
   dependencies = with python3Packages; [
@@ -26,6 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     natsort
     numpy
     opencv-python
+    packaging
     pillow
     pyclipper
     requests
