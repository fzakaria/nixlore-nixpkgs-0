From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.compas: init at 2.15.1
Date: Tue, 17 Nov 2026 10:06:04 +0000
Message-ID: <589439.patch.a8302fa3397d@nixpkgs.nixlore.dev>
In-Reply-To: <589439@nixpkgs.nixlore.dev>
References: <589439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589439/commits/a8302fa3397dbb3970ba38d1dbf4b70fd8f05923
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/compas/default.nix         | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/compas/default.nix

diff --git a/pkgs/development/python-modules/compas/default.nix b/pkgs/development/python-modules/compas/default.nix
new file mode 100644
index 000000000000..ccd64674bca1
--- /dev/null
+++ b/pkgs/development/python-modules/compas/default.nix
@@ -0,0 +1,56 @@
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
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  disabledTests = [
+    "test_xml_from_url"
+    "test_open_file_url_image"
+    "test_open_file_url_text"
+  ];
+
+  dependencies = [
+    jsonschema
+    networkx
+    numpy
+    scipy
+    watchdog
+  ];
+
+  meta = {
+    description = "Computational framework for research and collaboration in Architecture, Engineering, Fabrication and Construction.";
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
