From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: beanhub-cli
Date: Thu, 10 Sep 2026 15:09:42 +0000
Message-ID: <561941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561941
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A beanhub-cli

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343720821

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
unpacking source archive /nix/store/rkj9p4vv9j7mdvhy696qkxd2azwwgkyh-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4mbeanhub_cli-3.0.1-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/beanhub_cli-3.0.1...OK
Repacking wheel as ./beanhub_cli-3.0.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for beanhub_cli-3.0.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed beanhub_cli-3.0.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/dw995fql0ihl1zqgf119vxr2c0ia7lr0-python3.14-beanhub-cli-3.0.1
checking for references to /build/ in /nix/store/dw995fql0ihl1zqgf119vxr2c0ia7lr0-python3.14-beanhub-cli-3.0.1...
patching script interpreter paths in /nix/store/dw995fql0ihl1zqgf119vxr2c0ia7lr0-python3.14-beanhub-cli-3.0.1
stripping (with command strip and flags -S -p) in /nix/store/dw995fql0ihl1zqgf119vxr2c0ia7lr0-python3.14-beanhub-cli-3.0.1/lib /nix/store/dw995fql0ihl1zqgf119vxr2c0ia7lr0-python3.14-beanhub-cli-3.0.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/zmy57swgvl51sdyxhjn2kw1daxmzxq5n-python3.14-beanhub-cli-3.0.1-dist
checking for references to /build/ in /nix/store/zmy57swgvl51sdyxhjn2kw1daxmzxq5n-python3.14-beanhub-cli-3.0.1-dist...
patching script interpreter paths in /nix/store/zmy57swgvl51sdyxhjn2kw1daxmzxq5n-python3.14-beanhub-cli-3.0.1-dist
Rewriting #!/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14 to #!/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7
wrapping `/nix/store/dw995fql0ihl1zqgf119vxr2c0ia7lr0-python3.14-beanhub-cli-3.0.1/bin/beanhub-cli'...
Rewriting #!/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14 to #!/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7
wrapping `/nix/store/dw995fql0ihl1zqgf119vxr2c0ia7lr0-python3.14-beanhub-cli-3.0.1/bin/bh'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: beanhub_cli
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pytest.ini
plugins: asyncio-1.4.0, factoryboy-2.8.1, Faker-40.28.1, httpx-0.36.0, anyio-4.14.2, mock-3.15.1
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 12 items / 6 errors                                                  [0m

==================================== ERRORS ====================================
[31m[1m_________________ ERROR collecting tests/connect/test_dump.py __________________[0m
[31mImportError while importing test module '/build/source/tests/connect/test_dump.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/connect/test_dump.py:13: in <module>
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in <module>
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in <module>
    from .cli import cli
beanhub_cli/cli.py:5: in <module>
    from rich.logging import Console
E   ImportError: cannot import name 'Console' from 'rich.logging' (/nix/store/x8xh90z2yzkhskpbvnz42rng18shkpbf-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: 'console'?[0m
[31m[1m_________________ ERROR collecting tests/connect/test_sync.py __________________[0m
[31mImportError while importing test module '/build/source/tests/connect/test_sync.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/connect/test_sync.py:8: in <module>
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in <module>
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in <module>
    from .cli import cli
beanhub_cli/cli.py:5: in <module>
    from rich.logging import Console
E   ImportError: cannot import name 'Console' from 'rich.logging' (/nix/store/x8xh90z2yzkhskpbvnz42rng18shkpbf-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: 'console'?[0m
[31m[1m________________ ERROR collecting tests/forms/test_validator.py ________________[0m
[31mImportError while importing test module '/build/source/tests/forms/test_validator.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/forms/test_validator.py:13: in <module>
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in <module>
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in <module>
    from .cli import cli
beanhub_cli/cli.py:5: in <module>
    from rich.logging import Console
E   ImportError: cannot import name 'Console' from 'rich.logging' (/nix/store/x8xh90z2yzkhskpbvnz42rng18shkpbf-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: 'console'?[0m
[31m[1m__________________ ERROR collecting tests/inbox/test_dump.py ___________________[0m
[31mImportError while importing test module '/build/source/tests/inbox/test_dump.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/inbox/test_dump.py:20: in <module>
    from beanhub_cli.inbox.main import compute_missing_emails
beanhub_cli/inbox/main.py:57: in <module>
    from .cli import cli
beanhub_cli/inbox/cli.py:2: in <module>
    from ..cli import cli as root_cli
beanhub_cli/cli.py:5: in <module>
    from rich.logging import Console
E   ImportError: cannot import name 'Console' from 'rich.logging' (/nix/store/x8xh90z2yzkhskpbvnz42rng18shkpbf-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: 'console'?[0m
[31m[1m____________________ ERROR collecting tests/test_format.py _____________________[0m
[31mImportError while importing test module '/build/source/tests/test_format.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_format.py:6: in <module>
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in <module>
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in <module>
    from .cli import cli
beanhub_cli/cli.py:5: in <module>
    from rich.logging import Console
E   ImportError: cannot import name 'Console' from 'rich.logging' (/nix/store/x8xh90z2yzkhskpbvnz42rng18shkpbf-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: 'console'?[0m
[31m[1m_____________________ ERROR collecting tests/test_login.py _____________________[0m
[31mImportError while importing test module '/build/source/tests/test_login.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_login.py:14: in <module>
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in <module>
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in <module>
    from .cli import cli
beanhub_cli/cli.py:5: in <module>
    from rich.logging import Console
E   ImportError: cannot import name 'Console' from 'rich.logging' (/nix/store/x8xh90z2yzkhskpbvnz42rng18shkpbf-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: 'console'?[0m
[33m=============================== warnings summary ===============================[0m
tests/forms/app/conftest.py:11
  /build/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mERROR[0m tests/connect/test_dump.py
[31mERROR[0m tests/connect/test_sync.py
[31mERROR[0m tests/forms/test_validator.py
[31mERROR[0m tests/inbox/test_dump.py
[31mERROR[0m tests/test_format.py
[31mERROR[0m tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
[31m========================= [33m1 warning[0m, [31m[1m6 errors[0m[31m in 1.10s[0m[31m =========================[0m
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.11 (Zokor), 26.11.20260908.d6524aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/j0xsrr9a6dx6b4rf3lnzmak43ff82cs6-source`

### Notify maintainers

@fangpenlin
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
GitHub: https://github.com/NixOS/nixpkgs/issues/561941
