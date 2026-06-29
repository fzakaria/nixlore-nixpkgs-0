From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tensorboard: 2.20.0 -> 2.21.0
Date: Mon, 29 Jun 2026 20:46:28 +0000
Message-ID: <536795.patch.eb5d7bcce44f@nixpkgs.nixlore.dev>
In-Reply-To: <536795@nixpkgs.nixlore.dev>
References: <536795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536795/commits/eb5d7bcce44f719f984b8c12d104ddcb2b9a895e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tensorflow/tensorboard/compare/2.20.0...2.21.0

Changelog: https://github.com/tensorflow/tensorboard/releases/tag/2.21.0
---
 .../python-modules/tensorboard/default.nix    | 49 ++++---------------
 1 file changed, 9 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
index 80df6401b747..dd3a41e80a14 100644
--- a/pkgs/development/python-modules/tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorboard/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  fetchpatch,
   fetchPypi,
   buildPythonPackage,
-  python,
 
   # dependencies
   absl-py,
@@ -16,31 +14,27 @@
   setuptools,
   tensorboard-data-server,
   werkzeug,
-  standard-imghdr,
 
+  # tests
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tensorboard";
-  version = "2.20.0";
+  version = "2.21.0";
   format = "wheel";
+  __structuredAttrs = true;
 
   # tensorflow/tensorboard is built from a downloaded wheel, because
   # https://github.com/tensorflow/tensorboard/issues/719 blocks buildBazelPackage.
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-ncn5eMuEwHI6z5o0XZbBhPApPRjxZruNWe4Jjmz6q6Y=";
+    hash = "sha256-cnkxbctr1bw5HWI96oQVMSmc3hiHMQ6BM7w0qZbTIlU=";
   };
 
-  pythonRelaxDeps = [
-    "google-auth-oauthlib"
-    "protobuf"
-  ];
-
   dependencies = [
     absl-py
     grpcio
@@ -52,33 +46,8 @@ buildPythonPackage rec {
     setuptools
     tensorboard-data-server
     werkzeug
-
-    # Requires 'imghdr' which has been removed from python in 3.13
-    # ModuleNotFoundError: No module named 'imghdr'
-    # https://github.com/tensorflow/tensorboard/issues/6964
-    standard-imghdr
   ];
 
-  postInstall =
-    let
-      patch = fetchpatch {
-        name = "remove-runtime-pkg_resources-dependency.patch";
-        url = "https://github.com/tensorflow/tensorboard/commit/29f809f4737489912612635d9079a61f8e570bb8.patch";
-        excludes = [
-          "tensorboard/BUILD"
-          "tensorboard/data/BUILD"
-          "tensorboard/default_test.py"
-          "tensorboard/version_test.py"
-        ];
-        hash = "sha256-+jaXI4fVQP4mOg6y94KPMMCg3XuHV/gBUDNsp3ogS6c=";
-      };
-    in
-    ''
-      pushd $out/${python.sitePackages}
-      patch -p1 < ${patch}
-      popd
-    '';
-
   pythonImportsCheck = [
     "tensorboard"
     "tensorboard.backend"
@@ -94,12 +63,12 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/tensorflow/tensorboard/blob/${version}/RELEASE.md";
     description = "TensorFlow's Visualization Toolkit";
-    homepage = "https://www.tensorflow.org/";
+    homepage = "https://github.com/tensorflow/tensorboard";
+    changelog = "https://github.com/tensorflow/tensorboard/blob/${finalAttrs.version}/RELEASE.md";
     license = lib.licenses.asl20;
     mainProgram = "tensorboard";
     maintainers = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
