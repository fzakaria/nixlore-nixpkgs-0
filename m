From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.doclang: init at 0.7.3
Date: Tue, 04 Aug 2026 09:36:24 +0000
Message-ID: <549079.patch.2e9ac84aeab6@nixpkgs.nixlore.dev>
In-Reply-To: <549079@nixpkgs.nixlore.dev>
References: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079/commits/2e9ac84aeab6271ee6bb6592f9af68186c87c999
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doclang/default.nix        | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/doclang/default.nix

diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
new file mode 100644
index 000000000000..2d4d290d5794
--- /dev/null
+++ b/pkgs/development/python-modules/doclang/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  lxml,
+  typer,
+
+  # optional-dependencies
+  saxonche,
+
+  # tests
+  pytestCheckHook,
+  python-docx,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "doclang";
+  version = "0.7.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "doclang-project";
+    repo = "doclang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U5QuYCTB2OTugfmvskMnoA71u1DUEVMZTi9H7C7PYEY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    lxml
+    typer
+  ];
+
+  optional-dependencies = {
+    schematron-saxon = [
+      saxonche
+    ];
+  };
+
+  pythonImportsCheck = [ "doclang" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    python-docx
+    saxonche
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "DocLang spec and reference toolkit";
+    homepage = "https://github.com/doclang-project/doclang";
+    changelog = "https://github.com/doclang-project/doclang/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "doclang";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d65a5f79f723..416f5f021536 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5024,6 +5024,8 @@ self: super: with self; {
 
   dockerspawner = callPackage ../development/python-modules/dockerspawner { };
 
+  doclang = callPackage ../development/python-modules/doclang { };
+
   docling = callPackage ../development/python-modules/docling { };
 
   docling-core = callPackage ../development/python-modules/docling-core { };
