From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] python3Packages.odl-renderer: init at 0.5.12
Date: Sun, 27 Sep 2026 16:36:41 +0000
Message-ID: <567554.patch.61f063af52c3@nixpkgs.nixlore.dev>
In-Reply-To: <567554@nixpkgs.nixlore.dev>
References: <567554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567554/commits/61f063af52c333d32b5187a4b5d6cd5a554473ad
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for the home-assistant opendisplay stack.
---
 .../python-modules/odl-renderer/default.nix   | 96 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/odl-renderer/default.nix

diff --git a/pkgs/development/python-modules/odl-renderer/default.nix b/pkgs/development/python-modules/odl-renderer/default.nix
new file mode 100644
index 000000000000..3e133d7446ad
--- /dev/null
+++ b/pkgs/development/python-modules/odl-renderer/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  aiohttp,
+  pillow,
+  qrcode,
+  resize-image,
+
+  # optional-dependencies
+  hypothesis,
+  imagehash,
+  syrupy,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-xdist,
+  time-machine,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "odl-renderer";
+  version = "0.5.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenDisplay";
+    repo = "odl-renderer";
+    tag = "odl-renderer-v${finalAttrs.version}";
+    hash = "sha256-3XTP5ymW6kbNnBQV9UysCG2O4gqQ6+4TmrIpTiu7JJ0=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    aiohttp
+    pillow
+    qrcode
+    resize-image
+  ];
+
+  optional-dependencies = {
+    property = [
+      hypothesis
+    ];
+    visual = [
+      imagehash
+      syrupy
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-xdist
+    time-machine
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  disabledTestPaths = [
+    # likely pillow mismatch, they test exact raw image output match
+    "tests/visual/test_color_rendering.py::TestGrayColorVisualRegression::test_gray_text_inline_markup"
+    "tests/visual/test_layouts.py::TestLayoutVisualRegression::test_dashboard_layout"
+    "tests/visual/test_plot_rendering.py::TestPlotVisualRegression::test_plot_right_legend"
+    "tests/visual/test_plot_rendering.py::TestPlotVisualRegression::test_plot_with_axes_and_legend"
+    "tests/visual/test_text_rendering.py::TestTextVisualRegression::test_basic_text"
+    "tests/visual/test_text_rendering.py::TestTextVisualRegression::test_text_colors"
+    "tests/visual/test_text_rendering.py::TestTextVisualRegression::test_text_size"
+    "tests/visual/test_text_rendering.py::TestTextVisualRegression::test_text_sizes"
+    "tests/visual/test_transform_rendering.py::TestTransformVisualRegression::test_rotated_text"
+  ];
+
+  pythonImportsCheck = [
+    "odl_renderer"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/OpenDisplay/odl-renderer";
+    changelog = "https://github.com/OpenDisplay/odl-renderer/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c3a3b02d68a..749b10930bd1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12426,6 +12426,8 @@ self: super: with self; {
 
   odfpy = callPackage ../development/python-modules/odfpy { };
 
+  odl-renderer = callPackage ../development/python-modules/odl-renderer { };
+
   odp-amsterdam = callPackage ../development/python-modules/odp-amsterdam { };
 
   odsgenerator = callPackage ../development/python-modules/odsgenerator { };
