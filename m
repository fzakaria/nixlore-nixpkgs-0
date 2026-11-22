From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python314Packages.napari-mlarray: init at 1.1.0
Date: Sun, 22 Nov 2026 22:55:44 +0000
Message-ID: <591895.patch.420385da2402@nixpkgs.nixlore.dev>
In-Reply-To: <591895@nixpkgs.nixlore.dev>
References: <591895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591895/commits/420385da240221c9dbe56cbcf5c162dd2bc63a70
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-mlarray/default.nix | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/napari-mlarray/default.nix

diff --git a/pkgs/development/python-modules/napari-mlarray/default.nix b/pkgs/development/python-modules/napari-mlarray/default.nix
new file mode 100644
index 000000000000..5a0f7131a47d
--- /dev/null
+++ b/pkgs/development/python-modules/napari-mlarray/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  mlarray,
+  napari-bboxes,
+  numpy,
+  scipy,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "napari-mlarray";
+  version = "1.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MIC-DKFZ";
+    repo = "napari-mlarray";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6NFMR3OZ8zbgBXGA6tL0hvYHQETFYQlTMdDchPfLVXw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    mlarray
+    napari-bboxes
+    numpy
+    scipy
+  ];
+
+  pythonImportsCheck = [
+    "napari_mlarray"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "A reader/writer Napari plugin for MLArray images";
+    homepage = "https://github.com/MIC-DKFZ/napari-mlarray";
+    changelog = "https://github.com/MIC-DKFZ/napari-mlarray/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76772e89f75a..1638737f558b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12085,6 +12085,8 @@ self: super: with self; {
 
   napari-console = callPackage ../development/python-modules/napari-console { };
 
+  napari-mlarray = callPackage ../development/python-modules/napari-mlarray { };
+
   napari-nifti = callPackage ../development/python-modules/napari-nifti { };
 
   napari-plugin-engine = callPackage ../development/python-modules/napari-plugin-engine { };
