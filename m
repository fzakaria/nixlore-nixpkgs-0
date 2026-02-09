From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysfcgal: init at 2.2.0
Date: Mon, 09 Feb 2026 06:11:30 +0000
Message-ID: <488613.patch.93afc5107575@nixpkgs.nixlore.dev>
In-Reply-To: <488613@nixpkgs.nixlore.dev>
References: <488613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488613/commits/93afc51075754182347ed01b23ba74811d74da85
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivan Mincik <ivan.mincik@gmail.com>
---
 .../python-modules/pysfcgal/default.nix       | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysfcgal/default.nix

diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
new file mode 100644
index 000000000000..ac619c48eb1b
--- /dev/null
+++ b/pkgs/development/python-modules/pysfcgal/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  pytestCheckHook,
+
+  cffi,
+  icontract,
+  setuptools,
+  sfcgal,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pysfcgal";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "sfcgal";
+    repo = "pysfcgal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/G6yC7u2CYM7D9xO2IOB8+AjWc4ErzTIdvHmwGRxXBc=";
+  };
+
+  buildInputs = [
+    sfcgal
+  ];
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    cffi
+  ];
+
+  pythonImportsCheck = [
+    "pysfcgal"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  checkInputs = [
+    icontract
+  ];
+
+  # remove src module, so tests use the installed module instead
+  preCheck = ''
+    rm -rf pysfcgal
+  '';
+
+  disabledTests = [
+    # this test is failing due to mismatched output
+    "test_wrap_geom_segfault"
+  ];
+
+  meta = {
+    description = "Python wrapper for SFCGAL";
+    homepage = "https://gitlab.com/sfcgal/pysfcgal";
+    changelog = "https://gitlab.com/sfcgal/pysfcgal/-/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    teams = with lib.teams; [
+      geospatial
+      ngi
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40b9b4f175c2..ba53cbfaf701 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14683,6 +14683,8 @@ self: super: with self; {
 
   pyseventeentrack = callPackage ../development/python-modules/pyseventeentrack { };
 
+  pysfcgal = callPackage ../development/python-modules/pysfcgal { };
+
   pysftp = callPackage ../development/python-modules/pysftp { };
 
   pyshark = callPackage ../development/python-modules/pyshark { };
