From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.quartodoc: init at 0.11.1
Date: Tue, 17 Nov 2026 16:59:04 +0000
Message-ID: <589580.patch.9aa3891e475f@nixpkgs.nixlore.dev>
In-Reply-To: <589580@nixpkgs.nixlore.dev>
References: <589580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589580/commits/9aa3891e475fae0e36a23f1d3bd6c3142f9b9c51
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate Python API documentation with Quarto.

https://github.com/machow/quartodoc/releases/tag/v0.11.1

Assisted-by: Freebuff (Muse Spark 1.3)
---
 .../python-modules/quartodoc/default.nix      | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/quartodoc/default.nix

diff --git a/pkgs/development/python-modules/quartodoc/default.nix b/pkgs/development/python-modules/quartodoc/default.nix
new file mode 100644
index 000000000000..e25206b6095e
--- /dev/null
+++ b/pkgs/development/python-modules/quartodoc/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  black,
+  buildPythonPackage,
+  click,
+  fetchPypi,
+  griffe,
+  importlib-metadata,
+  importlib-resources,
+  plum-dispatch,
+  pydantic,
+  pythonOlder,
+  pyyaml,
+  requests,
+  setuptools,
+  setuptools-scm,
+  sphobjinv,
+  syrupy,
+  tabulate,
+  typing-extensions,
+  watchdog,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "quartodoc";
+  version = "0.11.1";
+  pyproject = true;
+
+  # On python < 3.10 upstream requires plum-dispatch < 2, which is not in nixpkgs.
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-wSFibho2OS0WhjHzPE0+f9SNGF3heIWfjq+9oU+/6S8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    black
+    click
+    griffe
+    importlib-metadata
+    importlib-resources
+    plum-dispatch
+    pydantic
+    pyyaml
+    requests
+    sphobjinv
+    tabulate
+    typing-extensions
+    watchdog
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "quartodoc" ];
+
+  meta = {
+    description = "Generate API documentation with Quarto";
+    homepage = "https://machow.github.io/quartodoc";
+    changelog = "https://github.com/machow/quartodoc/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ b-rodrigues ];
+    mainProgram = "quartodoc";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e613cb4aa0aa..406706799dac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18061,6 +18061,8 @@ self: super: with self; {
 
   quart-trio = callPackage ../development/python-modules/quart-trio { };
 
+  quartodoc = callPackage ../development/python-modules/quartodoc { };
+
   qudida = callPackage ../development/python-modules/qudida { };
 
   querystring-parser = callPackage ../development/python-modules/querystring-parser { };
