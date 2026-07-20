From: "perfectra1n" <perfectra1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snowflake-cli: check phase fails against typer 0.25 / click 8.3 / pydantic 2.13
Date: Mon, 20 Jul 2026 18:50:07 +0000
Message-ID: <543941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543941
X-GitHub-Login: perfectra1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`snowflake-cli`'s check phase fails 11 tests on current master (x86_64-linux, python 3.14.6) against the dependency versions nixpkgs now ships: typer 0.25.1, click 8.3.3, pydantic 2.13.4. The package is currently masked by `snowflake-connector-python` 4.3.0 failing first (see the python 3.14 notes on #511615), so this only surfaces once the connector builds.

The failures split into two clusters (full list in the log output below). The first is the click 8.2 API change (`Parameter.make_metavar` grew a required `ctx` argument): the CLI's docs generator calls `make_metavar()` with the old signature, so this is likely broken at runtime too, not just in tests. The second is pydantic 2.13 validation behavior versus the project-definition templating model.

A version bump won't fix it. Upstream pins the old dependency generation even in their newest release (3.23.0, 2026-07-16): `click==8.1.8`, `typer==0.17.3`, `pydantic==2.12.5`, and `pythonRelaxDeps = true` swaps in the new generation their code doesn't support yet. Releases from around 3.20.0 onward also require `snowflake-snowpark-python` unconditionally, which nixpkgs doesn't package. I tried a 3.23.0 bump locally and abandoned it for these reasons.

What does work is disabling the affected tests, at the cost of shipping the (probably broken) docs generation and the templating edge cases untested:

```nix
disabledTestPaths = [
  "tests/test_docs_generation_output.py"
  "tests/api/project/schemas/test_updatable_model.py"
];
disabledTests = [ "test_docs_callback" ];
```

With that plus the connector fix from #511615, the package builds and basic usage works (`snow --version`, `snow connection --help`, `snow sql --help` all fine). Happy to open a PR with the test disables and comments if that's an acceptable stopgap, but someone closer to the package may prefer patching the `make_metavar()` call sites instead.

### Steps to reproduce

1. On current master, work around the `snowflake-connector-python` failure that masks this one (bump to 4.4.0 and disable `test/unit/aio`, per [this comment on #511615](https://github.com/NixOS/nixpkgs/pull/511615#issuecomment-5025963092)).
2. `nix build nixpkgs#snowflake-cli`
3. The check phase fails 11 tests (pytest-xdist stops at its 10-failure cap, so the run is interrupted).

### Expected behaviour

`snowflake-cli` builds and its check phase passes.

### Screenshots

_No response_

### Relevant log output

```console
FAILED tests/test_docs_generation_output.py::test_all_commands_have_generated_files - TypeError: TyperOption.make_metavar() missing 1 required positional argument: 'ctx'
FAILED tests/test_docs_generation_output.py::test_definition_file_format_generated_from_json - TypeError: TyperOption.make_metavar() missing 1 required positional argument: 'ctx'
FAILED tests/test_docs_generation_output.py::test_files_generated_for_each_optional_project_definition_property - TypeError: TyperOption.make_metavar() missing 1 required positional argument: 'ctx'
FAILED tests/test_main.py::test_docs_callback - TypeError: TyperOption.make_metavar() missing 1 required positional argument: 'ctx'
FAILED tests/api/project/schemas/test_updatable_model.py::test_updatable_model_with_bool_and_templates
FAILED tests/api/project/schemas/test_updatable_model.py::test_updatable_model_with_int_and_templates
FAILED tests/api/project/schemas/test_updatable_model.py::test_updatable_model_with_plain_validator - pydantic_core._pydantic_core.ValidationError: 1 validation error for TestModel
FAILED tests/api/project/schemas/test_updatable_model.py::test_updatable_model_with_sub_classes_and_template_values
FAILED tests/api/project/schemas/test_updatable_model.py::test_updatable_model_with_sub_classes_and_template_values_and_custom_validator_in_child
FAILED tests/api/project/schemas/test_updatable_model.py::test_updatable_model_with_sub_classes_and_template_values_and_custom_validator_in_parent
FAILED tests/api/project/schemas/test_updatable_model.py::test_updatable_model_with_validators
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
========= 11 failed, 4556 passed, 7 skipped, 101755 warnings in 38.38s =========
```

### Additional context

Nixpkgs revision tested: 241313f4e8e508cb9b13278c2b0fa25b9ca27163 (and the #511615 merge ref for the connector side).

### System metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3-cachyos, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`
```

### Notify maintainers

@VTimofeenko

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543941
