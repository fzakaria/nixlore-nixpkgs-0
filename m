From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.filterpy: 1.4.5-unstable-2022-08-23 -> 2.0.0
Date: Mon, 26 Oct 2026 23:08:22 +0000
Message-ID: <579429.patch.9763a8dd201c@nixpkgs.nixlore.dev>
In-Reply-To: <579429@nixpkgs.nixlore.dev>
References: <579429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579429/commits/9763a8dd201cf081aab1a88b454a67da19c86c87
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rlabbe/filterpy/releases/tag/v2.0.0
---
 .../python-modules/filterpy/default.nix       | 26 ++-----
 .../filterpy/numpy-2.4-compat.patch           | 69 -------------------
 .../filterpy/scipy-1.12-deprecation.patch     | 14 ----
 3 files changed, 6 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/development/python-modules/filterpy/numpy-2.4-compat.patch
 delete mode 100644 pkgs/development/python-modules/filterpy/scipy-1.12-deprecation.patch

diff --git a/pkgs/development/python-modules/filterpy/default.nix b/pkgs/development/python-modules/filterpy/default.nix
index a4b13102256e..87402e34c497 100644
--- a/pkgs/development/python-modules/filterpy/default.nix
+++ b/pkgs/development/python-modules/filterpy/default.nix
@@ -7,31 +7,21 @@
   scipy,
   matplotlib,
   pytestCheckHook,
-  isPy3k,
   stdenv, # for meta.broken
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "filterpy";
-  version = "1.4.5-unstable-2022-08-23";
+  version = "2.0.0";
   pyproject = true;
 
-  disabled = !isPy3k;
-
   src = fetchFromGitHub {
     owner = "rlabbe";
     repo = "filterpy";
-    rev = "3b51149ebcff0401ff1e10bf08ffca7b6bbc4a33";
-    hash = "sha256-KuuVu0tqrmQuNKYmDmdy+TU6BnnhDxh4G8n9BGzjGag=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IGK0luLLfISxCaOQAy04nLWAf+ZlVllaPoMuepL/Gk8=";
   };
 
-  patches = [
-    ./numpy-2.4-compat.patch
-
-    # https://github.com/rlabbe/filterpy/pull/331
-    ./scipy-1.12-deprecation.patch
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -42,12 +32,8 @@ buildPythonPackage {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    # ValueError: Unable to avoid copy while creating an array as requested."
-    "test_multivariate_gaussian"
-  ];
-
   meta = {
+    changelog = "https://github.com/rlabbe/filterpy/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/rlabbe/filterpy";
     description = "Kalman filtering and optimal estimation library";
     license = lib.licenses.mit;
@@ -55,4 +41,4 @@ buildPythonPackage {
     # last successful hydra build on darwin was in 2025
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
diff --git a/pkgs/development/python-modules/filterpy/numpy-2.4-compat.patch b/pkgs/development/python-modules/filterpy/numpy-2.4-compat.patch
deleted file mode 100644
index ab0969e54735..000000000000
--- a/pkgs/development/python-modules/filterpy/numpy-2.4-compat.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-diff --git a/filterpy/kalman/EKF.py b/filterpy/kalman/EKF.py
-index 5e83aec..06e9c42 100644
---- a/filterpy/kalman/EKF.py
-+++ b/filterpy/kalman/EKF.py
-@@ -406,7 +406,8 @@ class ExtendedKalmanFilter(object):
-         mahalanobis : float
-         """
-         if self._mahalanobis is None:
--            self._mahalanobis = sqrt(float(dot(dot(self.y.T, self.SI), self.y)))
-+            d2 = self.y.T @ self.SI @ self.y
-+            self._mahalanobis = sqrt(np.asarray(d2).item())
-         return self._mahalanobis
- 
-     def __repr__(self):
-diff --git a/filterpy/kalman/fading_memory.py b/filterpy/kalman/fading_memory.py
-index 36c9dcc..2c4d582 100644
---- a/filterpy/kalman/fading_memory.py
-+++ b/filterpy/kalman/fading_memory.py
-@@ -438,7 +438,7 @@ class FadingKalmanFilter(object):
-         mahalanobis : float
-         """
-         if self._mahalanobis is None:
--            self._mahalanobis = sqrt(float(dot(dot(self.y.T, self.SI), self.y)))
-+            self._mahalanobis = sqrt((self.y.T @ self.SI @ self.y).item())
-         return self._mahalanobis
- 
-     def __repr__(self):
-diff --git a/filterpy/kalman/kalman_filter.py b/filterpy/kalman/kalman_filter.py
-index 994b596..0f72d85 100644
---- a/filterpy/kalman/kalman_filter.py
-+++ b/filterpy/kalman/kalman_filter.py
-@@ -1235,7 +1235,8 @@ class KalmanFilter(object):
-         mahalanobis : float
-         """
-         if self._mahalanobis is None:
--            self._mahalanobis = sqrt(float(dot(dot(self.y.T, self.SI), self.y)))
-+            d2 = dot(dot(self.y.T, self.SI), self.y)
-+            self._mahalanobis = sqrt(np.asarray(d2).item())
-         return self._mahalanobis
- 
-     @property
-diff --git a/filterpy/kalman/tests/test_imm.py b/filterpy/kalman/tests/test_imm.py
-index aa71fc2..ec2fdc1 100644
---- a/filterpy/kalman/tests/test_imm.py
-+++ b/filterpy/kalman/tests/test_imm.py
-@@ -176,8 +176,8 @@ def test_imm():
- 
-     zs = np.zeros((N, 2))
-     for i in range(len(zs)):
--        zs[i, 0] = simxs[i, 0] + randn()*r
--        zs[i, 1] = simxs[i, 2] + randn()*r
-+        zs[i, 0] = simxs[i, 0, 0] + randn()*r
-+        zs[i, 1] = simxs[i, 2, 0] + randn()*r
- 
-     '''
-     try:
-diff --git a/filterpy/leastsq/least_squares.py b/filterpy/leastsq/least_squares.py
-index 2610b14..6c5eb8f 100644
---- a/filterpy/leastsq/least_squares.py
-+++ b/filterpy/leastsq/least_squares.py
-@@ -129,7 +129,7 @@ class LeastSquaresFilter(object):
- 
-         if self._order == 0:
-             K[0] = 1. / n
--            y = z - x
-+            y = z - x[0]
-             x[0] += K[0] * y
- 
-         elif self._order == 1:
diff --git a/pkgs/development/python-modules/filterpy/scipy-1.12-deprecation.patch b/pkgs/development/python-modules/filterpy/scipy-1.12-deprecation.patch
deleted file mode 100644
index ef26dbefafa2..000000000000
--- a/pkgs/development/python-modules/filterpy/scipy-1.12-deprecation.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/filterpy/discrete_bayes/discrete_bayes.py b/filterpy/discrete_bayes/discrete_bayes.py
-index 084ba8c..c465835 100644
---- a/filterpy/discrete_bayes/discrete_bayes.py
-+++ b/filterpy/discrete_bayes/discrete_bayes.py
-@@ -19,8 +19,7 @@ from __future__ import (absolute_import, division, print_function,
-                         unicode_literals)
- 
- import numpy as np
--from scipy.ndimage.filters import convolve
--from scipy.ndimage.interpolation import shift
-+from scipy.ndimage import convolve, shift
- 
- 
- def normalize(pdf):
