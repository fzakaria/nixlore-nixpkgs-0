From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nashpy: init at 0.0.43
Date: Sat, 24 Oct 2026 10:02:19 +0000
Message-ID: <578243.patch.9a23fac76340@nixpkgs.nixlore.dev>
In-Reply-To: <578243@nixpkgs.nixlore.dev>
References: <578243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578243/commits/9a23fac76340e2515fadae75961753c59467b92c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/nashpy/default.nix         | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/nashpy/default.nix

diff --git a/pkgs/development/python-modules/nashpy/default.nix b/pkgs/development/python-modules/nashpy/default.nix
new file mode 100644
index 000000000000..9ebfed6c4c0a
--- /dev/null
+++ b/pkgs/development/python-modules/nashpy/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  flit-core,
+
+  # dependencies
+  deprecated,
+  networkx,
+  numpy,
+  scipy,
+
+  # tests
+  hypothesis,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "nashpy";
+  version = "0.0.43";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "drvinceknight";
+    repo = "Nashpy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u7is2/z2l5R6X6VQk/hR5wYwCkCgwB2wFcerYfJZ6aM=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
+    deprecated
+    networkx
+    numpy
+    scipy
+  ];
+
+  pythonImportsCheck = [ "nashpy" ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "tests" ];
+
+  meta = {
+    description = "Python library for 2 player games";
+    homepage = "https://github.com/drvinceknight/Nashpy";
+    changelog = "https://github.com/drvinceknight/Nashpy/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..3d4227c003b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11973,6 +11973,8 @@ self: super: with self; {
 
   nasdaq-data-link = callPackage ../development/python-modules/nasdaq-data-link { };
 
+  nashpy = callPackage ../development/python-modules/nashpy { };
+
   natasha = callPackage ../development/python-modules/natasha { };
 
   native-sparse-attention-pytorch =
