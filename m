From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.dm-haiku: 0.0.16 -> 0.0.17
Date: Thu, 30 Jul 2026 12:23:50 +0000
Message-ID: <547383.patch.127acb3a09a8@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383/commits/127acb3a09a83f4a56691470493a51a53f6a5539
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepmind/dm-haiku/compare/v0.0.16...v0.0.17

Changelog: https://github.com/google-deepmind/dm-haiku/releases/tag/v0.0.17
---
 .../python-modules/dm-haiku/default.nix       | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
index b04ba7c48d49..1b4f444fe47c 100644
--- a/pkgs/development/python-modules/dm-haiku/default.nix
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -35,7 +35,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dm-haiku";
-  version = "0.0.16";
+  version = "0.0.17";
   pyproject = true;
   __srtructuredAttrs = true;
 
@@ -43,17 +43,16 @@ buildPythonPackage (finalAttrs: {
     owner = "deepmind";
     repo = "dm-haiku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XugzzHapnqXD8w17k6HaNeqWcxRe49r7OIb8v5LI2NM=";
+    hash = "sha256-CXEMEuQY6VyQ3Ahn1vYYN6slyqABSbIBeJuxJTPapvw=";
   };
 
-  patches = [
-    # https://github.com/deepmind/dm-haiku/pull/672
-    (fetchpatch {
-      name = "fix-find-namespace-packages.patch";
-      url = "https://github.com/deepmind/dm-haiku/commit/728031721f77d9aaa260bba0eddd9200d107ba5d.patch";
-      hash = "sha256-qV94TdJnphlnpbq+B0G3KTx5CFGPno+8FvHyu/aZeQE=";
-    })
-  ];
+  # https://github.com/deepmind/dm-haiku/pull/672
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "packages=find_namespace_packages(exclude=['*_test.py', 'examples'])," \
+        "packages=find_namespace_packages(exclude=['*_test.py', 'examples*', 'docs*']),"
+  '';
 
   build-system = [ setuptools ];
 
@@ -87,11 +86,16 @@ buildPythonPackage (finalAttrs: {
     optax
     pytest-xdist
     pytestCheckHook
-    # rlax (broken dependency tensorflow-probability)
+    rlax
     tensorflow
   ];
 
   disabledTests = [
+    # tensorflow.python.framework.errors_impl.InvalidArgumentError: Graph execution error:
+    # Cannot deserialize computation: UNKNOWN: <unknown>:0: error: loc("erf"):
+    # unregistered operation 'vhlo.composite_v2' found in dialect ('vhlo') that does not allow unknown operations
+    "JaxToTfTest"
+
     # See https://github.com/deepmind/dm-haiku/issues/366.
     "test_jit_Recurrent"
 
@@ -132,6 +136,9 @@ buildPythonPackage (finalAttrs: {
   passthru.tests.pytest = finalAttrs.finalPackage.overrideAttrs {
     pname = "${finalAttrs.pname}-tests";
     doInstallCheck = true;
+
+    # This is only a test derivation; its metadata still identifies the package as "dm-haiku"
+    dontCheckPythonMetadata = true;
   };
 
   meta = {
