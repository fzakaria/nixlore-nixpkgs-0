From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.dask-ml: cleanup, fix
Date: Tue, 01 Sep 2026 06:39:10 +0000
Message-ID: <558699.patch.6d8ee00de20b@nixpkgs.nixlore.dev>
In-Reply-To: <558699@nixpkgs.nixlore.dev>
References: <558699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558699/commits/6d8ee00de20b2aadc4fb392e5ce3b684b440e180
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-ml/default.nix        | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
index 4153970a052e..842cbad62466 100644
--- a/pkgs/development/python-modules/dask-ml/default.nix
+++ b/pkgs/development/python-modules/dask-ml/default.nix
@@ -24,22 +24,24 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dask-ml";
   version = "2025.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask-ml";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DHxx0LFuJmGWYuG/WGHj+a5XHAEekBmlHUUb90rl2IY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'addopts = "-rsx -v --durations=10 --color=yes"' \
-                     'addopts = ["-rsx", "-v", "--durations=10", "--color=yes"]'
+      --replace-fail \
+        'addopts = "-rsx -v --durations=10 --color=yes"' \
+        'addopts = ["-rsx", "-v", "--durations=10", "--color=yes"]'
   '';
 
   build-system = [
@@ -73,6 +75,18 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    # Skipping check check_array_api_input for KMeans because it raised SkipTest:
+    # SCIPY_ARRAY_API is not set: not checking array_api input
+    "-Wignore::sklearn.exceptions.SkipTestWarning"
+
+    # pandas.errors.Pandas4Warning: For backward compatibility, 'str' dtypes are included by select_dtypes when 'object' dtype is specified.
+    # This behavior is deprecated and will be removed in a future version.
+    # Explicitly pass 'str' to `include` to select them, or to `exclude` to remove them and silence this warning.
+    # See https://pandas.pydata.org/docs/user_guide/migration-3-strings.html#string-migration-select-dtypes for details on how to write code that works with pandas 2 and 3.
+    "-Wignore::pandas.errors.Pandas4Warning"
+  ];
+
   disabledTestPaths = [
     # RuntimeError: Attempting to use an asynchronous Client in a synchronous context of `dask.compute`
     # https://github.com/dask/dask-ml/issues/1016
@@ -131,4 +145,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
