From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.parametrization: init at 2021.4.1
Date: Sun, 21 Jul 2024 04:47:08 +0000
Message-ID: <328819.patch.a76393531658@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819/commits/a763935316588451519630d202bb19e57abdbfc5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

style fix
---
 .../pytest-parametrization/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-parametrization/default.nix

diff --git a/pkgs/development/python-modules/pytest-parametrization/default.nix b/pkgs/development/python-modules/pytest-parametrization/default.nix
new file mode 100644
index 000000000000..ce9e0f5ad13c
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-parametrization/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  six,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-parametrization";
+  version = "2021.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "singular-labs";
+    repo = "parametrization";
+    rev = "refs/tags/${version}";
+    hash = "sha256-+8iwGiZBwKshvOklbdv5hOqw474bwZ7L0n6BDOxjJjk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "parametrization" ];
+
+  meta = {
+    description = "Simpler PyTest Parametrization Resources";
+    homepage = "https://github.com/singular-labs/parametrization";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb8c66cd1a8e..8920d4bdcdf2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13321,6 +13321,8 @@ self: super: with self; {
 
   pytest-param-files = callPackage ../development/python-modules/pytest-param-files { };
 
+  pytest-parametrization = callPackage ../development/python-modules/pytest-parametrization { };
+
   pytest-parallel = callPackage ../development/python-modules/pytest-parallel { };
 
   pytest-playwright = callPackage ../development/python-modules/pytest-playwright {};
