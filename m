From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ds-analysis-lib: init at 6.0.0b3
Date: Thu, 31 Jul 2025 02:19:20 +0000
Message-ID: <429734.patch.cf2a15f05338@nixpkgs.nixlore.dev>
In-Reply-To: <429734@nixpkgs.nixlore.dev>
References: <429734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429734/commits/cf2a15f05338fd49cbe7277331848d5233277667
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ds-analysis-lib/default.nix               | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/ds-analysis-lib/default.nix

diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
new file mode 100644
index 000000000000..4a2f8eef25ec
--- /dev/null
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  appthreat-vulnerability-db,
+  custom-json-diff,
+  cvss,
+  rich,
+  toml,
+  writableTmpDirAsHomeHook,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "ds-analysis-lib";
+  version = "6.0.0b3";
+  pyproject = true;
+
+  # pypi because library is embedded into another project's repo
+  src = fetchPypi {
+    inherit version;
+    pname = "ds_analysis_lib";
+    hash = "sha256-XZZzAxQJk65Xoq6z2OadlHUN0REYTjKmSvwz17tvVqc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    appthreat-vulnerability-db
+    custom-json-diff
+    cvss
+    rich
+    toml
+  ];
+
+  pythonImportsCheck = [ "analysis_lib" ];
+
+  # relies on data files that pypi doesn't include
+  disabledTestPaths = [
+    "tests/test_analysis.py"
+    "tests/test_csaf.py"
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  meta = {
+    description = "Analysis library for owasp depscan";
+    homepage = "https://pypi.org/project/ds-analysis-lib/";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38a9d405f8cc..01c1bcf03b7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4350,6 +4350,8 @@ self: super: with self; {
 
   dropmqttapi = callPackage ../development/python-modules/dropmqttapi { };
 
+  ds-analysis-lib = callPackage ../development/python-modules/ds-analysis-lib { };
+
   ds-store = callPackage ../development/python-modules/ds-store { };
 
   ds4drv = callPackage ../development/python-modules/ds4drv { };
