From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.formulas: init at 1.3.4
Date: Thu, 13 Aug 2026 16:56:30 +0000
Message-ID: <552348.patch.3f59e8858f88@nixpkgs.nixlore.dev>
In-Reply-To: <552348@nixpkgs.nixlore.dev>
References: <552348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552348/commits/3f59e8858f88d7074769b936e7bf93b36c05b3e9
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excel formula interpreter and CLI (NGI0 Formulas).

Assisted-by: Grok Build (xAI Grok 4.6)
---
 .../python-modules/formulas/default.nix       | 157 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 159 insertions(+)
 create mode 100644 pkgs/development/python-modules/formulas/default.nix

diff --git a/pkgs/development/python-modules/formulas/default.nix b/pkgs/development/python-modules/formulas/default.nix
new file mode 100644
index 000000000000..9e9fd8db0ebf
--- /dev/null
+++ b/pkgs/development/python-modules/formulas/default.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  gitUpdater,
+  pythonAtLeast,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  bahttext,
+  click,
+  click-log,
+  dictdiffer,
+  ezodf,
+  flask,
+  lxml,
+  numpy,
+  numpy-financial,
+  openpyxl,
+  python-dateutil,
+  regex,
+  schedula,
+  scipy,
+  statsmodels,
+  tqdm,
+
+  # optional-dependencies
+  docutils,
+  graphviz,
+  jinja2,
+  pygments,
+
+  # tests
+  ddt,
+  dill,
+  pytestCheckHook,
+  sphinx,
+  sphinx-click,
+  sphinx-rtd-theme,
+  sphinxcontrib-restbuilder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "formulas";
+  version = "1.3.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vinci1it2000";
+    repo = "formulas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mcHGoXtZtBqZBh68/bsRDz75q1oHCMKoUUVlEsnPdNI=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "linest-aarch64-blas-rounding.patch";
+      url = "https://github.com/vinci1it2000/formulas/commit/2d68e59d1abb10433feefef5c7cdcab378459159.patch";
+      hash = "sha256-5jnE7f2HypuFrP8g9rhWZovNw//T+vbHMfbBXhA4UmE=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bahttext
+    click
+    click-log
+    dictdiffer
+    ezodf
+    flask
+    lxml
+    numpy
+    numpy-financial
+    openpyxl
+    python-dateutil
+    regex
+    schedula
+    scipy
+    statsmodels
+    tqdm
+  ];
+
+  optional-dependencies =
+    let
+      excelDeps = [
+        dictdiffer
+        ezodf
+        lxml
+        openpyxl
+      ];
+    in
+    {
+      excel = excelDeps;
+      plot = [
+        docutils
+        flask
+        graphviz
+        jinja2
+        pygments
+        regex
+      ];
+      cli = excelDeps ++ [
+        click-log
+        flask
+      ];
+    };
+
+  nativeCheckInputs = [
+    ddt
+    dill
+    docutils
+    graphviz
+    jinja2
+    pygments
+    pytestCheckHook
+    sphinx
+    sphinx-click
+    sphinx-rtd-theme
+    sphinxcontrib-restbuilder
+  ];
+
+  # itertools.count is not picklable on 3.14; schedula stores count().__next__
+  # https://github.com/python/cpython/issues/101588
+  postPatch = lib.optionalString (pythonAtLeast "3.14") ''
+    cat > test/conftest.py << 'EOF'
+    import copyreg
+    import itertools
+
+
+    def _reduce_count(_obj):
+        return itertools.count, ()
+
+
+    copyreg.pickle(itertools.count, _reduce_count)
+    EOF
+  '';
+
+  pythonImportsCheck = [ "formulas" ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Parse and compile Excel formulas and workbooks in Python code";
+    homepage = "https://github.com/vinci1it2000/formulas";
+    changelog = "https://github.com/vinci1it2000/formulas/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.eupl11;
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+    mainProgram = "formulas";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6d9e58b44e2..4ffbc9a177a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6400,6 +6400,8 @@ self: super: with self; {
 
   formulaic = callPackage ../development/python-modules/formulaic { };
 
+  formulas = callPackage ../development/python-modules/formulas { };
+
   fortiosapi = callPackage ../development/python-modules/fortiosapi { };
 
   fortune = callPackage ../development/python-modules/fortune { };
