From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314.nest-asyncio
Date: Fri, 26 Dec 2025 21:24:50 +0000
Message-ID: <474439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474439
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Create flake for devshell to build several python packages
```
      pythonEnv =
        pkgs:
        pkgs.python314.withPackages (
          p: with p; [
            customtkinter
            pyodbc
            fastapi
            unicorn
            python-dotenv
            pip
            pyinstaller
            tkinter

            # Formatter Stuff
            (black.overrideAttrs (old: {
              propagatedBuildInputs = old.propagatedBuildInputs ++ [
                ipython
                tokenize-rt
              ];
            }))
            jupyter
          ]
        );
```
2. Reload devshell environment with `direnv reload`
3. Failure occurs

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
got build log for '/nix/store/q9zbihm96crbcxyfv08pjl3h0gi6rjj7-python3.14-nest-asyncio-1.6.0.drv' from 'daemon'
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
unpacking source archive /nix/store/21rwdzd015i2qy8i6z6nf6hdsv8z8bvb-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/nest_test.py"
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
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 1.6.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/rwf2chkrj4s042g5arjz5hgw58r8zl76-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating nest_asyncio.egg-info
writing nest_asyncio.egg-info/PKG-INFO
writing dependency_links to nest_asyncio.egg-info/dependency_links.txt
writing top-level names to nest_asyncio.egg-info/top_level.txt
writing manifest file 'nest_asyncio.egg-info/SOURCES.txt'
reading manifest file 'nest_asyncio.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'nest_asyncio.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/rwf2chkrj4s042g5arjz5hgw58r8zl76-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib
copying nest_asyncio.py -> build/lib
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
copying build/lib/nest_asyncio.py -> build/bdist.linux-x86_64/wheel/.
running install_egg_info
running egg_info
writing nest_asyncio.egg-info/PKG-INFO
writing dependency_links to nest_asyncio.egg-info/dependency_links.txt
writing top-level names to nest_asyncio.egg-info/top_level.txt
reading manifest file 'nest_asyncio.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'nest_asyncio.egg-info/SOURCES.txt'
Copying nest_asyncio.egg-info to build/bdist.linux-x86_64/wheel/./nest_asyncio-1.6.0-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/nest_asyncio-1.6.0.dist-info/WHEEL
creating '/build/source/dist/.tmp-18n1c8f4/nest_asyncio-1.6.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'nest_asyncio.py'
adding 'nest_asyncio-1.6.0.dist-info/licenses/LICENSE'
adding 'nest_asyncio-1.6.0.dist-info/METADATA'
adding 'nest_asyncio-1.6.0.dist-info/WHEEL'
adding 'nest_asyncio-1.6.0.dist-info/top_level.txt'
adding 'nest_asyncio-1.6.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built nest_asyncio-1.6.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nest_asyncio-1.6.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed nest_asyncio-1.6.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/j3y33ry1yni0cgf6i82i13hn37iz4krq-python3.14-nest-asyncio-1.6.0
checking for references to /build/ in /nix/store/j3y33ry1yni0cgf6i82i13hn37iz4krq-python3.14-nest-asyncio-1.6.0...
patching script interpreter paths in /nix/store/j3y33ry1yni0cgf6i82i13hn37iz4krq-python3.14-nest-asyncio-1.6.0
stripping (with command strip and flags -S -p) in  /nix/store/j3y33ry1yni0cgf6i82i13hn37iz4krq-python3.14-nest-asyncio-1.6.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/5k06mqsk78pss5fvpkhw5mk4bdan3h1h-python3.14-nest-asyncio-1.6.0-dist
checking for references to /build/ in /nix/store/5k06mqsk78pss5fvpkhw5mk4bdan3h1h-python3.14-nest-asyncio-1.6.0-dist...
patching script interpreter paths in /nix/store/5k06mqsk78pss5fvpkhw5mk4bdan3h1h-python3.14-nest-asyncio-1.6.0-dist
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
Check whether the following modules can be imported: nest_asyncio
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.0, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ... 
collected 6 items                                                              

tests/nest_test.py ....F.                                                [100%]

=================================== FAILURES ===================================
____________________________ NestTest.test_timeout _____________________________

self = <tests.nest_test.NestTest testMethod=test_timeout>

    def test_timeout(self):
    
        async def f1():
            await asyncio.sleep(0.1)
    
        async def f2():
            asyncio.run(asyncio.wait_for(f1(), 0.01))
    
        with self.assertRaises(asyncio.TimeoutError):
>           self.loop.run_until_complete(f2())

tests/nest_test.py:74: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
nest_asyncio.py:98: in run_until_complete
    return f.result()
           ^^^^^^^^^^
/nix/store/wdy7s7czyykvdw8bzjsy6rzhlsnqmw09-python3-3.14.0/lib/python3.14/asyncio/futures.py:208: in result
    raise self._exception.with_traceback(self._exception_tb)
/nix/store/wdy7s7czyykvdw8bzjsy6rzhlsnqmw09-python3-3.14.0/lib/python3.14/asyncio/tasks.py:289: in __step_run_and_handle_result
    result = coro.send(None)
             ^^^^^^^^^^^^^^^
tests/nest_test.py:71: in f2
    asyncio.run(asyncio.wait_for(f1(), 0.01))
nest_asyncio.py:30: in run
    return loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nest_asyncio.py:98: in run_until_complete
    return f.result()
           ^^^^^^^^^^
/nix/store/wdy7s7czyykvdw8bzjsy6rzhlsnqmw09-python3-3.14.0/lib/python3.14/asyncio/futures.py:208: in result
    raise self._exception.with_traceback(self._exception_tb)
/nix/store/wdy7s7czyykvdw8bzjsy6rzhlsnqmw09-python3-3.14.0/lib/python3.14/asyncio/tasks.py:289: in __step_run_and_handle_result
    result = coro.send(None)
             ^^^^^^^^^^^^^^^
/nix/store/wdy7s7czyykvdw8bzjsy6rzhlsnqmw09-python3-3.14.0/lib/python3.14/asyncio/tasks.py:487: in wait_for
    async with timeouts.timeout(timeout):
               ^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    async def __aenter__(self) -> "Timeout":
        if self._state is not _State.CREATED:
            raise RuntimeError("Timeout has already been entered")
        task = tasks.current_task()
        if task is None:
>           raise RuntimeError("Timeout should be used inside a task")
E           RuntimeError: Timeout should be used inside a task

/nix/store/wdy7s7czyykvdw8bzjsy6rzhlsnqmw09-python3-3.14.0/lib/python3.14/asyncio/timeouts.py:88: RuntimeError
=============================== warnings summary ===============================
tests/nest_test.py::NestTest::test_contextvars
tests/nest_test.py::NestTest::test_ensure_future_with_run_until_complete
tests/nest_test.py::NestTest::test_ensure_future_with_run_until_complete_with_wait
tests/nest_test.py::NestTest::test_nesting
tests/nest_test.py::NestTest::test_timeout
tests/nest_test.py::NestTest::test_two_run_until_completes_in_one_outer_loop
  /build/source/nest_asyncio.py:71: DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated and slated for removal in Python 3.16
    policy = events.get_event_loop_policy()

tests/nest_test.py::NestTest::test_timeout
  /nix/store/wdy7s7czyykvdw8bzjsy6rzhlsnqmw09-python3-3.14.0/lib/python3.14/traceback.py:271: RuntimeWarning: coroutine 'NestTest.test_timeout.<locals>.f1' was never awaited
    tb.tb_frame.clear()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/nest_test.py::NestTest::test_two_run_until_completes_in_one_outer_loop
  /build/source/nest_asyncio.py:40: DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated and slated for removal in Python 3.16
    loop = events.get_event_loop_policy().get_event_loop()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/nest_test.py::NestTest::test_timeout - RuntimeError: Timeout should be used inside a task
=================== 1 failed, 5 passed, 8 warnings in 0.32s ====================

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20251215.c8cfcd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05, nixos-wsl-25.05.tar.gz"`
 - nixpkgs: `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474439
