From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: json-schema-for-humans
Date: Tue, 28 Oct 2025 18:20:40 +0000
Message-ID: <456517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456517
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Create a file named `json-schema-for-humans.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "708d21374164b9990c0fdf571383ac754201f7ef";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "11z5ah5kr1scw8hrzq1hmj1xmdf64fn2w3s7p3g4rapizpsljdpi";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.json-schema-for-humans
    ```
1. Try to build that Nix expression by running this command:

    ```bash
    nix-build <path to json-schema-for-humans.nix>
    ```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.json-schema-for-humans.x86_64-linux

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ncv3npn9h2zzwy8yfc0kq54a6hgddh7p-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built json_schema_for_humans-0.1.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/json_schema_for_humans-0.1.0...OK
Repacking wheel as ./json_schema_for_humans-0.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for json_schema_for_humans-0.1.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed json_schema_for_humans-0.1.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/k2iih5xkz1yx9ms315l5svhj8iakh1x0-python3.13-json-schema-for-humans-1.4.1
checking for references to /build/ in /nix/store/k2iih5xkz1yx9ms315l5svhj8iakh1x0-python3.13-json-schema-for-humans-1.4.1...
patching script interpreter paths in /nix/store/k2iih5xkz1yx9ms315l5svhj8iakh1x0-python3.13-json-schema-for-humans-1.4.1
stripping (with command strip and flags -S -p) in  /nix/store/k2iih5xkz1yx9ms315l5svhj8iakh1x0-python3.13-json-schema-for-humans-1.4.1/lib /nix/store/k2iih5xkz1yx9ms315l5svhj8iakh1x0-python3.13-json-schema-for-humans-1.4.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/0h1nrd7avhbr5zkhppvsr9mjhi815mhk-python3.13-json-schema-for-humans-1.4.1-dist
checking for references to /build/ in /nix/store/0h1nrd7avhbr5zkhppvsr9mjhi815mhk-python3.13-json-schema-for-humans-1.4.1-dist...
patching script interpreter paths in /nix/store/0h1nrd7avhbr5zkhppvsr9mjhi815mhk-python3.13-json-schema-for-humans-1.4.1-dist
Rewriting #!/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 to #!/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8
wrapping `/nix/store/k2iih5xkz1yx9ms315l5svhj8iakh1x0-python3.13-json-schema-for-humans-1.4.1/bin/generate-schema-doc'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: json_schema_for_humans
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_references_url\)\ and\ not\ \(TestMdGenerate\)
============================= test session starts ==============================
platform linux -- Python 3.13.8, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 335 items / 235 deselected / 100 selected                            

tests/cli_test.py .......FF....                                          [ 13%]
tests/generate_recursive_test.py .........                               [ 22%]
tests/generate_test.py ................................................. [ 71%]
...                                                                      [ 74%]
tests/generation_configuration_test.py ...                               [ 77%]
tests/interface_test.py ...............                                  [ 92%]
tests/schema/intermediate_test.py ..                                     [ 94%]
tests/schema/schema_importer_test.py ......                              [100%]

=================================== FAILURES ===================================
_____________ test_config_parameters_with_nonexistent_output_path ______________

    def test_config_parameters_with_nonexistent_output_path() -> None:
        """Test providing a non-existent output path fails with informative error message"""
        test_path = get_test_case_path("basic")
        output_dir = get_nonexistent_output_path("schema")
        runner = CliRunner()
        with runner.isolated_filesystem():
            result = runner.invoke(main, [test_path, output_dir, "--config", "copy_css=false", "--config", "copy_js=false"])
>           assert_cli_runner_exited(
                result, f"Output path file is in a directory that does not exist: {os.path.dirname(output_dir)}"
            )

tests/cli_test.py:138: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

result = <Result SystemExit(1)>
expected_exception_text = 'Output path file is in a directory that does not exist: /build/source/not/a/path'

    def assert_cli_runner_exited(result: Result, expected_exception_text: str) -> None:
        assert result.exit_code > 0
>       assert expected_exception_text in result.stdout
E       AssertionError: assert 'Output path file is in a directory that does not exist: /build/source/not/a/path' in ''
E        +  where '' = <Result SystemExit(1)>.stdout

tests/cli_test.py:31: AssertionError
_________________________ test_nonexistent_output_path _________________________

    def test_nonexistent_output_path() -> None:
        """Test providing a non-existent output path fails with informative error message"""
        test_path = get_test_case_path("basic")
        output_dir = get_nonexistent_output_path("schema")
        runner = CliRunner()
        with runner.isolated_filesystem():
            result = runner.invoke(main, [test_path, output_dir])
>           assert_cli_runner_exited(
                result,
                f"Output path file is in a directory that does not exist: {os.path.dirname(output_dir)}",
            )

tests/cli_test.py:150: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

result = <Result SystemExit(1)>
expected_exception_text = 'Output path file is in a directory that does not exist: /build/source/not/a/path'

    def assert_cli_runner_exited(result: Result, expected_exception_text: str) -> None:
        assert result.exit_code > 0
>       assert expected_exception_text in result.stdout
E       AssertionError: assert 'Output path file is in a directory that does not exist: /build/source/not/a/path' in ''
E        +  where '' = <Result SystemExit(1)>.stdout

tests/cli_test.py:31: AssertionError
=========================== short test summary info ============================
FAILED tests/cli_test.py::test_config_parameters_with_nonexistent_output_path - AssertionError: assert 'Output path file is in a directory that does not ex...
FAILED tests/cli_test.py::test_nonexistent_output_path - AssertionError: assert 'Output path file is in a directory that does not ex...
================= 2 failed, 98 passed, 235 deselected in 3.79s =================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.10, NixOS, 25.05 (Warbler), 25.05.810859.20c4598c84a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/jr6z10xmdznpi25cqnq26qj852z1j7v1-nixos-25.05/nixos`

### Notify maintainers

@astro

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456517
