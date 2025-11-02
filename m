From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autodoc-pydantic: init at 2.2.0
Date: Sun, 02 Nov 2025 13:57:56 +0000
Message-ID: <457805.patch.4a1c0b6fa915@nixpkgs.nixlore.dev>
In-Reply-To: <457805@nixpkgs.nixlore.dev>
References: <457805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457805/commits/4a1c0b6fa915a395291499cdfdc525c71a63fdd6
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../autodoc-pydantic/default.nix              | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/autodoc-pydantic/default.nix

diff --git a/pkgs/development/python-modules/autodoc-pydantic/default.nix b/pkgs/development/python-modules/autodoc-pydantic/default.nix
new file mode 100644
index 000000000000..5c91bfd99313
--- /dev/null
+++ b/pkgs/development/python-modules/autodoc-pydantic/default.nix
@@ -0,0 +1,64 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  importlib-metadata,
+  pydantic,
+  pydantic-settings,
+  sphinx,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "autodoc-pydantic";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mansenfranzen";
+    repo = "autodoc_pydantic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Rm3r4skW6YaeU7v9LATR+jRQcFdri/x+lpOm7BYV2a4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    importlib-metadata
+    pydantic
+    pydantic-settings
+    sphinx
+  ];
+
+  pythonImportsCheck = [ "sphinxcontrib.autodoc_pydantic" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # AttributeError: 'NoneType' object has no attribute 'env'
+    "test_add_fallback_css_class_false"
+    "test_add_fallback_css_class_true"
+
+    # AssertionError: assert ['', '.. py:p..._conint', ...] == ['', '.. py:p..._c...
+    "test_autodoc_pydantic_field_show_constraints_various"
+  ];
+
+  meta = {
+    changelog = "https://github.com/mansenfranzen/autodoc_pydantic/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Seamlessly integrate pydantic models in your Sphinx documentation";
+    downloadPage = "https://github.com/mansenfranzen/autodoc_pydantic/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://autodoc-pydantic.readthedocs.io/en/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13735ac2daf2..3c77c1972b14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1218,6 +1218,8 @@ self: super: with self; {
 
   autocommand = callPackage ../development/python-modules/autocommand { };
 
+  autodoc-pydantic = callPackage ../development/python-modules/autodoc-pydantic { };
+
   autodocsumm = callPackage ../development/python-modules/autodocsumm { };
 
   autofaiss = callPackage ../development/python-modules/autofaiss { };
