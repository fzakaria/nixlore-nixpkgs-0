From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.fhir-core: init at 1.1.4
Date: Tue, 02 Sep 2025 16:04:58 +0000
Message-ID: <439609.patch.66ff9bec2764@nixpkgs.nixlore.dev>
In-Reply-To: <439609@nixpkgs.nixlore.dev>
References: <439609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439609/commits/66ff9bec27641c69f17a7114554ef2aa909c26a3
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fhir-core/default.nix      | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/fhir-core/default.nix

diff --git a/pkgs/development/python-modules/fhir-core/default.nix b/pkgs/development/python-modules/fhir-core/default.nix
new file mode 100644
index 000000000000..535fafeedc62
--- /dev/null
+++ b/pkgs/development/python-modules/fhir-core/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pydantic,
+  pyyaml,
+  setuptools,
+  pytestCheckHook,
+  lxml,
+}:
+
+buildPythonPackage rec {
+  pname = "fhir-core";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nazrulworld";
+    repo = "fhir-core";
+    tag = version;
+    hash = "sha256-5FA/G68O5d1ebGE3xJ0ThN6CNTwh2AA44NuOkW2Z4lA=";
+  };
+
+  # pytest-runner was removed from Nixpkgs
+  postPatch = ''
+    substituteInPlace setup.py --replace-fail '["pytest-runner"]' '[]'
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pydantic
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    lxml
+  ];
+
+  pythonImportsCheck = [
+    "fhir_core"
+  ];
+
+  meta = {
+    description = "Core library for FHIR using Pydantic";
+    homepage = "https://github.com/nazrulworld/fhir-core";
+    changelog = "https://github.com/nazrulworld/fhir-core/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e62087f6281..b6e261f9bf9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5093,6 +5093,8 @@ self: super: with self; {
 
   ffmpy = callPackage ../development/python-modules/ffmpy { };
 
+  fhir-core = callPackage ../development/python-modules/fhir-core { };
+
   fhir-py = callPackage ../development/python-modules/fhir-py { };
 
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
