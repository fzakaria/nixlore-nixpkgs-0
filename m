From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.inventree: init at 0.21.1
Date: Fri, 30 Jan 2026 22:04:19 +0000
Message-ID: <485482.patch.b7f4508f53a8@nixpkgs.nixlore.dev>
In-Reply-To: <485482@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482/commits/b7f4508f53a84024aad4fbd47d427c25be6650c1
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inventree/default.nix      | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/inventree/default.nix

diff --git a/pkgs/development/python-modules/inventree/default.nix b/pkgs/development/python-modules/inventree/default.nix
new file mode 100644
index 000000000000..abe0eb3edca0
--- /dev/null
+++ b/pkgs/development/python-modules/inventree/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  coveralls,
+  invoke,
+  pillow,
+  requests,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "inventree";
+  version = "0.21.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "inventree";
+    repo = "inventree-python";
+    tag = finalAttrs.version;
+    hash = "sha256-n/iJ2/xFxwRFbZKjcrbWMnx2lp7ITJsyHDLcCtdmEDI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    coveralls
+    invoke
+    pillow
+    requests
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pytestImportsCheck = [ "inventree" ];
+
+  disabledTests = [
+    # Disable tests requiring dev server
+    "file_download"
+    "timeout"
+    "details"
+    "token"
+    "create_stuff"
+    "add_result"
+    "add_template"
+    "get_widget"
+  ];
+
+  disabledTestPaths = [
+    # Disable tests requiring dev server
+    "test/test_base.py"
+    "test/test_build.py"
+    "test/test_company.py"
+    "test/test_currency.py"
+    "test/test_internal_price.py"
+    "test/test_label.py"
+    "test/test_order.py"
+    "test/test_part.py"
+    "test/test_plugin.py"
+    "test/test_project_codes.py"
+    "test/test_report.py"
+    "test/test_stock.py"
+  ];
+
+  meta = {
+    description = "Python library for communication with inventree via API";
+    homepage = "https://github.com/inventree/inventree-python/";
+    changelog = "https://github.com/inventree/inventree-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gigahawk
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7a7653893cc..e45d8406ace5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7673,6 +7673,8 @@ self: super: with self; {
 
   into-dbus-python = callPackage ../development/python-modules/into-dbus-python { };
 
+  inventree = callPackage ../development/python-modules/inventree { };
+
   invisible-watermark = callPackage ../development/python-modules/invisible-watermark { };
 
   invocations = callPackage ../development/python-modules/invocations { };
