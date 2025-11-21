From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.sphinx-toolbox: init at 4.0.0
Date: Fri, 21 Nov 2025 18:06:03 +0000
Message-ID: <463822.patch.0706b8a27f16@nixpkgs.nixlore.dev>
In-Reply-To: <463822@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822/commits/0706b8a27f163dbe1cc0bafd560617a48bb9a2d6
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-toolbox/default.nix | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-toolbox/default.nix

diff --git a/pkgs/development/python-modules/sphinx-toolbox/default.nix b/pkgs/development/python-modules/sphinx-toolbox/default.nix
new file mode 100644
index 000000000000..0e7a6a91e2ab
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-toolbox/default.nix
@@ -0,0 +1,69 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  whey,
+  sphinx,
+  apeye,
+  autodocsumm,
+  beautifulsoup4,
+  cachecontrol,
+  dict2css,
+  filelock,
+  html5lib,
+  ruamel-yaml,
+  sphinx-autodoc-typehints,
+  sphinx-jinja2-compat,
+  sphinx-prompt,
+  sphinx-tabs,
+  tabulate,
+  python,
+}:
+buildPythonPackage rec {
+  pname = "sphinx-toolbox";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "sphinx_toolbox";
+    hash = "sha256-SMMUUdsuLYxxwDk55yoZ73vJLKeFCmLbY/x7uDlbZ4U=";
+  };
+
+  patchPhase = ''
+    substituteInPlace \
+      requirements.txt PKG-INFO pyproject.toml \
+      --replace-fail "sphinx-tabs<3.4.7,>=1.2.1" "sphinx-tabs<=3.4.7,>=1.2.1"
+  '';
+
+  build-system = [ whey ];
+
+  dependencies = [
+    sphinx
+    apeye
+    autodocsumm
+    beautifulsoup4
+    cachecontrol
+    dict2css
+    filelock
+    html5lib
+    ruamel-yaml
+    sphinx-autodoc-typehints
+    sphinx-jinja2-compat
+    sphinx-prompt
+    sphinx-tabs
+    tabulate
+  ];
+
+  # Not PEP420 compliant, some variables are imported from within the package.
+  postFixup = ''
+    echo '__version__: str = "${version}"' > $out/${python.sitePackages}/sphinx_toolbox/__init__.py
+  '';
+
+  meta = {
+    description = "Box of handy tools for Sphinx";
+    homepage = "https://github.com/sphinx-toolbox/sphinx-toolbox";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bceb8fef5661..4e391047a997 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17587,6 +17587,8 @@ self: super: with self; {
 
   sphinx-togglebutton = callPackage ../development/python-modules/sphinx-togglebutton { };
 
+  sphinx-toolbox = callPackage ../development/python-modules/sphinx-toolbox { };
+
   sphinx-version-warning = callPackage ../development/python-modules/sphinx-version-warning { };
 
   sphinx-versions = callPackage ../development/python-modules/sphinx-versions { };
