From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cleanvision: 0.3.6 -> 0.3.7
Date: Mon, 05 Jan 2026 23:53:22 +0000
Message-ID: <477316.patch.5a58f21e1c44@nixpkgs.nixlore.dev>
In-Reply-To: <477316@nixpkgs.nixlore.dev>
References: <477316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477316/commits/5a58f21e1c44cb12e99629545c415826c20f9835
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cleanlab/cleanvision/compare/v0.3.6...v0.3.7

Changelog: https://github.com/cleanlab/cleanvision/releases/tag/v0.3.7
---
 .../python-modules/cleanvision/default.nix    | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/cleanvision/default.nix b/pkgs/development/python-modules/cleanvision/default.nix
index 806a9c03060f..bef73aaace86 100644
--- a/pkgs/development/python-modules/cleanvision/default.nix
+++ b/pkgs/development/python-modules/cleanvision/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -22,18 +23,19 @@
   psutil,
   pytestCheckHook,
   torchvision,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cleanvision";
-  version = "0.3.6";
+  version = "0.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cleanlab";
     repo = "cleanvision";
-    tag = "v${version}";
-    hash = "sha256-QAydDqLJx/jYKXqxRUElTdM5dOFA6nZag8rNAjPZjRg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L28HfvUzpZyKuG5wp3fTTHJN4Tq0HtZM+s9/7onMTDM=";
   };
 
   build-system = [ setuptools ];
@@ -56,24 +58,32 @@ buildPythonPackage rec {
     psutil
     pytestCheckHook
     torchvision
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # Requires accessing s3 (online)
     "test_s3_dataset"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 were given
+    "test_build_hf_dataset"
+    "test_hf_dataset_run"
+    "test_visualize_indices_hf"
+    "test_visualize_sample_images_hf_dataset"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
+    "test_image_sets"
+    "test_imagelab_run"
+    "test_individual_images"
   ];
 
   meta = {
     description = "Automatically find issues in image datasets and practice data-centric computer vision";
     homepage = "https://github.com/cleanlab/cleanvision";
-    changelog = "https://github.com/cleanlab/cleanvision/releases/tag/v${version}";
+    changelog = "https://github.com/cleanlab/cleanvision/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    # Fatal Python error: Aborted
-    broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
