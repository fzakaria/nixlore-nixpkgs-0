From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.esp-idf-size: init at 1.7.1
Date: Wed, 20 Aug 2025 15:01:11 +0000
Message-ID: <435292.patch.d6febe133b10@nixpkgs.nixlore.dev>
In-Reply-To: <435292@nixpkgs.nixlore.dev>
References: <435292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435292/commits/d6febe133b10d5157e1773a9f5612c8ea48699f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/esp-idf-size/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/esp-idf-size/default.nix

diff --git a/pkgs/development/python-modules/esp-idf-size/default.nix b/pkgs/development/python-modules/esp-idf-size/default.nix
new file mode 100644
index 000000000000..71b492d97f74
--- /dev/null
+++ b/pkgs/development/python-modules/esp-idf-size/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  pyyaml,
+  rich,
+
+  # tests
+  esptool,
+  jsonschema,
+  pytestCheckHook,
+  distutils,
+}:
+
+buildPythonPackage rec {
+  pname = "esp-idf-size";
+  version = "1.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esp-idf-size";
+    tag = "v${version}";
+    hash = "sha256-dgvmrwnaipudKyNJ/xFAwvfjGmtDRnFbXxI2VuC/SKo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyyaml
+    rich
+  ];
+
+  doCheck = false; # requires ESP-IDF
+
+  nativeCheckInputs = [
+    distutils
+    esptool
+    jsonschema
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "esp_idf_size"
+  ];
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/espressif/esp-idf-size";
+    changelog = "https://github.com/espressif/esp-idf-size/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index afb3dbb3fda4..aafdab065454 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4739,6 +4739,8 @@ self: super: with self; {
 
   esig = callPackage ../development/python-modules/esig { };
 
+  esp-idf-size = callPackage ../development/python-modules/esp-idf-size { };
+
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
 
   esper = callPackage ../development/python-modules/esper { };
