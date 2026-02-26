From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plotly: fix pytest 9 collection and numpy2 test failures
Date: Thu, 26 Feb 2026 17:39:47 +0000
Message-ID: <494436.patch.c21a96154430@nixpkgs.nixlore.dev>
In-Reply-To: <494436@nixpkgs.nixlore.dev>
References: <494436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494436/commits/c21a96154430c6a576fb999d729b42fbf0471340
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plotly/default.nix           | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 9dd75f482830..1df696f228d0 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -52,6 +52,19 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail '"hatch", ' "" \
       --replace-fail "jupyter_packaging~=0.10.0" jupyter_packaging
+
+    # pytest 9 removed the legacy `path` (py.path.local) hook parameter;
+    # rename to `collection_path` (pathlib.Path) which works the same way
+    # since the function already calls str() on it.
+    substituteInPlace plotly/conftest.py \
+      --replace-fail "def pytest_ignore_collect(path):" \
+                     "def pytest_ignore_collect(collection_path):" \
+      --replace-fail "os.path.basename(str(path))" \
+                     "os.path.basename(str(collection_path))" \
+      --replace-fail 'or "plotly/plotly/plotly/__init__.py" in str(path)' \
+                     'or "plotly/plotly/plotly/__init__.py" in str(collection_path)' \
+      --replace-fail 'or "plotly/api/utils.py" in str(path)' \
+                     'or "plotly/api/utils.py" in str(collection_path)'
   '';
 
   env.SKIP_NPM = true;
@@ -104,6 +117,10 @@ buildPythonPackage rec {
     "test_acceptance_named"
     # AssertionError: assert '' == 'browser'
     "test_default_renderer"
+    # numpy 2 removed np.in1d and the `interpolation` kwarg from percentile
+    "test_violin_fig"
+    "test_custom_data_scatter"
+    "test_sunburst_treemap_with_path_color"
   ];
 
   __darwinAllowLocalNetworking = true;
