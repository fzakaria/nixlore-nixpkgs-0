From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python314Packages.napari-bboxes: init at 0.1.1
Date: Sun, 22 Nov 2026 22:55:43 +0000
Message-ID: <591895.patch.920ca97e52ee@nixpkgs.nixlore.dev>
In-Reply-To: <591895@nixpkgs.nixlore.dev>
References: <591895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591895/commits/920ca97e52eebef6b0c665ca20304b1f98f3a609
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-bboxes/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/napari-bboxes/default.nix

diff --git a/pkgs/development/python-modules/napari-bboxes/default.nix b/pkgs/development/python-modules/napari-bboxes/default.nix
new file mode 100644
index 000000000000..fe9583daeeab
--- /dev/null
+++ b/pkgs/development/python-modules/napari-bboxes/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  napari,
+  numpy,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "napari-bboxes";
+  version = "0.1.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Karol-G";
+    repo = "napari-bboxes";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I1QfPXscAs29QYVBx5G6tajwMcNIcsiZdbqCTWQ9mvo=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    napari
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "napari_bboxes"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Axis-aligned 2D and 3D bounding boxes as Napari layers";
+    homepage = "https://github.com/Karol-G/napari-bboxes";
+    changelog = "https://github.com/Karol-G/napari-bboxes/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3637e4fb7e3d..76772e89f75a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12081,6 +12081,8 @@ self: super: with self; {
 
   napari = callPackage ../development/python-modules/napari { };
 
+  napari-bboxes = callPackage ../development/python-modules/napari-bboxes { };
+
   napari-console = callPackage ../development/python-modules/napari-console { };
 
   napari-nifti = callPackage ../development/python-modules/napari-nifti { };
