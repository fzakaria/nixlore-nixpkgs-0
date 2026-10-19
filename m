From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cuda-bindings: fix build
Date: Mon, 19 Oct 2026 21:11:05 +0000
Message-ID: <576123.patch.42d6a2ba2321@nixpkgs.nixlore.dev>
In-Reply-To: <576123@nixpkgs.nixlore.dev>
References: <576123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576123/commits/42d6a2ba23216042bae237a0bc1e06619bf09288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-bindings/13_4.nix     | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/13_4.nix b/pkgs/development/python-modules/cuda-bindings/13_4.nix
index 3d09aaddf831..8218a7919dd9 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_4.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_4.nix
@@ -3,8 +3,8 @@
   cudaLibPaths,
 }:
 {
-  version = "13.4.3";
-  sourceHash = "sha256-QwOwUxMArtOKtHluh3pCTK8Hu46zM+A3FfPWOLNDcfg=";
+  version = "13.4.4";
+  sourceHash = "sha256-XO9yKpae5HfgaEQneSQNgf5Pm8WpS0YNRIi6IZDpiZI=";
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_4.patch {
     inherit (cudaLibPaths)
@@ -20,13 +20,21 @@
       ;
   };
 
-  # Remove cuda-pathfinder from build-system requirements
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        '"cuda-pathfinder>=1.5",' \
-        ""
-  '';
+  postPatch =
+    # Remove cuda-pathfinder from build-system requirements
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail \
+          '"cuda-pathfinder>=1.5",' \
+          ""
+    ''
+    # Relax cython constraint: https://github.com/NVIDIA/cuda-python/pull/2771
+    + ''
+      substituteInPlace pyproject.toml \
+        --replace-fail \
+          '"cython>=3.2.5,<3.3",' \
+          '"cython>=3.2.5",'
+    '';
 
   pythonImportsCheck = [
     "cuda.bindings.cudla"
@@ -35,6 +43,11 @@
   ];
 
   disabledTests = [
+    # Cython 3.3 no longer implicitly converts int to CUarray/cudaArray_t, fixed in the tests by
+    # https://github.com/NVIDIA/cuda-python/pull/2771
+    "test_cudart_eglFrame"
+    "test_eglFrame"
+
     # Requires GPU discovery support not available in the test environment
     "test_discover_gpus"
 
