From: "Bruno Rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypmml: init at 1.5.8
Date: Mon, 06 Apr 2026 08:41:12 +0000
Message-ID: <507209.patch.0a058a8ee225@nixpkgs.nixlore.dev>
In-Reply-To: <507209@nixpkgs.nixlore.dev>
References: <507209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507209/commits/0a058a8ee225e3745a57ea6214ab2692d7625d04
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypmml/default.nix         | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypmml/default.nix

diff --git a/pkgs/development/python-modules/pypmml/default.nix b/pkgs/development/python-modules/pypmml/default.nix
new file mode 100644
index 000000000000..f57ee27a7086
--- /dev/null
+++ b/pkgs/development/python-modules/pypmml/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  py4j,
+  jpype1,
+  jre_minimal,
+  jdk,
+  numpy,
+  pandas,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.base"
+      "java.logging"
+      "java.net.http"
+      "java.desktop"
+    ];
+    jdk = jdk;
+  };
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "pypmml";
+  version = "1.5.8";
+  pyproject = true;
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchFromGitHub {
+    owner = "autodeployai";
+    repo = "pypmml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PNgwSlYyjOCuvIdqwJ7m62oD8GKF5U94qVMpUyuXRg0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    py4j
+    jpype1
+  ];
+
+  makeWrapperArgs = [
+    "--set JAVA_HOME ${jre}"
+  ];
+
+  preCheck = ''
+    export JAVA_HOME=${jre}
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+    pandas
+    jre
+  ];
+
+  disabledTests = [
+    "test_jpype"
+  ];
+
+  pythonImportsCheck = [ "pypmml" ];
+
+  meta = {
+    description = "Python PMML scoring library, Python API for PMML4S";
+    homepage = "https://github.com/autodeployai/pypmml";
+    changelog = "https://github.com/autodeployai/pypmml/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ b-rodrigues ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f8c149f03c9..405b7c3215a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14589,6 +14589,8 @@ self: super: with self; {
 
   pyplatec = callPackage ../development/python-modules/pyplatec { };
 
+  pypmml = callPackage ../development/python-modules/pypmml { };
+
   pypng = callPackage ../development/python-modules/pypng { };
 
   pypoint = callPackage ../development/python-modules/pypoint { };
