From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compas: init at 2.15.1
Date: Tue, 12 May 2026 15:18:46 +0000
Message-ID: <519459.patch.512bc62ad5b4@nixpkgs.nixlore.dev>
In-Reply-To: <519459@nixpkgs.nixlore.dev>
References: <519459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519459/commits/512bc62ad5b463c280b39ac22bde1cf1bd4bb7aa
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/compas/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/compas/default.nix

diff --git a/pkgs/development/python-modules/compas/default.nix b/pkgs/development/python-modules/compas/default.nix
new file mode 100644
index 000000000000..6170d1179d9e
--- /dev/null
+++ b/pkgs/development/python-modules/compas/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  jsonschema,
+  networkx,
+  numpy,
+  scipy,
+  watchdog,
+
+  pytestCheckHook,
+  pytest-mock,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "compas";
+  version = "2.15.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "compas-dev";
+    repo = "compas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HnHD/CZNdRU5v2hTPctBBfVUJ5cEWOw1+4YwtkVAkFw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    jsonschema
+    networkx
+    numpy
+    scipy
+    watchdog
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  disabledTestPaths = [
+    # tests fetching and parsing network resources
+    "tests/compas/files/test_xml.py::test_xml_from_url"
+    "tests/compas/test_iotools.py::test_open_file_url_image"
+    "tests/compas/test_iotools.py::test_open_file_url_text"
+  ];
+
+  meta = {
+    description = "Computational framework for research and collaboration in Architecture, Engineering, Fabrication and Construction";
+    homepage = "https://github.com/compas-dev/compas";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tetov ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40fa449d95c9..55d95080b91c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3128,6 +3128,8 @@ self: super: with self; {
 
   commonregex = callPackage ../development/python-modules/commonregex { };
 
+  compas = callPackage ../development/python-modules/compas { };
+
   compit-inext-api = callPackage ../development/python-modules/compit-inext-api { };
 
   compliance-trestle = callPackage ../development/python-modules/compliance-trestle { };
