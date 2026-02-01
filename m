From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.cadquery: init at 2.8.0
Date: Sun, 01 Feb 2026 22:45:38 +0000
Message-ID: <486070.patch.90161ce1d996@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/90161ce1d9960a3900caba5367d0ab8415365e41
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cadquery/default.nix       | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/cadquery/default.nix

diff --git a/pkgs/development/python-modules/cadquery/default.nix b/pkgs/development/python-modules/cadquery/default.nix
new file mode 100644
index 000000000000..b34d9c2e0a30
--- /dev/null
+++ b/pkgs/development/python-modules/cadquery/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  isPy3k,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cadquery-ocp,
+  casadi,
+  ezdxf,
+  ipython,
+  multimethod,
+  nlopt,
+  numba,
+  pyparsing,
+  runtype,
+  scipy,
+  trame-components,
+  trame-vtk,
+  trame,
+  trame-vuetify,
+
+  # tests
+  docutils,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "cadquery";
+  version = "2.8.0";
+  pyproject = true;
+  disabled = !isPy3k;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "CadQuery";
+    repo = "cadquery";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-A+d1TvCK7wp05Ib4enTiPdrq4ctPQX2XxZysGLuURTU=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    cadquery-ocp
+    casadi
+    ezdxf
+    ipython
+    multimethod
+    nlopt
+    numba
+    pyparsing
+    runtype
+    scipy
+    trame
+    trame-components
+    trame-vtk
+    trame-vuetify
+  ];
+
+  nativeCheckInputs = [
+    docutils
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [ "multimethod" ];
+  pythonRemoveDeps = [
+    "cadquery-ocp"
+    "casadi"
+  ];
+
+  pythonImportsCheck = [ "cadquery" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Parametric scripting language for creating and traversing CAD models";
+    homepage = "https://github.com/CadQuery/cadquery";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a1649d85ec2b..7905b0bd0ba7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2870,6 +2870,8 @@ self: super: with self; {
 
   cachy = callPackage ../development/python-modules/cachy { };
 
+  cadquery = callPackage ../development/python-modules/cadquery { };
+
   cadquery-ocp = callPackage ../development/python-modules/cadquery-ocp { };
 
   cadwyn = callPackage ../development/python-modules/cadwyn { };
