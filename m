From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3.pkgs.numba: support Numpy 2.4
Date: Fri, 06 Feb 2026 16:13:25 +0000
Message-ID: <487673.patch.0407c675c93a@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/0407c675c93a6f45e239866099d0a9682be38a23
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          | 21 +++++++++++++-
 .../python-modules/numba/numpy2.4.patch       | 28 +++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/numba/numpy2.4.patch

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 57adb9fd39b0..506f0e10dfd6 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildPythonPackage,
   replaceVars,
+  fetchpatch,
 
   # nativeBuildInputs
   setuptools,
@@ -83,7 +84,25 @@ buildPythonPackage (finalAttrs: {
     llvmlite
   ];
 
-  patches = lib.optionals cudaSupport [
+  patches = [
+    # Support Numpy 2.4, see:
+    #
+    # - https://github.com/numba/numba/pull/10393
+    # - https://github.com/numba/numba/issues/10263
+    (fetchpatch {
+      url = "https://github.com/numba/numba/commit/7ec267efb80d87f0652c00535e8843f35d006f20.patch";
+      hash = "sha256-oAOZa2/m2qs8CeX13/0lmRTg/lQj5aDIaaQeDeLAghc=";
+      excludes = [
+        "azure-pipelines.yml"
+        "buildscripts/azure/azure-windows.yml"
+      ];
+    })
+    # The above doesn't fix the source's build and run time checks of Numpy's
+    # version, it only fixes the tests and API. Upstream puts these checks only
+    # in release tarballs, and hence the patch has to be vendored.
+    ./numpy2.4.patch
+  ]
+  ++ lib.optionals cudaSupport [
     (replaceVars ./cuda_path.patch {
       cuda_toolkit_path = cudatoolkit;
       cuda_toolkit_lib_path = lib.getLib cudatoolkit;
diff --git a/pkgs/development/python-modules/numba/numpy2.4.patch b/pkgs/development/python-modules/numba/numpy2.4.patch
new file mode 100644
index 000000000000..37fd13bd9582
--- /dev/null
+++ b/pkgs/development/python-modules/numba/numpy2.4.patch
@@ -0,0 +1,28 @@
+diff --git a/numba/__init__.py b/numba/__init__.py
+index 33f752018..7d3b3ae8d 100644
+--- a/numba/__init__.py
++++ b/numba/__init__.py
+@@ -39,8 +39,8 @@ def _ensure_critical_deps():
+                f"{numpy_version[0]}.{numpy_version[1]}.")
+         raise ImportError(msg)
+ 
+-    if numpy_version > (2, 3):
+-        msg = (f"Numba needs NumPy 2.3 or less. Got NumPy "
++    if numpy_version > (2, 4):
++        msg = (f"Numba needs NumPy 2.4 or less. Got NumPy "
+                 f"{numpy_version[0]}.{numpy_version[1]}.")
+         raise ImportError(msg)
+
+diff --git a/setup.py b/setup.py
+index 9eaa191cb..a5febef1e 100644
+--- a/setup.py
++++ b/setup.py
+@@ -23,7 +23,7 @@ min_python_version = "3.10"
+ max_python_version = "3.15"  # exclusive
+ min_numpy_build_version = "2.0.0rc1"
+ min_numpy_run_version = "1.22"
+-max_numpy_run_version = "2.4"
++max_numpy_run_version = "2.5"
+ min_llvmlite_version = "0.46.0dev0"
+ max_llvmlite_version = "0.47"
+
