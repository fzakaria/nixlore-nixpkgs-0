From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.fhir-resources: init at 8.1.0
Date: Tue, 02 Sep 2025 16:04:59 +0000
Message-ID: <439609.patch.4564f77464a9@nixpkgs.nixlore.dev>
In-Reply-To: <439609@nixpkgs.nixlore.dev>
References: <439609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439609/commits/4564f77464a9aa0e9be0ddbd391751a55854341a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fhir-resources/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/fhir-resources/default.nix

diff --git a/pkgs/development/python-modules/fhir-resources/default.nix b/pkgs/development/python-modules/fhir-resources/default.nix
new file mode 100644
index 000000000000..e413ae23d03f
--- /dev/null
+++ b/pkgs/development/python-modules/fhir-resources/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  lxml,
+  pytestCheckHook,
+  fhir-core,
+  pydantic,
+  requests,
+  unixtools,
+}:
+
+buildPythonPackage rec {
+  pname = "fhir-resources";
+  version = "8.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nazrulworld";
+    repo = "fhir.resources";
+    tag = version;
+    hash = "sha256-KKE08BKf8E95y9Wq+21V64dmFv8oL8PwZYBO5oo0fWk=";
+  };
+
+  # pytest-runner was removed from Nixpkgs:
+  postPatch = ''
+    substituteInPlace setup.py --replace-fail '["pytest-runner"]' '[]'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydantic
+    fhir-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    lxml
+    requests
+    unixtools.ping
+  ];
+
+  # test directories have their own conftest.py files,
+  # so cannot be tested from root directory as per .travis.yml;
+  # also, tests in fhir/resources/*/tests/* try to access internet
+  preCheck = ''cd tests'';
+
+  pythonImportsCheck = [ "fhir.resources" ];
+
+  meta = {
+    description = "Tools and classes to create and manipulate FHIR Resources";
+    homepage = "https://github.com/nazrulworld/fhir.resources";
+    changelog = "https://github.com/nazrulworld/fhir.resources/blob/main/HISTORY.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6e261f9bf9f..c22fb8e143e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5097,6 +5097,8 @@ self: super: with self; {
 
   fhir-py = callPackage ../development/python-modules/fhir-py { };
 
+  fhir-resources = callPackage ../development/python-modules/fhir-resources { };
+
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
 
   fickling = callPackage ../development/python-modules/fickling { };
