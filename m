From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dash-ag-grid: switch src to pypi
Date: Thu, 25 Sep 2025 08:49:52 +0000
Message-ID: <445979.patch.f6b28dbe8bba@nixpkgs.nixlore.dev>
In-Reply-To: <445979@nixpkgs.nixlore.dev>
References: <445979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445979/commits/f6b28dbe8bba57c43ab07f328f93dc5e171cc2f7
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dash-ag-grid/default.nix    | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/dash-ag-grid/default.nix b/pkgs/development/python-modules/dash-ag-grid/default.nix
index a736557774d2..59735a6b5dc3 100644
--- a/pkgs/development/python-modules/dash-ag-grid/default.nix
+++ b/pkgs/development/python-modules/dash-ag-grid/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   setuptools,
   dash,
   pytestCheckHook,
@@ -13,25 +13,25 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "plotly";
-    repo = "dash-ag-grid";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-vSvWcqzrM92m8Yvv/Ehmzh5zkFUX2dR+L0ZE5CM/WBw=";
+  src = fetchPypi {
+    pname = "dash_ag_grid";
+    inherit (finalAttrs) version;
+    hash = "sha256-UH9dzPcjW/G5ryxZ1M0PEiBdsDw0ifYFlI8TxyvOzk8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ dash ];
 
-  # TODO
-  # ModuleNotFoundError: No module named 'dash_ag_grid._imports_'
   pythonImportsCheck = [ "dash_ag_grid" ];
 
+  # TODO
+  # ImportError: attempted relative import with no known parent package
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     description = "High-performance and highly customizable component that wraps AG Grid, designed for creating rich datagrids";
     homepage = "https://github.com/plotly/dash-ag-grid";
-    changelog = "https://github.com/plotly/dash-ag-grid/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ felbinger ];
   };
