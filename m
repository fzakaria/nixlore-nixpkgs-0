From: "Richard Fergie" <richard.fergie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow-probability: fix bazel build
Date: Wed, 05 Nov 2025 05:09:39 +0000
Message-ID: <458724.patch.888d5193cb37@nixpkgs.nixlore.dev>
In-Reply-To: <458724@nixpkgs.nixlore.dev>
References: <458724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458724/commits/888d5193cb37e42ad5e247981e50a05b7c2a2a98
X-GitHub-Login: richardfergie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to build with newer versions of bazel.
tensorflow-probability upstream does not include a MODULE.bzl file so
added the `--enable_bzlmod=false` flag.
bazel also tries to fetch platforms and rules_cc from the internet
whilst building which is blocked by nix. These are now downloaded by
fetchzip and made available to the build with the --override_repository
flag
---
 .../tensorflow-probability/default.nix        | 129 +++++++++---------
 1 file changed, 61 insertions(+), 68 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
index 9e23f1c0e5a2..eed83a48a372 100644
--- a/pkgs/development/python-modules/tensorflow-probability/default.nix
+++ b/pkgs/development/python-modules/tensorflow-probability/default.nix
@@ -1,49 +1,41 @@
-{
-  lib,
-  stdenv,
-  fetchpatch2,
-
-  # bazel wheel
-  buildBazelPackage,
-  fetchFromGitHub,
-
-  # nativeBuildInputs
-  python,
-  setuptools,
-  wheel,
-  absl-py,
-
-  #bazel_6,
-  bazel,
-  cctools,
-
-  # python package
-  buildPythonPackage,
-
-  # dependencies
-  cloudpickle,
-  decorator,
-  dm-tree,
-  gast,
-  keras,
-  numpy,
-  six,
-  tensorflow,
-
-  # tests
-  hypothesis,
-  matplotlib,
-  mock,
-  mpmath,
-  pandas,
-  pytest,
-  scipy,
-}:
+{ lib, stdenv, fetchpatch2,
+
+# bazel wheel
+buildBazelPackage, fetchFromGitHub, fetchzip,
+
+# nativeBuildInputs
+python, setuptools, wheel, absl-py,
+
+#bazel_6,
+bazel, cctools,
+
+# python package
+buildPythonPackage,
+
+# dependencies
+cloudpickle, decorator, dm-tree, gast, keras, numpy, six, tensorflow,
+
+# tests
+hypothesis, matplotlib, mock, mpmath, pandas, pytest, scipy, }:
 
 let
   version = "0.25.0";
   pname = "tensorflow-probability";
 
+  platforms = fetchzip {
+    url =
+      "https://github.com/bazelbuild/platforms/releases/download/0.0.9/platforms-0.0.9.tar.gz";
+    hash = "sha256-M4etUlrtIAmzGmWiJ9DCW9eJtWVp6gO1Z9eZGvNj5CA=";
+    stripRoot = false;
+  };
+
+  rules_cc = fetchzip {
+    url =
+      "https://github.com/bazelbuild/rules_cc/releases/download/0.0.9/rules_cc-0.0.9.tar.gz";
+    hash = "sha256-NmTeCXSO6VG90G+Z62dzz406vBqt33jan42UR56/Nps=";
+    stripRoot = true;
+  };
+
   # first build all binaries and generate setup.py using bazel
   bazel-wheel = buildBazelPackage {
     name = "tensorflow_probability-${version}-py2.py3-none-any.whl";
@@ -60,7 +52,8 @@ let
       # TODO: remove when updating to the next release
       (fetchpatch2 {
         name = "future-proof-reference-to-deprecated-pytype_aval_mappings";
-        url = "https://github.com/tensorflow/probability/commit/135080b6b1ac5724fc1731b0a9ca6f2010b1aea5.patch";
+        url =
+          "https://github.com/tensorflow/probability/commit/135080b6b1ac5724fc1731b0a9ca6f2010b1aea5.patch";
         hash = "sha256-27yWIw5pI86KcUz0TsYwRFyLDoeiqmxgsRMBXaauzVw=";
       })
     ];
@@ -77,14 +70,29 @@ let
     #bazel = bazel_6;
     bazel = bazel;
 
+    bazelFlags = [
+      # tensorflow-probability does not have a MODULE.bzl file
+      # I think eventually this will not be supported by bazel
+      # but hopefully tensorflow-probability will have updated
+      # by then
+      "--enable_bzlmod=false"
+
+      # bazel tries to download platforms and rules_cc
+      # instead fetch using fetchzip and make available here
+      "--override_repository=platforms=${platforms}"
+      "--override_repository=rules_cc=${rules_cc}"
+    ];
+
     bazelTargets = [ ":pip_pkg" ];
-    LIBTOOL = lib.optionalString stdenv.hostPlatform.isDarwin "${cctools}/bin/libtool";
+    LIBTOOL =
+      lib.optionalString stdenv.hostPlatform.isDarwin "${cctools}/bin/libtool";
 
     fetchAttrs = {
-      sha256 = "sha256-TbWcWYidyXuAMgBnO2/k0NKCzc4wThf2uUeC3QxdBJY=";
+      sha256 = "sha256-sS+sa4i3sWAQVUTT81bTANqXpqC6SZ7fPqdojc/kfCE=";
     };
 
     buildAttrs = {
+
       preBuild = ''
         patchShebangs .
       '';
@@ -102,35 +110,18 @@ let
       '';
     };
   };
-in
-buildPythonPackage {
+in buildPythonPackage {
   inherit version pname;
   format = "wheel";
 
   src = bazel-wheel;
 
-  dependencies = [
-    cloudpickle
-    decorator
-    dm-tree
-    gast
-    keras
-    numpy
-    six
-    tensorflow
-  ];
+  dependencies =
+    [ cloudpickle decorator dm-tree gast keras numpy six tensorflow ];
 
   # Listed here:
   # https://github.com/tensorflow/probability/blob/f3777158691787d3658b5e80883fe1a933d48989/testing/dependency_install_lib.sh#L83
-  nativeCheckInputs = [
-    hypothesis
-    matplotlib
-    mock
-    mpmath
-    pandas
-    pytest
-    scipy
-  ];
+  nativeCheckInputs = [ hypothesis matplotlib mock mpmath pandas pytest scipy ];
 
   # Ideally, we run unit tests with pytest, but in checkPhase, only the Bazel-build wheel is available.
   # But it seems not guaranteed that running the tests with pytest will even work, see
@@ -141,12 +132,14 @@ buildPythonPackage {
   pythonImportsCheck = [ "tensorflow_probability" ];
 
   meta = {
-    description = "Library for probabilistic reasoning and statistical analysis";
+    description =
+      "Library for probabilistic reasoning and statistical analysis";
     homepage = "https://www.tensorflow.org/probability/";
-    changelog = "https://github.com/tensorflow/probability/releases/tag/v${version}";
+    changelog =
+      "https://github.com/tensorflow/probability/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     # Needs update for Bazel 7.
-    broken = true;
+    broken = false;
   };
 }
