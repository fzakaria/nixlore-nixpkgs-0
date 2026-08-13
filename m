From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.retinaface: rename to retina-face
Date: Thu, 13 Aug 2026 09:44:44 +0000
Message-ID: <552227.patch.d85aeb3d19db@nixpkgs.nixlore.dev>
In-Reply-To: <552227@nixpkgs.nixlore.dev>
References: <552227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552227/commits/d85aeb3d19dbb5bc02c20aa1ab1ef30ff3fd9284
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepface/default.nix       |  4 +-
 .../python-modules/retina-face/default.nix    | 64 +++++++++++++++++++
 .../python-modules/retinaface/default.nix     | 64 -------------------
 .../rocm-modules/release-attrPaths.json       |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 69 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/development/python-modules/retina-face/default.nix
 delete mode 100644 pkgs/development/python-modules/retinaface/default.nix

diff --git a/pkgs/development/python-modules/deepface/default.nix b/pkgs/development/python-modules/deepface/default.nix
index f3ff6352152d..0a008348a5c5 100644
--- a/pkgs/development/python-modules/deepface/default.nix
+++ b/pkgs/development/python-modules/deepface/default.nix
@@ -13,7 +13,7 @@
   pandas,
   pillow,
   requests,
-  retinaface,
+  retina-face,
   setuptools,
   tensorflow,
   tqdm,
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     pandas
     pillow
     requests
-    retinaface
+    retina-face
     tensorflow
     tqdm
   ];
diff --git a/pkgs/development/python-modules/retina-face/default.nix b/pkgs/development/python-modules/retina-face/default.nix
new file mode 100644
index 000000000000..68aa6f19c7f9
--- /dev/null
+++ b/pkgs/development/python-modules/retina-face/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  gdown,
+  keras,
+  numpy,
+  opencv-python,
+  pillow,
+  tensorflow,
+  tf-keras,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "retina-face";
+  version = "0.0.17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "serengil";
+    repo = "retinaface";
+    tag = "v${version}";
+    hash = "sha256-0s1CSGlK2bF1F2V/IuG2ZqD7CkNfHGvp1M5C3zDnuKs=";
+  };
+
+  # requires internet connection
+  disabledTestPaths = [
+    "tests/test_actions.py"
+    "tests/test_align_first.py"
+    "tests/test_expand_face_area.py"
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    gdown
+    keras
+    numpy
+    opencv-python
+    pillow
+    tensorflow
+    tf-keras
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "retinaface" ];
+
+  meta = {
+    description = "Deep Face Detection Library for Python";
+    homepage = "https://github.com/serengil/retinaface";
+    changelog = "https://github.com/serengil/retinaface/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/development/python-modules/retinaface/default.nix b/pkgs/development/python-modules/retinaface/default.nix
deleted file mode 100644
index ba90167166d9..000000000000
--- a/pkgs/development/python-modules/retinaface/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  gdown,
-  keras,
-  numpy,
-  opencv-python,
-  pillow,
-  tensorflow,
-  tf-keras,
-
-  # tests
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "retinaface";
-  version = "0.0.17";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "serengil";
-    repo = "retinaface";
-    tag = "v${version}";
-    hash = "sha256-0s1CSGlK2bF1F2V/IuG2ZqD7CkNfHGvp1M5C3zDnuKs=";
-  };
-
-  # requires internet connection
-  disabledTestPaths = [
-    "tests/test_actions.py"
-    "tests/test_align_first.py"
-    "tests/test_expand_face_area.py"
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    gdown
-    keras
-    numpy
-    opencv-python
-    pillow
-    tensorflow
-    tf-keras
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "retinaface" ];
-
-  meta = {
-    description = "Deep Face Detection Library for Python";
-    homepage = "https://github.com/serengil/retinaface";
-    changelog = "https://github.com/serengil/retinaface/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ derdennisop ];
-  };
-}
diff --git a/pkgs/development/rocm-modules/release-attrPaths.json b/pkgs/development/rocm-modules/release-attrPaths.json
index 5e1c5eb793d2..673c121d6cf9 100644
--- a/pkgs/development/rocm-modules/release-attrPaths.json
+++ b/pkgs/development/rocm-modules/release-attrPaths.json
@@ -490,7 +490,7 @@
     "python3Packages.rembg",
     "python3Packages.rerun-sdk",
     "python3Packages.resize-right",
-    "python3Packages.retinaface",
+    "python3Packages.retina-face",
     "python3Packages.rlax",
     "python3Packages.rlcard",
     "python3Packages.roma",
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 46a3613e376e..292de02c0868 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -628,6 +628,7 @@ mapAliases {
   requests_oauthlib = throw "'requests_oauthlib' has been renamed to/replaced by 'requests-oauthlib'"; # Converted to throw 2025-10-29
   requests_toolbelt = throw "'requests_toolbelt' has been renamed to/replaced by 'requests-toolbelt'"; # Converted to throw 2025-10-29
   restructuredtext_lint = throw "'restructuredtext_lint' has been renamed to/replaced by 'restructuredtext-lint'"; # Converted to throw 2025-10-29
+  retinaface = retina-face; # Added 2026-08-13
   retry_decorator = throw "'retry_decorator' has been renamed to/replaced by 'retry-decorator'"; # Converted to throw 2025-10-29
   retworkx = throw "'retworkx' has been renamed to/replaced by 'rustworkx'"; # Converted to throw 2025-10-29
   rki-covid-parser = throw "rki-covid-parser has been removed because it is unmaintained and broken"; # added 2025-09-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0f1a6e4fe78..09ed4297d4ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17804,7 +17804,7 @@ self: super: with self; {
 
   rethinkdb = callPackage ../development/python-modules/rethinkdb { };
 
-  retinaface = callPackage ../development/python-modules/retinaface { };
+  retina-face = callPackage ../development/python-modules/retina-face { };
 
   retry = callPackage ../development/python-modules/retry { };
 
