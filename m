From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.dash-ag-grid: init at 35.2.0
Date: Thu, 25 Sep 2025 08:49:51 +0000
Message-ID: <445979.patch.50299055f529@nixpkgs.nixlore.dev>
In-Reply-To: <445979@nixpkgs.nixlore.dev>
References: <445979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445979/commits/50299055f529b29d7315edafc0e7efee4772705b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dash-ag-grid/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/dash-ag-grid/default.nix

diff --git a/pkgs/development/python-modules/dash-ag-grid/default.nix b/pkgs/development/python-modules/dash-ag-grid/default.nix
new file mode 100644
index 000000000000..a736557774d2
--- /dev/null
+++ b/pkgs/development/python-modules/dash-ag-grid/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dash,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dash-ag-grid";
+  version = "35.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "plotly";
+    repo = "dash-ag-grid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vSvWcqzrM92m8Yvv/Ehmzh5zkFUX2dR+L0ZE5CM/WBw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ dash ];
+
+  # TODO
+  # ModuleNotFoundError: No module named 'dash_ag_grid._imports_'
+  pythonImportsCheck = [ "dash_ag_grid" ];
+
+  meta = {
+    description = "High-performance and highly customizable component that wraps AG Grid, designed for creating rich datagrids";
+    homepage = "https://github.com/plotly/dash-ag-grid";
+    changelog = "https://github.com/plotly/dash-ag-grid/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac9275d3b255..d310091bf19d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3592,6 +3592,8 @@ self: super: with self; {
 
   dash = callPackage ../development/python-modules/dash { };
 
+  dash-ag-grid = callPackage ../development/python-modules/dash-ag-grid { };
+
   dash-bootstrap-components = callPackage ../development/python-modules/dash-bootstrap-components { };
 
   dash-bootstrap-templates = callPackage ../development/python-modules/dash-bootstrap-templates { };
