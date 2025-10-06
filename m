From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.sasdata: init at 0.11.0
Date: Mon, 06 Oct 2025 10:24:16 +0000
Message-ID: <449089.patch.8dec332cd96a@nixpkgs.nixlore.dev>
In-Reply-To: <449089@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089/commits/8dec332cd96adfdb4abebbe6eae2169e305e0a99
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sasdata/default.nix        | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/sasdata/default.nix

diff --git a/pkgs/development/python-modules/sasdata/default.nix b/pkgs/development/python-modules/sasdata/default.nix
new file mode 100644
index 000000000000..1a358248db4e
--- /dev/null
+++ b/pkgs/development/python-modules/sasdata/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  hatch-requirements-txt,
+  hatch-sphinx,
+  hatch-vcs,
+  h5py,
+  lxml,
+  numpy,
+  columnize,
+  pytestCheckHook,
+}:
+
+let
+  pname = "sasdata";
+  version = "0.11.0";
+in
+buildPythonPackage {
+  inherit pname version;
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HIqEFN0Y+A4C6oF8NcI1puBt4SmyoNoAFobHQcYepnI=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-requirements-txt
+    hatch-sphinx
+    hatch-vcs
+    h5py
+    lxml
+    numpy
+  ];
+
+  dependencies = [ columnize ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # need network
+  disabledTestPaths = [
+    "test/sasdataloader/utest_extension_registry.py::ExtensionRegistryTests::test_compare_remote_file_to_local"
+    "test/sasdataloader/utest_sesans.py::sesans_reader::test_full_load"
+  ];
+
+  pythonImportsCheck = [ "sasdata" ];
+
+  meta = {
+    description = "Package for loading and handling SAS data";
+    homepage = "https://github.com/SasView/sasdata";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kyehn ];
+  };
+}
