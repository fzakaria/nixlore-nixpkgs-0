From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quantconnect-stubs: init at 18228
Date: Wed, 04 Nov 2026 00:04:25 +0000
Message-ID: <582903.patch.d227af1165ee@nixpkgs.nixlore.dev>
In-Reply-To: <582903@nixpkgs.nixlore.dev>
References: <582903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582903/commits/d227af1165ee07f3022fc921401b96e15eeb113e
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../quantconnect-stubs/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/quantconnect-stubs/default.nix

diff --git a/pkgs/development/python-modules/quantconnect-stubs/default.nix b/pkgs/development/python-modules/quantconnect-stubs/default.nix
new file mode 100644
index 000000000000..5cd452733c0d
--- /dev/null
+++ b/pkgs/development/python-modules/quantconnect-stubs/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  matplotlib,
+  pandas,
+  python,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "quantconnect-stubs";
+  version = "18228";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "quantconnect_stubs";
+    inherit (finalAttrs) version;
+    hash = "sha256-porOS6ff7FyncTiJ7QXFb6w84vDqKq+zgRdFR+psNq4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    matplotlib
+    pandas
+  ];
+
+  # The stubs are `.pyi` files and the `__init__.py` modules are only importable
+  # with pythonnet, so check that they were installed instead of importing them.
+  postInstallCheck = ''
+    test -f $out/${python.sitePackages}/AlgorithmImports/__init__.pyi
+    test -f $out/${python.sitePackages}/QuantConnect/Algorithm/__init__.pyi
+  '';
+
+  meta = {
+    description = "Type stubs for QuantConnect's LEAN engine";
+    homepage = "https://github.com/QuantConnect/quantconnect-stubs-generator";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa03991a627b..7aaebc67a9b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17932,6 +17932,8 @@ self: super: with self; {
 
   quango = callPackage ../development/python-modules/quango { };
 
+  quantconnect-stubs = callPackage ../development/python-modules/quantconnect-stubs { };
+
   quantile-forest = callPackage ../development/python-modules/quantile-forest { };
 
   quantile-python = callPackage ../development/python-modules/quantile-python { };
