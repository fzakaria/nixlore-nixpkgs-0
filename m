From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.datamodel-code-generator: 0.71.0 -> 0.108.0
Date: Mon, 28 Sep 2026 12:22:22 +0000
Message-ID: <567856.patch.b7a3b176d1bd@nixpkgs.nixlore.dev>
In-Reply-To: <567856@nixpkgs.nixlore.dev>
References: <567856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567856/commits/b7a3b176d1bdb66d1f46259a32307edd8ebff644
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added new dependencies for tests
- Added new optional dependencies
- Disabled tests that are not about the module (CI, doc generation, etc...)
- Disabled some tests because of https://github.com/datamodel-code-generator/datamodel-code-generator/issues/7787. Will be re-enabled as soon as https://github.com/NixOS/nixpkgs/pull/585214 reaches `master`.
- Tests: Created a patch for `PYTHONPATH` usage.
- Tests: Created a patch for `inline-shapshot` (see https://github.com/datamodel-code-generator/datamodel-code-generator/issues/7792 for details).
---
 .../01-fix-tests.patch                        |  87 ++++++++++
 .../02-inline-snapshot-0.34.patch             |  44 +++++
 .../datamodel-code-generator/default.nix      | 163 +++++++++++++++---
 3 files changed, 273 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch
 create mode 100644 pkgs/development/python-modules/datamodel-code-generator/02-inline-snapshot-0.34.patch

diff --git a/pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch b/pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch
new file mode 100644
index 000000000000..da4b093bb0af
--- /dev/null
+++ b/pkgs/development/python-modules/datamodel-code-generator/01-fix-tests.patch
@@ -0,0 +1,87 @@
+diff --git a/tests/test_resolver.py b/tests/test_resolver.py
+index 2ed3ab7..adae63f 100644
+--- a/tests/test_resolver.py
++++ b/tests/test_resolver.py
+@@ -320,7 +320,7 @@ def test_model_resolver_pickles_are_compatible_across_the_resolver_state_rename(
+             [sys.executable, str(MODEL_RESOLVER_PICKLE_HELPER), direction, str(pickle_path)],
+             check=True,
+             capture_output=True,
+-            env={**os.environ, "PYTHONPATH": str(Path(__file__).parent.parent)},
++            env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).parent.parent)}"},
+             text=True,
+         )
+         outputs.append(result.stdout)
+diff --git a/tests/main/test_main_watch.py b/tests/main/test_main_watch.py
+index 350eaf8..c8090a9 100644
+--- a/tests/main/test_main_watch.py
++++ b/tests/main/test_main_watch.py
+@@ -2829,7 +2829,7 @@ def test_regular_generation_does_not_load_watch_dependency_collector(tmp_path: P
+         WATCH_DATA_PATH.parent / "python/custom_formatters/reloadable_watch.py",
+         formatter_directory / "normal_formatter.py",
+     )
+-    environment = {**os.environ, "PYTHONPATH": f"{formatter_directory}{os.pathsep}{PROJECT_ROOT}"}
++    environment = {**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{formatter_directory}{os.pathsep}{PROJECT_ROOT}"}
+     formatter_script = """\
+ import sys
+ from datamodel_code_generator.format import CodeFormatter, Formatter, PythonVersionMin
+diff --git a/tests/main/test_inflect_isolation.py b/tests/main/test_inflect_isolation.py
+index 9739cb3..a369fcb 100644
+--- a/tests/main/test_inflect_isolation.py
++++ b/tests/main/test_inflect_isolation.py
+@@ -66,7 +66,7 @@ def test_inflect_independent_callers_preserve_checks_and_names(
+         capture_output=True,
+         text=True,
+         cwd=root,
+-        env={**os.environ, **CHILD_COVERAGE_ENV, "PYTHONPATH": str(root / "src")},
++        env={**os.environ, **CHILD_COVERAGE_ENV, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(root / 'src')}"},
+         timeout=60,
+     )
+     assert_output(result.stdout)
+diff --git a/tests/main/jsonschema/test_main_jsonschema.py b/tests/main/jsonschema/test_main_jsonschema.py
+index 58403340..ef1bd6bd 100644
+--- a/tests/main/jsonschema/test_main_jsonschema.py
++++ b/tests/main/jsonschema/test_main_jsonschema.py
+@@ -33616,7 +33616,7 @@ def test_main_nesting_within_recursion_limit(
+         check=True,
+         capture_output=True,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(Path(__file__).resolve().parents[3] / "src")},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).resolve().parents[3] / 'src')}"},
+         text=True,
+         timeout=120,
+     )
+@@ -33652,7 +33652,7 @@ def test_main_name_allof_union_members_after_branches_of_a_root_in_a_fresh_proce
+         check=True,
+         capture_output=True,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(Path(__file__).resolve().parents[3] / "src")},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(Path(__file__).resolve().parents[3] / 'src')}"},
+         text=True,
+         timeout=120,
+     )
+diff --git a/tests/main/test_error_messages.py b/tests/main/test_error_messages.py
+index 61973931..86e23b69 100644
+--- a/tests/main/test_error_messages.py
++++ b/tests/main/test_error_messages.py
+@@ -2204,7 +2204,7 @@ def test_dangling_local_ref_warning_is_filtered_as_the_package(tmp_path: Path) -
+         capture_output=True,
+         check=False,
+         cwd=tmp_path,
+-        env={**os.environ, "PYTHONPATH": str(package.parent), "PYTHONWARNINGS": "error:::datamodel_code_generator"},
++        env={**os.environ, "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(package.parent)}", "PYTHONWARNINGS": "error:::datamodel_code_generator"},
+         text=True,
+         timeout=120,
+     )
+diff --git a/tests/main/test_migration_warnings.py b/tests/main/test_migration_warnings.py
+index e1fd991a..8aba37c4 100644
+--- a/tests/main/test_migration_warnings.py
++++ b/tests/main/test_migration_warnings.py
+@@ -278,7 +278,7 @@ def test_cli_notices_name_the_package(tmp_path: Path) -> None:
+     notice = next(item for item in recorded if "--use-annotated is recommended" in str(item.message))
+     env = {
+         **{key: value for key, value in os.environ.items() if key != "PYTHONWARNINGS"},
+-        "PYTHONPATH": str(package.parent),
++        "PYTHONPATH": f"{os.environ.get('PYTHONPATH', '')}:{str(package.parent)}",
+     }
+     entry_points = {
+         "console script": ["-c", "import sys; from datamodel_code_generator.__main__ import main; sys.exit(main())"],
diff --git a/pkgs/development/python-modules/datamodel-code-generator/02-inline-snapshot-0.34.patch b/pkgs/development/python-modules/datamodel-code-generator/02-inline-snapshot-0.34.patch
new file mode 100644
index 000000000000..6fcbf1ab2dff
--- /dev/null
+++ b/pkgs/development/python-modules/datamodel-code-generator/02-inline-snapshot-0.34.patch
@@ -0,0 +1,44 @@
+diff --git a/scripts/fix_expected.py b/scripts/fix_expected.py
+index f3dda42e..cd94d43a 100644
+--- a/scripts/fix_expected.py
++++ b/scripts/fix_expected.py
+@@ -414,7 +414,7 @@ def deduplicate_expected(paths: Sequence[str], root: Path = ROOT) -> int:
+ 
+ def ci_variable() -> str | None:
+     """Return the variable that marks this run as CI, as the test suite decides it, or None."""
+-    from inline_snapshot._core._snapshot_session import is_ci_run  # noqa: PLC0415, PLC2701
++    from inline_snapshot._snapshot_session import is_ci_run  # noqa: PLC0415, PLC2701
+ 
+     return is_ci_run() or None
+ 
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 492a9590..9a958f21 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -29,7 +29,7 @@ from urllib.parse import urlparse
+ import pytest
+ import time_machine
+ from coverage.config import CoverageConfig
+-from inline_snapshot._core._global_state import state as inline_snapshot_state
++from inline_snapshot._global_state import state as inline_snapshot_state
+ from typing_extensions import Required
+ 
+ from datamodel_code_generator import MIN_VERSION
+@@ -990,7 +990,7 @@ def _ci_environment() -> CiEnvironment:
+     CI runs never create or fix expected output, even with an explicit ``--inline-snapshot=create`` or ``fix``, and
+     their failures print the payload that applies CI's output locally. tox passes the variables on (``pass_env``).
+     """
+-    from inline_snapshot._core._snapshot_session import is_ci_run
++    from inline_snapshot._snapshot_session import is_ci_run
+ 
+     github = bool(os.environ.get("GITHUB_ACTIONS"))
+     return CiEnvironment(is_ci_run() or None, github, os.environ.get("GITHUB_RUN_ID") if github else None)
+@@ -1311,7 +1311,7 @@ class _Ledger:
+     def start(self) -> None:
+         state = inline_snapshot_state()
+         if self.ci.variable is not None:
+-            from inline_snapshot._core._flags import Flags
++            from inline_snapshot._flags import Flags
+ 
+             state.update_flags = Flags()
+             state.flags -= _UPDATE_CATEGORIES
diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index beea7dc6ae09..f9af55eddcf0 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -9,22 +9,28 @@
 
   # dependencies
   argcomplete,
-  black,
   genson,
   inflect,
-  isort,
   jinja2,
   packaging,
   pydantic,
   pyyaml,
+  typing-extensions,
 
   # optional-dependencies
+  # black:
+  black,
   # debug:
   pysnooper,
   # graphql:
   graphql-core,
   # http:
+  certifi,
   httpx,
+  # httpx2:
+  httpx2,
+  # isort
+  isort,
   # protobuf:
   grpcio-tools,
   # ruff:
@@ -36,6 +42,7 @@
   watchfiles,
 
   # tests
+  cryptography,
   email-validator,
   hypothesis,
   hypothesis-jsonschema,
@@ -45,20 +52,32 @@
   pytest-mock,
   pytest-timeout,
   pytest-xdist,
-  pytestCheckHook,
+  python-ulid,
   time-machine,
+  lxml,
+  trustme,
+  coverage,
+  covdefaults,
+  openssl,
+  # tests: upstream's `client` and `fastapi` dependency groups
+  fastapi,
+  mcp,
+  python-multipart,
+  uvicorn,
+  websockets,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "datamodel-code-generator";
-  version = "0.71.0";
+  version = "0.108.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datamodel-code-generator";
     repo = "datamodel-code-generator";
     tag = finalAttrs.version;
-    hash = "sha256-0vh/iynZzmMzvdUXNScb+JWANdSrzPLT1qt+jyKleg4=";
+    hash = "sha256-pxui/Ix8mDtL2imR9zRex+JiMp5vEc+EAoTK/HQn/YM=";
   };
 
   build-system = [
@@ -76,24 +95,34 @@ buildPythonPackage (finalAttrs: {
     packaging
     pydantic
     pyyaml
+    typing-extensions
   ];
 
   optional-dependencies = lib.fix (self: {
+    argcomplete = [ argcomplete ];
+    black = [ black ];
     debug = [ pysnooper ];
+    genson = [ genson ];
     graphql = [ graphql-core ];
-    http = [ httpx ];
+    http = [
+      certifi
+      httpx
+    ];
+    httpx2 = [ httpx2 ];
+    isort = [ isort ];
+    jinja2 = [ jinja2 ];
     protobuf = [ grpcio-tools ];
     ruff = [ ruff ];
     validation = [
+      certifi
       openapi-spec-validator
       prance
     ];
-    watch = [
-      watchfiles
-    ];
+    watch = [ watchfiles ];
   });
 
   nativeCheckInputs = [
+    cryptography
     email-validator
     hypothesis
     hypothesis-jsonschema
@@ -103,28 +132,120 @@ buildPythonPackage (finalAttrs: {
     pytest-mock
     pytest-timeout
     pytest-xdist
-    pytestCheckHook
+    python-ulid
     time-machine
+    lxml
+    trustme
+    # The following is needed to run some tests that
+    # leverage coverage to check code execution.
+    coverage
+    covdefaults
+    # Needed by tests/test_http_https.py to hash a CA directory
+    openssl
+    # Upstream's `client` and `fastapi` dependency groups, needed by tests/api_generation/
+    fastapi
+    mcp
+    python-multipart
+    uvicorn
+    websockets
+    pytestCheckHook
   ]
+  ++ httpx2.optional-dependencies.http2
+  ++ httpx2.optional-dependencies.ws
+  ++ jsonschema.optional-dependencies.format-nongpl
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTests = [
-    # remote testing, name resolution failure.
-    "test_openapi_parser_parse_remote_ref"
-
-    # ruff formatting changed, causing errors such as
-    #   Failed: Output mismatch
-    #   AssertionError: Content mismatch for ...
-    "test_no_use_type_checking_imports"
-    "test_ruff_batch_formatting_directory"
-    "test_ruff_check_and_format_combined"
-    "test_ruff_check_only"
-    "test_type_checking_imports_default_to_runtime_imports_for_modular_pydantic_ruff"
+    # Fail with pydantic 2.13 (upstream tests with 2.14):
+    # https://github.com/datamodel-code-generator/datamodel-code-generator/issues/7787
+    "test_additional_pattern_intersections"
+    "test_undeclared_required and not test_undeclared_required_variants"
+    "test_main_literal_constraints"
+    "test_main_number_constraints_on_declared_numbers"
+    "test_main_unique_items_as_set_extra_items"
+    "test_open_enum_base_classes"
+    "test_main_openapi_discriminator_optional_literal"
+    "test_main_openapi_cross_module_evaluated_alias"
+    # Needs msgspec >= 0.22 for Python 3.14 deferred annotations; nixpkgs has 0.21.1
+    "test_type_statement_forward_references and native_deferred and msgspec"
+    # Some timing-sensitive tests may time out when the builder is under heavy load,
+    # e.g. test_watch_cli_regenerates_when_a_symlinked_input_is_repointed and
+    # test_watch_cli_regenerates_when_a_symlinked_input_directory_is_repointed,
+    # which wait for the watcher to regenerate. They pass on a less busy host.
+  ];
+
+  disabledTestPaths = [
+    # Upstream's release benchmark tooling; one test also requires node.js.
+    "tests/test_build_release_benchmark_docs_script.py"
+    # Fail with pydantic 2.13 (upstream tests with 2.14):
+    # https://github.com/datamodel-code-generator/datamodel-code-generator/issues/7787
+    "tests/main/jsonschema/test_allof_ref_siblings.py"
+    "tests/model_codecs/test_backend_comparisons.py"
+    "tests/api_generation/test_client_runtime.py"
+    "tests/api_generation/test_fastapi_server.py"
+
+    # The rest test upstream's development tooling, not the package:
+    # scripts/ (docs builders, release, changelog and CI helpers), which is not installed
+    "tests/test_*_script.py"
+    # documentation, and the docs of the bundled agent skill
+    "tests/test_docs_*.py"
+    "tests/cli_doc"
+    "tests/skills"
+    # release workflow and change records
+    "tests/test_change_records.py"
+    "tests/test_release_draft_workflow.py"
+    "tests/test_repository_transfer.py"
+    "tests/main/test_shape_compositions.py::test_a_seeded_difference_is_found_unless_a_record_covers_it"
+    "tests/main/test_shape_compositions.py::test_a_run_refuses_what_the_gate_would_fail"
+    "tests/main/test_shape_compositions.py::test_a_run_refuses_a_selector_that_names_an_unreleased_option"
+    "tests/main/test_shape_compositions.py::test_an_identity_run_that_compared_nothing_fails"
+    # CI, pre-commit and source-tree checks
+    "tests/test_ci_workflow.py"
+    "tests/test_checks_are_run.py"
+    "tests/test_pre_commit_hooks.py"
+    "tests/test_source_model.py"
+    "tests/test_source_rules.py"
+    "tests/test_architecture_boundaries.py"
+    "tests/test_decision_homes.py"
+    "tests/test_legacy_rows.py"
+    "tests/test_package_metadata.py"
+    "tests/parser/test_generation_store_usage.py"
+    # self-tests of the test suite's own helpers
+    "tests/test_assert_helper_usage.py"
+    "tests/test_conftest_helpers.py"
+    "tests/test_capabilities.py"
+    "tests/checks/test_checks.py"
+    "tests/test_generated_import_closure.py"
+    # memory measurement tooling
+    "tests/main/test_memory.py"
+  ];
+
+  disabledTestMarks = [
+    # Performance & benchmark tests
+    "benchmark"
+    "perf"
+  ];
+
+  patches = [
+    ./01-fix-tests.patch
+    # The tests import inline-snapshot internals from their >= 0.37 location;
+    # nixpkgs has 0.34.2, where the same objects live one module up.
+    # Drop once inline-snapshot >= 0.37 reaches master (it is on staging).
+    ./02-inline-snapshot-0.34.patch
   ];
 
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
 
+  # The tests are run with the builtin formatter, which is not the default, as it is done in the upstream.
+  # https://github.com/datamodel-code-generator/datamodel-code-generator/blob/34f144ff3569ef7525c1718a5d818841ed2cc43a/tox.ini#L135
+  preCheck = ''
+    export DATAMODEL_CODE_GENERATOR_TEST_DEFAULT_FORMATTER=builtin
+    export DATAMODEL_CODE_GENERATOR_EXPECTED_HTTP_BACKEND=httpx
+    # nixpkgs' OpenSSL reads NIX_SSL_CERT_FILE before SSL_CERT_FILE, which the HTTPS tests set to their own CA.
+    unset NIX_SSL_CERT_FILE
+  '';
+
   pythonImportsCheck = [ "datamodel_code_generator" ];
 
   meta = {
