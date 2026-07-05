From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beancount-plugin-tax-uk: init at unstable-2026-07-04
Date: Sun, 05 Jul 2026 09:35:03 +0000
Message-ID: <538628.patch.c835e9fe1c31@nixpkgs.nixlore.dev>
In-Reply-To: <538628@nixpkgs.nixlore.dev>
References: <538628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538628/commits/c835e9fe1c31701f46f836cb8540fa0628ba9043
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beancount-plugin-tax-uk/default.nix       | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/beancount-plugin-tax-uk/default.nix

diff --git a/pkgs/development/python-modules/beancount-plugin-tax-uk/default.nix b/pkgs/development/python-modules/beancount-plugin-tax-uk/default.nix
new file mode 100644
index 000000000000..708fb1428e69
--- /dev/null
+++ b/pkgs/development/python-modules/beancount-plugin-tax-uk/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  beancount,
+  click,
+  fava,
+  openpyxl,
+  pandas,
+  pytest-cov-stub,
+  pytestCheckHook,
+  python,
+  setuptools,
+  setuptools-scm,
+  xlsxwriter,
+}:
+
+buildPythonPackage {
+  pname = "beancount-plugin-tax-uk";
+  version = "0-unstable-2026-07-04";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Evernight";
+    repo = "beancount-plugin-tax-uk";
+    rev = "b94287bab7566e48e710586d15c72ee6cfee503f";
+    hash = "sha256-QygINKvR8kIoFsu4WM/L7JfNENcFJDNZ45Kli4Jdl08=";
+  };
+
+  pythonRemoveDeps = [
+    "dataclasses"
+    "uv"
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    beancount
+    click
+    fava
+    pandas
+    xlsxwriter
+  ];
+
+  nativeCheckInputs = [
+    openpyxl
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  # 'setuptools-scm' doesn't handle unstable-* versions
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.0.1";
+
+  postInstall = ''
+    cp src/beancount_plugin_tax_uk/UKTaxPlugin.js $out/${python.sitePackages}/beancount_plugin_tax_uk/
+    cp -r src/beancount_plugin_tax_uk/templates $out/${python.sitePackages}/beancount_plugin_tax_uk/
+  '';
+
+  pythonImportsCheck = [ "beancount_plugin_tax_uk" ];
+
+  meta = {
+    homepage = "https://github.com/Evernight/beancount-plugin-tax-uk";
+    description = "Beancount plugin for generating informational UK tax report";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98196d6c474f..780c9505ead6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2010,6 +2010,8 @@ self: super: with self; {
 
   beancount-periodic = callPackage ../development/python-modules/beancount-periodic { };
 
+  beancount-plugin-tax-uk = callPackage ../development/python-modules/beancount-plugin-tax-uk { };
+
   beancount-plugin-utils = callPackage ../development/python-modules/beancount-plugin-utils { };
 
   beancount_2 = callPackage ../development/python-modules/beancount/2.nix { };
