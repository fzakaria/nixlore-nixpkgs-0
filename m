From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] fixup! python3Packages.sphinx-gallery: 0.21.0 -> 0.22.1
Date: Sat, 05 Dec 2026 10:00:56 +0000
Message-ID: <597870.patch.13f85dc0daf7@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/13f85dc0daf76d27463105a1d91d649771a26801
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-gallery/default.nix | 76 ++++++++++++++++++-
 1 file changed, 72 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-gallery/default.nix b/pkgs/development/python-modules/sphinx-gallery/default.nix
index c393c33c2583..48ad8a988381 100644
--- a/pkgs/development/python-modules/sphinx-gallery/default.nix
+++ b/pkgs/development/python-modules/sphinx-gallery/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkgs,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -32,12 +33,15 @@
   sphinx-design,
   sphinxcontrib-video,
   statsmodels,
+  threadpoolctl,
+  ty,
   types-docutils,
   types-pillow,
   memory-profiler,
 
   # tests
   ffmpeg,
+  jupyterlite-app,
   pytestCheckHook,
 }:
 
@@ -76,7 +80,6 @@ buildPythonPackage (finalAttrs: {
       jupyterlite-sphinx
       lxml
       matplotlib
-      mypy
       numpy
       packaging
       plotly
@@ -86,7 +89,10 @@ buildPythonPackage (finalAttrs: {
       pytest-xdist
       seaborn
       sphinx-design
+      sphinxcontrib-video
       statsmodels
+      threadpoolctl
+      ty
       types-docutils
       types-pillow
       #types-pygments
@@ -99,6 +105,7 @@ buildPythonPackage (finalAttrs: {
     ];
     recommender = [
       numpy
+      threadpoolctl
     ];
     show-api-usage = [
       graphviz
@@ -110,15 +117,76 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     ffmpeg
+    pkgs.graphviz
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.dev
-  ++ finalAttrs.passthru.optional-dependencies.animations;
+  ++ finalAttrs.passthru.optional-dependencies.show-api-usage;
+
+  preCheck = ''
+    unset SOURCE_DATE_EPOCH
+    export JUPYTERLITE_APP_ARCHIVE="${jupyterlite-app}/share/jupyter/lite/jupyterlite-app-${jupyterlite-app.version}.tgz"
+
+    python - << 'EOF'
+    import zlib
+    from pathlib import Path
+
+    def make_inv(path, project, entries):
+        header = f"# Sphinx inventory version 2\n# Project: {project}\n# Version: 1.0\n# The remainder of this file is compressed using zlib.\n".encode()
+        body = "\n".join(f"{name} {role} 1 {uri} -" for name, role, uri in entries).encode()
+        Path(path).write_bytes(header + zlib.compress(body))
+
+    inv_dir = Path("sphinx_gallery/tests/tinybuild/doc/_inv")
+    inv_dir.mkdir(exist_ok=True)
+    make_inv(inv_dir / "python.inv", "Python", [
+        ("list", "py:class", "library/stdtypes.html#list"),
+        ("warnings.warn", "py:function", "library/warnings.html#warnings.warn"),
+        ("itertools.compress", "py:function", "library/itertools.html#itertools.compress"),
+        ("pathlib.Path", "py:class", "library/pathlib.html#pathlib.Path"),
+        ("pathlib.PurePosixPath", "py:class", "library/pathlib.html#pathlib.PurePosixPath"),
+        ("os.PathLike", "py:class", "library/os.html#os.PathLike"),
+        ("ast.Module", "py:class", "library/ast.html#ast.Module"),
+        ("sorted", "py:func", "library/functions.html#sorted"),
+        ("generator", "std:term", "glossary.html#term-generator"),
+    ])
+    make_inv(inv_dir / "numpy.inv", "NumPy", [
+        ("numpy", "py:module", "reference/index.html#module-numpy"),
+        ("numpy.arange", "py:function", "reference/generated/numpy.arange.html#numpy.arange"),
+        ("numpy.ndarray", "py:class", "reference/generated/numpy.ndarray.html#numpy.ndarray"),
+        ("numpy.sin", "py:data", "reference/generated/numpy.sin.html#numpy.sin"),
+        ("numpy.linspace", "py:function", "reference/generated/numpy.linspace.html#numpy.linspace"),
+        ("numpy.random.RandomState", "py:class", "reference/random/legacy.html#numpy.random.RandomState"),
+    ])
+    make_inv(inv_dir / "matplotlib.inv", "Matplotlib", [
+        ("matplotlib.colors", "py:module", "api/colors_api.html#module-matplotlib.colors"),
+        ("matplotlib.colors.is_color_like", "py:function", "api/_as_gen/matplotlib.colors.is_color_like.html#matplotlib.colors.is_color_like"),
+        ("matplotlib.pyplot", "py:module", "api/pyplot_summary.html#module-matplotlib.pyplot"),
+        ("matplotlib.pyplot.plot", "py:function", "api/_as_gen/matplotlib.pyplot.plot.html#matplotlib.pyplot.plot"),
+        ("matplotlib.pyplot.figure", "py:function", "api/_as_gen/matplotlib.pyplot.figure.html#matplotlib.pyplot.figure"),
+        ("matplotlib.figure.Figure.tight_layout", "py:method", "api/_as_gen/matplotlib.figure.Figure.tight_layout.html#matplotlib.figure.Figure.tight_layout"),
+        ("matplotlib.figure.Figure.savefig", "py:method", "api/_as_gen/matplotlib.figure.Figure.savefig.html#matplotlib.figure.Figure.savefig"),
+        ("matplotlib.axes.Axes.plot", "py:method", "api/_as_gen/matplotlib.axes.Axes.plot.html#matplotlib.axes.Axes.plot"),
+        ("matplotlib.figure.Figure", "py:class", "api/_as_gen/matplotlib.figure.Figure.html#matplotlib.figure.Figure"),
+        ("matplotlib.RcParams", "py:class", "api/matplotlib_configuration_api.html#matplotlib.RcParams"),
+        ("mpl_toolkits.mplot3d.axes3d.Axes3D.plot", "py:method", "api/_as_gen/mpl_toolkits.mplot3d.axes3d.Axes3D.plot.html#mpl_toolkits.mplot3d.axes3d.Axes3D.plot"),
+    ])
+    make_inv(inv_dir / "joblib.inv", "joblib", [
+        ("joblib.Parallel", "py:class", "generated/joblib.Parallel.html#joblib.Parallel"),
+    ])
+    EOF
+
+    cat >> sphinx_gallery/tests/tinybuild/doc/conf.py << 'EOF'
+    intersphinx_mapping = {
+        "python": ("https://python.org", "_inv/python.inv"),
+        "numpy": ("https://numpy.org", "_inv/numpy.inv"),
+        "matplotlib": ("https://matplotlib.org", "_inv/matplotlib.inv"),
+        "joblib": ("https://readthedocs.io", "_inv/joblib.inv"),
+    }
+    EOF
+  '';
 
   # TODO:
   disabledTests = [
-    # requires the sphinxcontrib.video package
-    "test_dummy_image"
     # urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
     "test_embed_code_links_get_data"
   ];
