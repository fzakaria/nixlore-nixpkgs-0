From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] shinestacker: init at 1.16.2
Date: Tue, 10 Mar 2026 01:33:30 +0000
Message-ID: <498415.patch.82698c6ad52e@nixpkgs.nixlore.dev>
In-Reply-To: <498415@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415/commits/82698c6ad52e5d2643806ae5428d3eea9d1e3760
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shinestacker/package.nix | 68 ++++++++++++++++++++++++
 pkgs/development/python-modules/pdstags  | 48 +++++++++++++++++
 2 files changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/sh/shinestacker/package.nix
 create mode 100644 pkgs/development/python-modules/pdstags

diff --git a/pkgs/by-name/sh/shinestacker/package.nix b/pkgs/by-name/sh/shinestacker/package.nix
new file mode 100644
index 000000000000..b6a8c94e1db3
--- /dev/null
+++ b/pkgs/by-name/sh/shinestacker/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  python314,
+  fetchFromGitHub,
+}:
+
+python314.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "shinestacker";
+  version = "1.16.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lucalista";
+    repo = "shinestacker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Rm9Mmn0k95kwtLy26iiz3mmRYs3c2ir3WUawrzr+2P4=";
+  };
+
+  build-system = with python314.pkgs; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python314.pkgs; [
+    imagecodecs
+    ipywidgets
+    jsonpickle
+    matplotlib
+    numpy
+    opencv-python-headless
+    pillow
+    psdtags
+    psutil
+    pyside6
+    rawpy
+    scipy
+    tifffile
+    tqdm
+  ];
+
+  pythonImportsCheck = [
+    "shinestacker"
+  ];
+
+  nativeCheckInputs = with python314.pkgs; [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    "tests/test_1020_gui_images.py"
+    "tests/test_1030_gui_logging.py"
+    "tests/test_1040_action_config.py"
+    "tests/test_1060_gui_run.py"
+    "tests/test_0004_app_config.py"
+    "tests/test_0090_vignetting.py"
+    "tests/test_0040_balance.py"
+    "tests/test_0030_align.py"
+    "tests/test_0020_noise_detection.py"
+  ];
+
+  meta = {
+    description = "Focus stacking code";
+    homepage = "https://github.com/lucalista/shinestacker";
+    changelog = "https://github.com/lucalista/shinestacker/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ paperdigits ];
+    mainProgram = "shinestacker";
+  };
+})
diff --git a/pkgs/development/python-modules/pdstags b/pkgs/development/python-modules/pdstags
new file mode 100644
index 000000000000..9b496e7d5eb3
--- /dev/null
+++ b/pkgs/development/python-modules/pdstags
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+  imagecodecs,
+  matplotlib,
+  tifffile,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "psdtags";
+  version = "2026.1.29";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-IzEX02BICa051sUrGKpL7+/BUkd4F2sWmO8IDD3cKP4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  optional-dependencies = {
+    all = [
+      imagecodecs
+      matplotlib
+      tifffile
+    ];
+  };
+
+  pythonImportsCheck = [
+    "psdtags"
+  ];
+
+  meta = {
+    description = "Read and write layered TIFF ImageSourceData and ImageResources tags";
+    homepage = "https://pypi.org/project/psdtags";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ];
+  };
+})
