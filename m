From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] fixup! python3Packages.sphinx-gallery: 0.21.0 -> 0.22.1
Date: Sat, 05 Dec 2026 10:01:04 +0000
Message-ID: <597870.patch.7c8cc6cc6528@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/7c8cc6cc6528ede5ebd70faa9be10ae54ba01ea3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-gallery/default.nix | 79 ++++++++++---------
 1 file changed, 42 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-gallery/default.nix b/pkgs/development/python-modules/sphinx-gallery/default.nix
index 2de514270940..5084ca1042d7 100644
--- a/pkgs/development/python-modules/sphinx-gallery/default.nix
+++ b/pkgs/development/python-modules/sphinx-gallery/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  pkgs,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -21,7 +20,6 @@
   jupyterlite-sphinx,
   lxml,
   matplotlib,
-  mypy,
   numpy,
   packaging,
   plotly,
@@ -35,16 +33,14 @@
   statsmodels,
   threadpoolctl,
   ty,
-  types-docutils,
-  types-pillow,
   memory-profiler,
 
   # tests
   ffmpeg,
+  graphviz-nox,
   optipng,
   pypandoc,
   jupyterlite-app,
-  python,
   writableTmpDirAsHomeHook,
   pytestCheckHook,
 }:
@@ -97,9 +93,6 @@ buildPythonPackage (finalAttrs: {
       statsmodels
       threadpoolctl
       ty
-      types-docutils
-      types-pillow
-      #types-pygments
     ];
     jupyterlite = [
       jupyterlite-sphinx
@@ -120,56 +113,68 @@ buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
+    # optipng converts low-color thumbnails (like broken_example.png) to palette mode ("P")
     substituteInPlace sphinx_gallery/tests/test_full.py --replace-fail \
       'thumbnail = np.asarray(Image.open(thumb_fname))' \
-      'thumbnail = np.asarray(Image.open(thumb_fname).convert("RGB"))'
+      'thumbnail = np.asarray(Image.open(thumb_fname).convert("RGBA"))'
   '';
 
   nativeCheckInputs = [
     ffmpeg
-    pkgs.graphviz
+    graphviz-nox
     optipng
     pypandoc
     pytestCheckHook
     writableTmpDirAsHomeHook
   ]
-  ++ finalAttrs.passthru.optional-dependencies.dev
-  ++ finalAttrs.passthru.optional-dependencies.show-api-usage;
+  ++ finalAttrs.passthru.optional-dependencies.dev;
 
   preCheck = ''
+    # Otherwise write_computation_times defaults to false and test_timings/test_rebuild fail
     unset SOURCE_DATE_EPOCH
     export JUPYTERLITE_APP_ARCHIVE="${jupyterlite-app}/share/jupyter/lite/jupyterlite-app-${jupyterlite-app.version}.tgz"
 
-    # Generate offline Intersphinx objects.inv from installed packages
-    mkdir -p "$TMPDIR/inv"
-    cat > "$TMPDIR/inv/conf.py" << 'EOF'
-    extensions = ["sphinx.ext.autodoc", "sphinx.ext.autosummary"]
-    autosummary_generate = True
-    autosummary_imported_members = True
-    autodoc_default_options = {"members": True, "undoc-members": True}
+    # Provide a minimal offline Intersphinx inventory for tinybuild tests
+    python - << 'EOF'
+    import os, zlib
+    from pathlib import Path
+    entries = """
+    list py:class 1 library/stdtypes.html#$ -
+    warnings.warn py:function 1 library/warnings.html#$ -
+    itertools.compress py:function 1 library/itertools.html#$ -
+    pathlib.Path py:class 1 library/pathlib.html#$ -
+    pathlib.PurePosixPath py:class 1 library/pathlib.html#$ -
+    os.PathLike py:class 1 library/os.html#$ -
+    ast.Module py:class 1 library/ast.html#$ -
+    sorted py:function 1 library/functions.html#$ -
+    generator std:term 1 glossary.html#term-generator -
+    numpy py:module 1 reference/index.html#module-$ -
+    numpy.arange py:function 1 reference/generated/numpy.arange.html#$ -
+    numpy.ndarray py:class 1 reference/generated/numpy.ndarray.html#$ -
+    numpy.sin py:data 1 reference/generated/numpy.sin.html#$ -
+    numpy.linspace py:function 1 reference/generated/numpy.linspace.html#$ -
+    numpy.random.RandomState py:class 1 reference/random/legacy.html#$ -
+    matplotlib.colors py:module 1 api/colors_api.html#module-$ -
+    matplotlib.colors.is_color_like py:function 1 api/_as_gen/matplotlib.colors.is_color_like.html#$ -
+    matplotlib.pyplot py:module 1 api/pyplot_summary.html#module-$ -
+    matplotlib.pyplot.plot py:function 1 api/_as_gen/matplotlib.pyplot.plot.html#$ -
+    matplotlib.pyplot.figure py:function 1 api/_as_gen/matplotlib.pyplot.figure.html#$ -
+    matplotlib.figure.Figure py:class 1 api/_as_gen/matplotlib.figure.Figure.html#$ -
+    matplotlib.figure.Figure.tight_layout py:method 1 api/_as_gen/matplotlib.figure.Figure.tight_layout.html#$ -
+    matplotlib.figure.Figure.savefig py:method 1 api/_as_gen/matplotlib.figure.Figure.savefig.html#$ -
+    matplotlib.axes.Axes.plot py:method 1 api/_as_gen/matplotlib.axes.Axes.plot.html#$ -
+    matplotlib.RcParams py:class 1 api/matplotlib_configuration_api.html#$ -
+    mpl_toolkits.mplot3d.axes3d.Axes3D.plot py:method 1 api/_as_gen/mpl_toolkits.mplot3d.axes3d.Axes3D.plot.html#$ -
+    joblib.Parallel py:class 1 generated/joblib.Parallel.html#$ -
+    """.strip()
+    header = b"# Sphinx inventory version 2\n# Project: x\n# Version: 1\n# The remainder of this file is compressed using zlib.\n"
+    Path(os.environ["TMPDIR"], "objects.inv").write_bytes(header + zlib.compress(entries.encode()))
     EOF
-    python - << 'EOF' > "$TMPDIR/inv/index.rst"
-    import importlib, pkgutil
-    print(".. autosummary::\n   :toctree: gen\n")
-    for top in ("numpy", "matplotlib", "joblib", "warnings", "itertools", "builtins"):
-        mod = importlib.import_module(top)
-        print(f"   {top}")
-        for _, name, _ in pkgutil.walk_packages(getattr(mod, "__path__", []), f"{top}.", onerror=lambda _: None):
-            if "._" not in name and ".tests" not in name:
-                print(f"   {name}")
-    EOF
-    sphinx-build -Q -b html "$TMPDIR/inv" "$TMPDIR/inv/_build" || true
 
     substituteInPlace sphinx_gallery/tests/tinybuild/doc/conf.py \
-      --replace-fail ", None)" ", \"$TMPDIR/inv/_build/objects.inv\")"
+      --replace-fail ", None)" ", \"$TMPDIR/objects.inv\")"
   '';
 
-  # TODO:
-  disabledTests = [
-    # urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
-    "test_embed_code_links_get_data"
-  ];
-
   pythonImportsCheck = [
     "sphinx_gallery"
   ];
