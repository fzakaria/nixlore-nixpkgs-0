From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.dm-haiku: use finalAttrs
Date: Thu, 30 Jul 2026 12:23:48 +0000
Message-ID: <547383.patch.58923c39f4df@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383/commits/58923c39f4df03def9a68709d9510a3bba6eff27
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dm-haiku/default.nix       | 213 +++++++++---------
 1 file changed, 102 insertions(+), 111 deletions(-)

diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
index 831516ec78cc..e1632506ba8d 100644
--- a/pkgs/development/python-modules/dm-haiku/default.nix
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -33,120 +33,111 @@
   tensorflow,
 }:
 
-let
-  dm-haiku = buildPythonPackage rec {
-    pname = "dm-haiku";
-    version = "0.0.16";
-    pyproject = true;
-
-    src = fetchFromGitHub {
-      owner = "deepmind";
-      repo = "dm-haiku";
-      tag = "v${version}";
-      hash = "sha256-XugzzHapnqXD8w17k6HaNeqWcxRe49r7OIb8v5LI2NM=";
-    };
-
-    patches = [
-      # https://github.com/deepmind/dm-haiku/pull/672
-      (fetchpatch {
-        name = "fix-find-namespace-packages.patch";
-        url = "https://github.com/deepmind/dm-haiku/commit/728031721f77d9aaa260bba0eddd9200d107ba5d.patch";
-        hash = "sha256-qV94TdJnphlnpbq+B0G3KTx5CFGPno+8FvHyu/aZeQE=";
-      })
-    ];
-
-    build-system = [ setuptools ];
-
-    dependencies = [
-      absl-py
-      jaxlib # implicit runtime dependency
-      jmp
-      numpy
-      tabulate
-    ];
+buildPythonPackage (finalAttrs: {
+  pname = "dm-haiku";
+  version = "0.0.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "deepmind";
+    repo = "dm-haiku";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XugzzHapnqXD8w17k6HaNeqWcxRe49r7OIb8v5LI2NM=";
+  };
 
-    optional-dependencies = {
-      jax = [
-        jax
-        jaxlib
-      ];
-      flax = [ flax ];
-    };
-
-    pythonImportsCheck = [ "haiku" ];
-
-    nativeCheckInputs = [
-      bsuite
-      chex
-      cloudpickle
-      dill
-      dm-env
-      dm-haiku
-      dm-tree
-      flax
+  patches = [
+    # https://github.com/deepmind/dm-haiku/pull/672
+    (fetchpatch {
+      name = "fix-find-namespace-packages.patch";
+      url = "https://github.com/deepmind/dm-haiku/commit/728031721f77d9aaa260bba0eddd9200d107ba5d.patch";
+      hash = "sha256-qV94TdJnphlnpbq+B0G3KTx5CFGPno+8FvHyu/aZeQE=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    absl-py
+    jaxlib # implicit runtime dependency
+    jmp
+    numpy
+    tabulate
+  ];
+
+  optional-dependencies = {
+    jax = [
+      jax
       jaxlib
-      optax
-      pytest-xdist
-      pytestCheckHook
-      # rlax (broken dependency tensorflow-probability)
-      tensorflow
-    ];
-
-    disabledTests = [
-      # See https://github.com/deepmind/dm-haiku/issues/366.
-      "test_jit_Recurrent"
-
-      # Assertion errors
-      "testShapeChecking0"
-      "testShapeChecking1"
-
-      # This test requires a more recent version of tensorflow. The current one (2.13) is not enough.
-      "test_reshape_convert"
-
-      # This test requires JAX support for double precision (64bit), but enabling this causes several
-      # other tests to fail.
-      # https://jax.readthedocs.io/en/latest/notebooks/Common_Gotchas_in_JAX.html#double-64bit-precision
-      "test_doctest_haiku.experimental"
-
-      # AssertionError: 1 != 0 : 1 doctests failed
-      "test_doctest_haiku"
-
-      # ValueError: pmap wrapped function must be passed at least one argument containing an array,
-      # got empty *args=() and **kwargs={}
-      "test_equivalent_when_passing_transformed_fn2"
-
-      # AssertionError: ValueError not raised
-      "test_passing_function_to_transform_pmap_transform"
-      "test_passing_function_to_transform_pmap_transform_with_state"
     ];
+    flax = [ flax ];
+  };
 
-    disabledTestPaths = [
-      # Require rlax which is unavailable as its dependency tensorflow-probability is broken
-      "examples/impala/actor_test.py"
-      "examples/impala/learner_test.py"
-      "examples/impala_lite_test.py"
-    ];
+  pythonImportsCheck = [ "haiku" ];
+
+  nativeCheckInputs = [
+    bsuite
+    chex
+    cloudpickle
+    dill
+    dm-env
+    dm-tree
+    flax
+    jaxlib
+    optax
+    pytest-xdist
+    pytestCheckHook
+    # rlax (broken dependency tensorflow-probability)
+    tensorflow
+  ];
+
+  disabledTests = [
+    # See https://github.com/deepmind/dm-haiku/issues/366.
+    "test_jit_Recurrent"
+
+    # Assertion errors
+    "testShapeChecking0"
+    "testShapeChecking1"
+
+    # This test requires a more recent version of tensorflow. The current one (2.13) is not enough.
+    "test_reshape_convert"
+
+    # This test requires JAX support for double precision (64bit), but enabling this causes several
+    # other tests to fail.
+    # https://jax.readthedocs.io/en/latest/notebooks/Common_Gotchas_in_JAX.html#double-64bit-precision
+    "test_doctest_haiku.experimental"
+
+    # AssertionError: 1 != 0 : 1 doctests failed
+    "test_doctest_haiku"
+
+    # ValueError: pmap wrapped function must be passed at least one argument containing an array,
+    # got empty *args=() and **kwargs={}
+    "test_equivalent_when_passing_transformed_fn2"
+
+    # AssertionError: ValueError not raised
+    "test_passing_function_to_transform_pmap_transform"
+    "test_passing_function_to_transform_pmap_transform_with_state"
+  ];
+
+  disabledTestPaths = [
+    # Require rlax which is unavailable as its dependency tensorflow-probability is broken
+    "examples/impala/actor_test.py"
+    "examples/impala/learner_test.py"
+    "examples/impala_lite_test.py"
+  ];
+
+  doCheck = false;
+
+  # check in passthru.tests.pytest to escape infinite recursion with bsuite
+  passthru.tests.pytest = finalAttrs.finalPackage.overrideAttrs {
+    pname = "${finalAttrs.pname}-tests";
+    doInstallCheck = true;
+  };
 
-    doCheck = false;
-
-    # check in passthru.tests.pytest to escape infinite recursion with bsuite
-    passthru.tests.pytest = dm-haiku.overridePythonAttrs (_: {
-      pname = "${pname}-tests";
-      doCheck = true;
-
-      # We don't have to install because the only purpose
-      # of this passthru test is to, well, test.
-      # This fixes having to set `catchConflicts` to false.
-      dontInstall = true;
-    });
-
-    meta = {
-      description = "Haiku is a simple neural network library for JAX developed by some of the authors of Sonnet";
-      homepage = "https://github.com/deepmind/dm-haiku";
-      changelog = "https://github.com/google-deepmind/dm-haiku/releases/tag/${src.tag}";
-      license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [ ndl ];
-    };
+  meta = {
+    description = "Haiku is a simple neural network library for JAX developed by some of the authors of Sonnet";
+    homepage = "https://github.com/deepmind/dm-haiku";
+    changelog = "https://github.com/google-deepmind/dm-haiku/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ndl ];
   };
-in
-dm-haiku
+})
