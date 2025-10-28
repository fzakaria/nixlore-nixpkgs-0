From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pandas-flavor: init at 0.7.0
Date: Tue, 28 Oct 2025 20:18:15 +0000
Message-ID: <456567.patch.23eebc5e31bd@nixpkgs.nixlore.dev>
In-Reply-To: <456567@nixpkgs.nixlore.dev>
References: <456567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456567/commits/23eebc5e31bdc74f47be516772d0a0e26426a8b5
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyjanitor-devs/pandas_flavor
---
 .../python-modules/pandas-flavor/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pandas-flavor/default.nix

diff --git a/pkgs/development/python-modules/pandas-flavor/default.nix b/pkgs/development/python-modules/pandas-flavor/default.nix
new file mode 100644
index 000000000000..3950dd49dd5b
--- /dev/null
+++ b/pkgs/development/python-modules/pandas-flavor/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pandas,
+  pytestCheckHook,
+  setuptools,
+  xarray,
+}:
+
+buildPythonPackage rec {
+  pname = "pandas-flavor";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pyjanitor-devs";
+    repo = "pandas_flavor";
+    tag = "v${version}";
+    hash = "sha256-5DGXruQd6Dm9w2yI3pyi6KIei3nXhbWRmdY/XpeF1vA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pandas
+    xarray
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "pandas_flavor"
+  ];
+
+  meta = {
+    description = "The easy way to write your own flavor of Pandas";
+    homepage = "https://github.com/pyjanitor-devs/pandas_flavor";
+    changelog = "https://github.com/pyjanitor-devs/pandas_flavor/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.anthonyroussel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eaceeea77def..6a9ca0ec23e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11435,6 +11435,8 @@ self: super: with self; {
 
   pandas-datareader = callPackage ../development/python-modules/pandas-datareader { };
 
+  pandas-flavor = callPackage ../development/python-modules/pandas-flavor { };
+
   pandas-stubs = callPackage ../development/python-modules/pandas-stubs { };
 
   pandas-ta = callPackage ../development/python-modules/pandas-ta { };
