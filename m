From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.triton: 3.3.1 -> 3.4.0
Date: Fri, 08 Aug 2025 16:52:06 +0000
Message-ID: <432046.patch.78a46c005114@nixpkgs.nixlore.dev>
In-Reply-To: <432046@nixpkgs.nixlore.dev>
References: <432046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432046/commits/78a46c0051144802961ac5bbbb4804a19fa513ee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/triton-lang/triton/compare/v3.3.1...v3.4.0
---
 .../0003-nvidia-cudart-a-systempath.patch     | 29 +++-------
 .../0004-nvidia-allow-static-ptxas-path.patch | 27 +++++----
 .../python-modules/triton/default.nix         | 56 ++++++++++---------
 3 files changed, 51 insertions(+), 61 deletions(-)

diff --git a/pkgs/development/python-modules/triton/0003-nvidia-cudart-a-systempath.patch b/pkgs/development/python-modules/triton/0003-nvidia-cudart-a-systempath.patch
index 144d84e151fe..66a757c77466 100644
--- a/pkgs/development/python-modules/triton/0003-nvidia-cudart-a-systempath.patch
+++ b/pkgs/development/python-modules/triton/0003-nvidia-cudart-a-systempath.patch
@@ -1,15 +1,5 @@
-From 6f92d54e5a544bc34bb07f2808d554a71cc0e4c3 Mon Sep 17 00:00:00 2001
-From: SomeoneSerge <else+aalto@someonex.net>
-Date: Sun, 13 Oct 2024 14:30:19 +0000
-Subject: [PATCH 3/3] nvidia: cudart a systempath
-
----
- third_party/nvidia/backend/driver.c  | 2 +-
- third_party/nvidia/backend/driver.py | 5 +++--
- 2 files changed, 4 insertions(+), 3 deletions(-)
-
 diff --git a/third_party/nvidia/backend/driver.c b/third_party/nvidia/backend/driver.c
-index 44524da27..fbdf0d156 100644
+index ab24f7657..46dbaceb0 100644
 --- a/third_party/nvidia/backend/driver.c
 +++ b/third_party/nvidia/backend/driver.c
 @@ -1,4 +1,4 @@
@@ -19,28 +9,25 @@ index 44524da27..fbdf0d156 100644
  #include <stdbool.h>
  #define PY_SSIZE_T_CLEAN
 diff --git a/third_party/nvidia/backend/driver.py b/third_party/nvidia/backend/driver.py
-index 30fbadb2a..65c0562ed 100644
+index 47544bd8e..d57c6a70f 100644
 --- a/third_party/nvidia/backend/driver.py
 +++ b/third_party/nvidia/backend/driver.py
-@@ -10,7 +10,8 @@ from triton.backends.compiler import GPUTarget
+@@ -12,7 +12,8 @@ from triton.backends.compiler import GPUTarget
  from triton.backends.driver import GPUDriver
  
  dirname = os.path.dirname(os.path.realpath(__file__))
--include_dir = [os.path.join(dirname, "include")]
+-include_dirs = [os.path.join(dirname, "include")]
 +import shlex
-+include_dir = [*shlex.split("@cudaToolkitIncludeDirs@"), os.path.join(dirname, "include")]
++include_dirs = [*shlex.split("@cudaToolkitIncludeDirs@"), os.path.join(dirname, "include")]
  libdevice_dir = os.path.join(dirname, "lib")
  libraries = ['cuda']
  
-@@ -149,7 +150,7 @@ def make_launcher(constants, signature, ids):
-     # generate glue code
-     params = [i for i in signature.keys() if i not in constants]
+@@ -256,7 +257,7 @@ def make_launcher(constants, signature, tensordesc_meta):
+     params = [f"&arg{i}" for i, ty in signature.items() if ty != "constexpr"]
+     params.append("&global_scratch")
      src = f"""
 -#include \"cuda.h\"
 +#include <cuda.h>
  #include <stdbool.h>
  #include <Python.h>
  #include <dlfcn.h>
--- 
-2.46.0
-
diff --git a/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch b/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
index 188133fe1408..47c1380af85a 100644
--- a/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
+++ b/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
@@ -1,14 +1,13 @@
-diff --git a/third_party/nvidia/backend/compiler.py b/third_party/nvidia/backend/compiler.py
-index 960334744..269e22e6e 100644
---- a/third_party/nvidia/backend/compiler.py
-+++ b/third_party/nvidia/backend/compiler.py
-@@ -38,6 +38,9 @@ def _path_to_binary(binary: str):
-         os.path.join(os.path.dirname(__file__), "bin", binary),
-     ]
- 
-+    import shlex
-+    paths.extend(shlex.split("@nixpkgsExtraBinaryPaths@"))
-+
-     for path in paths:
-         if os.path.exists(path) and os.path.isfile(path):
-             result = subprocess.check_output([path, "--version"], stderr=subprocess.STDOUT)
+diff --git a/python/triton/knobs.py b/python/triton/knobs.py
+index 30804b170..c6a3a737d 100644
+--- a/python/triton/knobs.py
++++ b/python/triton/knobs.py
+@@ -203,6 +203,8 @@ class env_nvidia_tool(env_base[str, NvidiaTool]):
+             # accessible.
+             self.default(),
+         ]
++        import shlex
++        paths.extend(shlex.split("@nixpkgsExtraBinaryPaths@"))
+         for path in paths:
+             if not path or not os.access(path, os.X_OK):
+                 continue
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 680e8321af79..ab0db19f9bca 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage rec {
   pname = "triton";
-  version = "3.3.1";
+  version = "3.4.0";
   pyproject = true;
 
   # Remember to bump triton-llvm as well!
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     owner = "triton-lang";
     repo = "triton";
     tag = "v${version}";
-    hash = "sha256-XLw7s5K0j4mfIvNMumlHkUpklSzVSTRyfGazZ4lLpn0=";
+    hash = "sha256-78s9ke6UV7Tnx3yCr0QZcVDqQELR4XoGgJY7olNJmjk=";
   };
 
   patches = [
@@ -60,20 +60,28 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
+  postPatch =
+    # Avoid downloading dependencies remove any downloads
+    ''
+      substituteInPlace setup.py \
+        --replace-fail "[get_json_package_info()]" "[]" \
+        --replace-fail "[get_llvm_package_info()]" "[]" \
+        --replace-fail 'yield ("triton.profiler", "third_party/proton/proton")' 'pass' \
+        --replace-fail "curr_version.group(1) != version" "False"
+    ''
     # Use our `cmakeFlags` instead and avoid downloading dependencies
-    # remove any downloads
-    substituteInPlace python/setup.py \
-      --replace-fail "[get_json_package_info()]" "[]"\
-      --replace-fail "[get_llvm_package_info()]" "[]"\
-      --replace-fail 'packages += ["triton/profiler"]' "pass"\
-      --replace-fail "curr_version.group(1) != version" "False"
-
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          "cmake_args.extend(thirdparty_cmake_args)" \
+          "cmake_args.extend(thirdparty_cmake_args + os.environ.get('cmakeFlags', \"\").split())"
+    ''
     # Don't fetch googletest
-    substituteInPlace cmake/AddTritonUnitTest.cmake \
-      --replace-fail "include(\''${PROJECT_SOURCE_DIR}/unittest/googletest.cmake)" ""\
-      --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
-  '';
+    + ''
+      substituteInPlace cmake/AddTritonUnitTest.cmake \
+        --replace-fail "include(\''${PROJECT_SOURCE_DIR}/unittest/googletest.cmake)" ""\
+        --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
+    '';
 
   build-system = [ setuptools ];
 
@@ -92,6 +100,10 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  cmakeFlags = [
+    (lib.cmakeFeature "LLVM_SYSPATH" "${llvm}")
+  ];
+
   buildInputs = [
     gtest
     libxml2.dev
@@ -113,19 +125,11 @@ buildPythonPackage rec {
     "-Wno-stringop-overread"
   ];
 
-  # Avoid GLIBCXX mismatch with other cuda-enabled python packages
-  preConfigure = ''
+  preConfigure =
     # Ensure that the build process uses the requested number of cores
-    export MAX_JOBS="$NIX_BUILD_CORES"
-
-    # Upstream's github actions patch setup.cfg to write base-dir. May be redundant
-    echo "
-    [build_ext]
-    base-dir=$PWD" >> python/setup.cfg
-
-    # The rest (including buildPhase) is relative to ./python/
-    cd python
-  '';
+    ''
+      export MAX_JOBS="$NIX_BUILD_CORES"
+    '';
 
   env = {
     TRITON_BUILD_PROTON = "OFF";
