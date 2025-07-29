From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.ds-analysis-lib: init at 6.0.0b3
Date: Tue, 29 Jul 2025 01:37:25 +0000
Message-ID: <429238.patch.2d696e88de69@nixpkgs.nixlore.dev>
In-Reply-To: <429238@nixpkgs.nixlore.dev>
References: <429238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429238/commits/2d696e88de69ae02638358bd0d16ec1fececb160
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ds-analysis-lib/default.nix               | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/ds-analysis-lib/default.nix

diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
new file mode 100644
index 000000000000..66df91b9d28e
--- /dev/null
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -0,0 +1,59 @@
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
+    teams = [ lib.teams.ngi ];
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 12af7ed30324..6a6e094c536a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4352,10 +4352,12 @@ self: super: with self; {
 
   dropmqttapi = callPackage ../development/python-modules/dropmqttapi { };
 
-  ds-store = callPackage ../development/python-modules/ds-store { };
+  ds-analysis-lib = callPackage ../development/python-modules/ds-analysis-lib { };
 
   ds-reporting-lib = callPackage ../development/python-modules/ds-reporting-lib { };
 
+  ds-store = callPackage ../development/python-modules/ds-store { };
+
   ds-xbom-lib = callPackage ../development/python-modules/ds-xbom-lib { };
 
   ds4drv = callPackage ../development/python-modules/ds4drv { };
