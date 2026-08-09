From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: typing-inspection
Date: Sun, 09 Aug 2026 21:23:02 +0000
Message-ID: <550910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550910
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

staging-26.05 branch

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/q2r1dk4v69v1960wqrzhzy8k4fg0wd3k-python3.13-typing-inspection-0.4.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/84hgwjl2im02pw82j0pp1lvajh20dr1b-python3.13-typing-inspection-0.4.2
         /nix/store/rxpmns22wd8gqxfyn3ckzsvgkf0a30s1-python3.13-typing-inspection-0.4.2-dist
       Last 90 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/jzdnh39i28r6kyiajm81ndhvs56kzipg-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built typing_inspection-0.4.2-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for typing_inspection-0.4.2-py3-none-any.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed typing_inspection-0.4.2-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/84hgwjl2im02pw82j0pp1lvajh20dr1b-python3.13-typing-inspection-0.4.2
       > checking for references to /build/ in /nix/store/84hgwjl2im02pw82j0pp1lvajh20dr1b-python3.13-typing-inspection-0.4.2...
       > patching script interpreter paths in /nix/store/84hgwjl2im02pw82j0pp1lvajh20dr1b-python3.13-typing-inspection-0.4.2
       > stripping (with command strip and flags -S -p) in  /nix/store/84hgwjl2im02pw82j0pp1lvajh20dr1b-python3.13-typing-inspection-0.4.2/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/rxpmns22wd8gqxfyn3ckzsvgkf0a30s1-python3.13-typing-inspection-0.4.2-dist
       > checking for references to /build/ in /nix/store/rxpmns22wd8gqxfyn3ckzsvgkf0a30s1-python3.13-typing-inspection-0.4.2-dist...
       > patching script interpreter paths in /nix/store/rxpmns22wd8gqxfyn3ckzsvgkf0a30s1-python3.13-typing-inspection-0.4.2-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: typing_inspection
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest
       > ============================= test session starts ==============================
       > platform linux -- Python 3.13.15, pytest-9.0.3, pluggy-1.6.0
       > rootdir: /build/source
       > configfile: pyproject.toml
       > collected 97 items                                                             
       >
       > tests/introspection/test_inspect_annotation.py .......................   [ 23%]
       > tests/introspection/test_is_union_origin.py ...                          [ 26%]
       > tests/introspection/test_literal_values.py .......F                      [ 35%]
       > tests/typing_objects/test_member_checks.py ............................. [ 64%]
       > ..................................                                       [100%]
       >
       > =================================== FAILURES ===================================
       > _____________________ test_literal_values_unhashable_type ______________________
       >
       >     def test_literal_values_unhashable_type() -> None:
       > >       assert list(get_literal_values(t_e.Literal[[1, 'a'], [1, 'a']])) == [[1, 'a'], [1, 'a']]  # noqa: PYI062
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E       AssertionError: assert [[1, 'a']] == [[1, 'a'], [1, 'a']]
       > E         
       > E         Right contains one more item: [1, 'a']
       > E         Use -v to get more diff
       >
       > tests/introspection/test_literal_values.py:79: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/introspection/test_literal_values.py::test_literal_values_unhashable_type - AssertionError: assert [[1, 'a']] == [[1, 'a'], [1, 'a']]
       > ========================= 1 failed, 96 passed in 0.25s =========================
```

### Additional context

_No response_

### System metadata

x86_64-linux & aarch64-linux, sandbox on

### Notify maintainers

@dotlambda 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550910
