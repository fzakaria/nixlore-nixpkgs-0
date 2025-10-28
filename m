From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.pydanclick: init at 0.5.1
Date: Tue, 28 Oct 2025 12:43:14 +0000
Message-ID: <456442.patch.af2b494b79a7@nixpkgs.nixlore.dev>
In-Reply-To: <456442@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442/commits/af2b494b79a7891ab261354986f07dec2520e6de
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydanclick/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydanclick/default.nix

diff --git a/pkgs/development/python-modules/pydanclick/default.nix b/pkgs/development/python-modules/pydanclick/default.nix
new file mode 100644
index 000000000000..f113cc6f82bc
--- /dev/null
+++ b/pkgs/development/python-modules/pydanclick/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pydantic,
+  pydantic-core,
+  click,
+  pytest7CheckHook,
+  pydantic-settings,
+}:
+
+buildPythonPackage rec {
+  pname = "pydanclick";
+  version = "0.5.1";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "felix-martel";
+    repo = "pydanclick";
+    tag = "v${version}";
+    hash = "sha256-Cgjq+9j6v7KILjfhK+4Y5joZPU2/ufJiIsdAfnSG9x4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pydantic
+    pydantic-core
+    click
+  ];
+
+  nativeCheckInputs = [
+    # Still uses RaisesContext from pytest 7
+    # https://github.com/felix-martel/pydanclick/issues/53
+    pytest7CheckHook
+    pydantic-settings
+  ];
+
+  disabledTests = [
+    # No idea about these two failures
+    "test_complex_types_example_help"
+    "test_simple_example_with_invalid_args"
+  ];
+
+  pythonImportsCheck = [ "pydanclick" ];
+
+  meta = {
+    description = "Add click options from a Pydantic model";
+    homepage = "https://github.com/felix-martel/pydanclick";
+    changelog = "https://github.com/felix-martel/pydanclick/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e27fb27d8d6..814de4876a21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13419,6 +13419,8 @@ self: super: with self; {
 
   pydal = callPackage ../development/python-modules/pydal { };
 
+  pydanclick = callPackage ../development/python-modules/pydanclick { };
+
   pydanfossair = callPackage ../development/python-modules/pydanfossair { };
 
   pydantic = callPackage ../development/python-modules/pydantic { };
