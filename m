From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.cuda-bindings: build with cython_3_2
Date: Thu, 22 Oct 2026 11:21:55 +0000
Message-ID: <577289.patch.998f9aada0a2@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/998f9aada0a2ad5723c6d29c166009226c76603c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-bindings/13_4.nix     | 27 +++++--------------
 .../python-modules/cuda-bindings/default.nix  |  5 ++--
 2 files changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/13_4.nix b/pkgs/development/python-modules/cuda-bindings/13_4.nix
index 8218a7919dd9..d6767bfa48ee 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_4.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_4.nix
@@ -20,21 +20,13 @@
       ;
   };
 
-  postPatch =
-    # Remove cuda-pathfinder from build-system requirements
-    ''
-      substituteInPlace pyproject.toml \
-        --replace-fail \
-          '"cuda-pathfinder>=1.5",' \
-          ""
-    ''
-    # Relax cython constraint: https://github.com/NVIDIA/cuda-python/pull/2771
-    + ''
-      substituteInPlace pyproject.toml \
-        --replace-fail \
-          '"cython>=3.2.5,<3.3",' \
-          '"cython>=3.2.5",'
-    '';
+  # Remove cuda-pathfinder from build-system requirements
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"cuda-pathfinder>=1.5",' \
+        ""
+  '';
 
   pythonImportsCheck = [
     "cuda.bindings.cudla"
@@ -43,11 +35,6 @@
   ];
 
   disabledTests = [
-    # Cython 3.3 no longer implicitly converts int to CUarray/cudaArray_t, fixed in the tests by
-    # https://github.com/NVIDIA/cuda-python/pull/2771
-    "test_cudart_eglFrame"
-    "test_eglFrame"
-
     # Requires GPU discovery support not available in the test environment
     "test_discover_gpus"
 
diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index b36ae94ca946..d5053d73870b 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -7,7 +7,7 @@
   addDriverRunpath,
 
   # build-system
-  cython,
+  cython_3_2,
   setuptools,
   setuptools-scm,
   cuda-pathfinder,
@@ -126,7 +126,8 @@ buildPythonPackage (finalAttrs: {
   '';
 
   build-system = [
-    cython
+    # All versions pin cython<3.3
+    cython_3_2
     setuptools
     setuptools-scm
   ]
