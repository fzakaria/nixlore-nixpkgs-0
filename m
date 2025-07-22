From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysolarmanv5: init at 3.0.6
Date: Tue, 22 Jul 2025 10:55:30 +0000
Message-ID: <427419.patch.65a423451e88@nixpkgs.nixlore.dev>
In-Reply-To: <427419@nixpkgs.nixlore.dev>
References: <427419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427419/commits/65a423451e8831b17578ef20c39fdfeb468159fb
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../python-modules/pysolarmanv5/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysolarmanv5/default.nix

diff --git a/pkgs/development/python-modules/pysolarmanv5/default.nix b/pkgs/development/python-modules/pysolarmanv5/default.nix
new file mode 100644
index 000000000000..b2b5c9a009f7
--- /dev/null
+++ b/pkgs/development/python-modules/pysolarmanv5/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  umodbus,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pysolarmanv5";
+  version = "3.0.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "jmccrohan";
+    repo = "pysolarmanv5";
+    tag = "v${version}";
+    hash = "sha256-ENEXuMQGQ1Jwgpfp2v0T2dveTJoIaVu+DfefQZy8ntE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    umodbus
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pysolarmanv5" ];
+
+  meta = {
+    description = "Python module to interact with Solarman Data Logging Sticks";
+    changelog = "https://github.com/jmccrohan/pysolarmanv5/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/jmccrohan/pysolarmanv5";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ba4d377852a..18a246170ab3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13945,6 +13945,8 @@ self: super: with self; {
 
   pysol-cards = callPackage ../development/python-modules/pysol-cards { };
 
+  pysolarmanv5 = callPackage ../development/python-modules/pysolarmanv5 { };
+
   pysolcast = callPackage ../development/python-modules/pysolcast { };
 
   pysolr = callPackage ../development/python-modules/pysolr { };
