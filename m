From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.returns: 0.36.0 -> 0.29.0
Date: Wed, 26 Aug 2026 14:20:14 +0000
Message-ID: <556743.patch.b0d2d7ecbc95@nixpkgs.nixlore.dev>
In-Reply-To: <556743@nixpkgs.nixlore.dev>
References: <556743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556743/commits/b0d2d7ecbc95c6e2c3f5d43a0aadc209c296c514
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hypothesis/hypothesis_6_136.nix           | 151 ------------------
 .../python-modules/returns/default.nix        |  11 +-
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 4 files changed, 7 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/development/python-modules/hypothesis/hypothesis_6_136.nix

diff --git a/pkgs/development/python-modules/hypothesis/hypothesis_6_136.nix b/pkgs/development/python-modules/hypothesis/hypothesis_6_136.nix
deleted file mode 100644
index 4d9b58e46c70..000000000000
--- a/pkgs/development/python-modules/hypothesis/hypothesis_6_136.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  isPyPy,
-  fetchFromGitHub,
-  setuptools,
-  attrs,
-  exceptiongroup,
-  pexpect,
-  doCheck ? true,
-  pytestCheckHook,
-  pytest-xdist,
-  sortedcontainers,
-  pythonAtLeast,
-  pythonOlder,
-  tzdata,
-}:
-
-buildPythonPackage rec {
-  pname = "hypothesis";
-  version = "6.136.9";
-  pyproject = true;
-
-  disabled = pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "HypothesisWorks";
-    repo = "hypothesis";
-    tag = "hypothesis-python-${version}";
-    hash = "sha256-Q1wxIJwAYKZ0x6c85CJSGgcdKw9a3xFw8YpJROElSNU=";
-  };
-
-  # I tried to package sphinx-selective-exclude, but it throws
-  # error about "module 'sphinx' has no attribute 'directives'".
-  #
-  # It probably has to do with monkey-patching internals of Sphinx.
-  # On bright side, this extension does not introduces new commands,
-  # only changes "::only" command, so we probably okay with stock
-  # implementation.
-  #
-  # I wonder how upstream of "hypothesis" builds documentation.
-  postPatch = ''
-    sed -i -e '/sphinx_selective_exclude.eager_only/ d' docs/conf.py
-  '';
-
-  postUnpack = "sourceRoot=$sourceRoot/hypothesis-python";
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    attrs
-    sortedcontainers
-  ]
-  ++ lib.optionals (pythonOlder "3.11") [ exceptiongroup ];
-
-  nativeCheckInputs = [
-    pexpect
-    pytest-xdist
-    pytestCheckHook
-  ]
-  ++ lib.optionals isPyPy [ tzdata ];
-
-  inherit doCheck;
-
-  # tox.ini changes how pytest runs and breaks it.
-  # Activate the CI profile (similar to setupHook below)
-  # by setting HYPOTHESIS_PROFILE [1].
-  #
-  # [1]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/tests/common/setup.py#L78
-  preCheck = ''
-    rm tox.ini
-    export HYPOTHESIS_PROFILE=ci
-  '';
-
-  enabledTestPaths = [ "tests/cover" ];
-
-  # Hypothesis by default activates several "Health Checks", including one that fires if the builder is "too slow".
-  # This check is disabled [1] if Hypothesis detects a CI environment, i.e. either `CI` or `TF_BUILD` is defined [2].
-  # We set `CI=1` here using a setup hook to avoid spurious failures [3].
-  #
-  # Example error message for reference:
-  # hypothesis.errors.FailedHealthCheck: Data generation is extremely slow: Only produced 2 valid examples in 1.28 seconds (1 invalid ones and 0 exceeded maximum size). Try decreasing size of the data you're generating (with e.g. max_size or max_leaves parameters).
-  #
-  # [1]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L816-L828
-  # [2]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L756
-  # [3]: https://github.com/NixOS/nixpkgs/issues/393637
-  setupHook = ./setup-hook.sh;
-
-  disabledTests = [
-    # racy, fails to find a file sometimes
-    "test_recreate_charmap"
-    "test_uses_cached_charmap"
-    # fail when using CI profile
-    "test_given_does_not_pollute_state"
-    "test_find_does_not_pollute_state"
-    "test_does_print_on_reuse_from_database"
-    "test_prints_seed_only_on_healthcheck"
-    # calls script with the naked interpreter
-    "test_constants_from_running_file"
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [
-    # not sure why these tests fail with only 3.9
-    # FileNotFoundError: [Errno 2] No such file or directory: 'git'
-    "test_observability"
-    "test_assume_has_status_reason"
-    "test_observability_captures_stateful_reprs"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.12") [
-    # AssertionError: assert [b'def      \...   f(): pass'] == [b'def\\', b'    f(): pass']
-    # https://github.com/HypothesisWorks/hypothesis/issues/4355
-    "test_clean_source"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
-    "test_attrs_inference_builds"
-    "test_bound_missing_dot_access_forward_ref"
-    "test_bound_missing_forward_ref"
-    "test_bound_type_checking_only_forward_ref_wrong_type"
-    "test_bound_type_cheking_only_forward_ref"
-    "test_builds_suggests_from_type"
-    "test_bytestring_not_treated_as_generic_sequence"
-    "test_evil_prng_registration_nonsense"
-    "test_issue_4194_regression"
-    "test_passing_referenced_instance_within_function_scope_warns"
-    "test_registering_a_Random_is_idempotent"
-    "test_register_random_within_nested_function_scope"
-    "test_resolve_fwd_refs"
-    "test_resolves_forwardrefs_to_builtin_types"
-    "test_resolving_standard_collection_as_generic"
-    "test_resolving_standard_container_as_generic"
-    "test_resolving_standard_contextmanager_as_generic"
-    "test_resolving_standard_iterable_as_generic"
-    "test_resolving_standard_reversible_as_generic"
-    "test_resolving_standard_sequence_as_generic"
-    "test_specialised_collection_types"
-  ];
-
-  pythonImportsCheck = [ "hypothesis" ];
-
-  meta = {
-    description = "Library for property based testing";
-    mainProgram = "hypothesis";
-    homepage = "https://github.com/HypothesisWorks/hypothesis";
-    changelog = "https://hypothesis.readthedocs.io/en/latest/changes.html#v${
-      lib.replaceStrings [ "." ] [ "-" ] version
-    }";
-    license = lib.licenses.mpl20;
-    maintainers = [
-      lib.maintainers.fliegendewurst
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
index d64ace0f1a24..9e4c7e2ee83c 100644
--- a/pkgs/development/python-modules/returns/default.nix
+++ b/pkgs/development/python-modules/returns/default.nix
@@ -4,10 +4,11 @@
   buildPythonPackage,
   fetchFromGitHub,
   httpx,
-  hypothesis_6_136,
+  hypothesis,
   mypy,
   poetry-core,
   pytest-aio,
+  pytest-benchmark,
   pytest-cov-stub,
   pytest-mypy,
   pytest-mypy-plugins,
@@ -19,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "returns";
-  version = "0.26.0";
+  version = "0.29.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dry-python";
     repo = "returns";
     tag = version;
-    hash = "sha256-VQzsa/uNTQVND0kc20d25to/6LELEiS3cqvG7a1kDw4=";
+    hash = "sha256-xCdCZtbo1AmBeKdY4CeQdK8s+23EfTyQa5o78j1+yVw=";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -36,11 +37,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     anyio
     httpx
-    # https://github.com/dry-python/returns/issues/2224
-    hypothesis_6_136
+    hypothesis
     mypy
     pytestCheckHook
     pytest-aio
+    pytest-benchmark
     pytest-cov-stub
     pytest-mypy
     pytest-mypy-plugins
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5c0aebbe0614..a0e7f9d98792 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -317,6 +317,7 @@ mapAliases {
   homepluscontrol = throw "'homepluscontrol' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   howdoi = throw "'howdoi' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   HTSeq = throw "'HTSeq' has been renamed to/replaced by 'htseq'"; # Converted to throw 2025-10-29
+  hypothesis_6_136 = throw "'hypothesis_6_136' has been removed as it's not needed anymore"; # Added 2026-08-26
   ibmiotf = throw "'ibmiotf' has been removed as it was unmaintained upstream and the corresponding home-assistant integration was removed"; # Added 2026-05-04
   idna-ssl = throw "'idna-ssl' has been removed as it was archived upstream"; # Added 2026-04-23
   IMAPClient = throw "'IMAPClient' has been renamed to/replaced by 'imapclient'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65be08a898ce..0ab6c9a3c9cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8092,8 +8092,6 @@ self: super: with self; {
 
   hypothesis-jsonschema = callPackage ../development/python-modules/hypothesis-jsonschema { };
 
-  hypothesis_6_136 = callPackage ../development/python-modules/hypothesis/hypothesis_6_136.nix { };
-
   hypothesmith = callPackage ../development/python-modules/hypothesmith { };
 
   hyppo = callPackage ../development/python-modules/hyppo { };
