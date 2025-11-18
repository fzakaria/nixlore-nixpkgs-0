From: "Ciznia" <hosquetgabriel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3packages.countryinfo: init at 1.0.0
Date: Tue, 18 Nov 2025 12:50:03 +0000
Message-ID: <462880.patch.18b3c4cdcc32@nixpkgs.nixlore.dev>
In-Reply-To: <462880@nixpkgs.nixlore.dev>
References: <462880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462880/commits/18b3c4cdcc322efb6e735fbccb81c03e54373a38
X-GitHub-Login: Ciznia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/countryinfo/default.nix    | 45 +++++++++++++++++++
 .../countryinfo/fix-pyproject-file.patch      | 11 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/countryinfo/default.nix
 create mode 100644 pkgs/development/python-modules/countryinfo/fix-pyproject-file.patch

diff --git a/pkgs/development/python-modules/countryinfo/default.nix b/pkgs/development/python-modules/countryinfo/default.nix
new file mode 100644
index 000000000000..0db9aead3932
--- /dev/null
+++ b/pkgs/development/python-modules/countryinfo/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pydantic,
+  typer,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "countryinfo";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "porimol";
+    repo = "countryinfo";
+    tag = "v${version}";
+    hash = "sha256-Y4nJnjXg8raJx2f00DFMktdcWoLO09wqTFK6Fc8RKSI=";
+  };
+
+  build-system = [ poetry-core ];
+
+  patches = [ ./fix-pyproject-file.patch ];
+
+  dependencies = [
+    pydantic
+    typer
+  ];
+
+  pythonRelaxDeps = [ "typer" ];
+
+  pythonImportsCheck = [ "countryinfo" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/porimol/countryinfo";
+    description = "Data about countries, ISO info and states/provinces within them";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      cizniarova
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/countryinfo/fix-pyproject-file.patch b/pkgs/development/python-modules/countryinfo/fix-pyproject-file.patch
new file mode 100644
index 000000000000..a07a02b15d26
--- /dev/null
+++ b/pkgs/development/python-modules/countryinfo/fix-pyproject-file.patch
@@ -0,0 +1,11 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index f31c9e3..31fa9c8 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,3 +1,6 @@
++[project]
++name = "countryinfo"
++
+ [tool.poetry]
+ name = "countryinfo"
+ version = "1.0.0"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22805eed7cc..679339b85565 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3073,6 +3073,8 @@ self: super: with self; {
 
   countryguess = callPackage ../development/python-modules/countryguess { };
 
+  countryinfo = callPackage ../development/python-modules/countryinfo { };
+
   courlan = callPackage ../development/python-modules/courlan { };
 
   coverage = callPackage ../development/python-modules/coverage { };
