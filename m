From: "elai-nya" <elai-nya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.virtualenv-clone
Date: Fri, 10 Jul 2026 13:41:41 +0000
Message-ID: <540347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540347
X-GitHub-Login: elai-nya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Build a package that depends on python314Packages.virtualenv-clone or use nix-shell -p python314Packages.virtualenv-clone

2. Package fails with failed tests/test_virtualenv_clone.py

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nix-shell -p python314Packages.virtualenv-clone
fetching path input 'path:/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source'
this derivation will be built:
  /nix/store/ds5qjcgihqwflisy49hjj7zhsrff32r7-python3.14-virtualenv-clone-0.5.7.drv
building '/nix/store/ds5qjcgihqwflisy49hjj7zhsrff32r7-python3.14-virtualenv-clone-0.5.7.drv'...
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
unpacking source archive /nix/store/gsdb01p58al12dgibrbzl6gm76nsj76x-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
<string>:2: SetuptoolsDeprecationWarning: The test command is disabled and references to it are deprecated.
!!

        ********************************************************************************
        Please remove any references to `setuptools.command.test` in all supported versions of the affected package.

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.
        ********************************************************************************

!!
/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/dist.py:287: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating virtualenv_clone.egg-info
writing virtualenv_clone.egg-info/PKG-INFO
writing dependency_links to virtualenv_clone.egg-info/dependency_links.txt
writing entry points to virtualenv_clone.egg-info/entry_points.txt
writing top-level names to virtualenv_clone.egg-info/top_level.txt
writing manifest file 'virtualenv_clone.egg-info/SOURCES.txt'
reading manifest file 'virtualenv_clone.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'virtualenv_clone.egg-info/SOURCES.txt'
* Building wheel...
<string>:2: SetuptoolsDeprecationWarning: The test command is disabled and references to it are deprecated.
!!

        ********************************************************************************
        Please remove any references to `setuptools.command.test` in all supported versions of the affected package.

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.
        ********************************************************************************

!!
/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/dist.py:287: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib
copying clonevirtualenv.py -> build/lib
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
copying build/lib/clonevirtualenv.py -> build/bdist.linux-x86_64/wheel/.
running install_egg_info
running egg_info
writing virtualenv_clone.egg-info/PKG-INFO
writing dependency_links to virtualenv_clone.egg-info/dependency_links.txt
writing entry points to virtualenv_clone.egg-info/entry_points.txt
writing top-level names to virtualenv_clone.egg-info/top_level.txt
reading manifest file 'virtualenv_clone.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'virtualenv_clone.egg-info/SOURCES.txt'
Copying virtualenv_clone.egg-info to build/bdist.linux-x86_64/wheel/./virtualenv_clone-0.5.7-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/virtualenv_clone-0.5.7.dist-info/WHEEL
creating '/build/source/dist/.tmp-5d6t308s/virtualenv_clone-0.5.7-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'clonevirtualenv.py'
adding 'virtualenv_clone-0.5.7.dist-info/licenses/LICENSE'
adding 'virtualenv_clone-0.5.7.dist-info/METADATA'
adding 'virtualenv_clone-0.5.7.dist-info/WHEEL'
adding 'virtualenv_clone-0.5.7.dist-info/entry_points.txt'
adding 'virtualenv_clone-0.5.7.dist-info/top_level.txt'
adding 'virtualenv_clone-0.5.7.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built virtualenv_clone-0.5.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for virtualenv_clone-0.5.7-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed virtualenv_clone-0.5.7-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9mzr1i06mdym3rvngx9m02b732mq4w2l-python3.14-virtualenv-clone-0.5.7
checking for references to /build/ in /nix/store/9mzr1i06mdym3rvngx9m02b732mq4w2l-python3.14-virtualenv-clone-0.5.7...
patching script interpreter paths in /nix/store/9mzr1i06mdym3rvngx9m02b732mq4w2l-python3.14-virtualenv-clone-0.5.7
stripping (with command strip and flags -S -p) in  /nix/store/9mzr1i06mdym3rvngx9m02b732mq4w2l-python3.14-virtualenv-clone-0.5.7/lib /nix/store/9mzr1i06mdym3rvngx9m02b732mq4w2l-python3.14-virtualenv-clone-0.5.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/xrynvaxcx9m4qwrxgfg3jzmgp1gqwsm9-python3.14-virtualenv-clone-0.5.7-dist
checking for references to /build/ in /nix/store/xrynvaxcx9m4qwrxgfg3jzmgp1gqwsm9-python3.14-virtualenv-clone-0.5.7-dist...
patching script interpreter paths in /nix/store/xrynvaxcx9m4qwrxgfg3jzmgp1gqwsm9-python3.14-virtualenv-clone-0.5.7-dist
Rewriting #!/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/bin/python3.14 to #!/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6
wrapping `/nix/store/9mzr1i06mdym3rvngx9m02b732mq4w2l-python3.14-virtualenv-clone-0.5.7/bin/virtualenv-clone'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.6, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
collected 18 items                                                             

tests/test_dirmatch.py .                                                 [  5%]
tests/test_fixup_scripts.py ........                                     [ 50%]
tests/test_virtualenv_clone.py F....                                     [ 77%]
tests/test_virtualenv_sys.py ....                                        [100%]

=================================== FAILURES ===================================
___________________ TestVirtualenvClone.test_clone_contents ____________________

self = <tests.test_virtualenv_clone.TestVirtualenvClone testMethod=test_clone_contents>

    def test_clone_contents(self):
        """Walk the virtualenv and verify clonedenv contents"""
    
        sys.argv = ['virtualenv-clone', venv_path, clone_path]
        clonevirtualenv.main()
    
        version = clonevirtualenv._virtualenv_sys(venv_path)[0]
    
        for root, dirs, files in os.walk(venv_path):
            clone_root = root.replace(venv_path,clone_path)
            for dir_ in dirs:
                dir_in_clone = os.path.join(clone_root,dir_)
                assert os.path.exists(dir_in_clone),\
                    'Directory %s is missing from cloned virtualenv' % dir_
    
            for file_ in files:
                if file_.endswith('.pyc') or\
                    file_.endswith('.exe') or\
                    file_.endswith('.egg') or\
                    file_ in ['python', 'python%s' % version]:
                    # binarys fail reading and
                    # compiled will be recompiled
                    continue
    
                file_in_clone = os.path.join(clone_root,file_)
                assert os.path.exists(file_in_clone),\
                    'File %s is missing from cloned virtualenv' % file_
    
                if os.path.islink(file_in_clone):
                    target = os.readlink(file_in_clone)
                    assert venv_path != target
                    assert venv_path not in target
                    assert os.path.basename(venv_path) not in target
                    continue
    
                with open(file_in_clone, 'rb') as f:
                    lines = f.read().decode('utf-8')
>                   assert venv_path not in lines,\
                        'Found source path in cloned file %s' % file_in_clone
E                   AssertionError: Found source path in cloned file /build/tmp4yzfbpjr/clone_venv/pyvenv.cfg
E                   assert '/build/tmp4...pjr/srs_venv' not in 'home = /nix...python3.14\n'
E                     
E                     '/build/tmp4yzfbpjr/srs_venv' is contained here:
E                       irtualenv /build/tmp4yzfbpjr/srs_venv
E                       virtualenv = 21.2.4
E                       include-system-site-packages = false
E                       base-prefix = /nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6
E                       base-exec-prefix = /nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6
E                       base-executable = /nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/bin/python3.14

tests/test_virtualenv_clone.py:75: AssertionError
----------------------------- Captured stdout call -----------------------------
created virtual environment CPython3.14.6.final.0-64-x86_64 in 210ms
  creator CPython3Posix(dest=/build/tmp4yzfbpjr/srs_venv, clear=False, no_vcs_ignore=False, global=False)
  seeder FromAppData(download=False, pip=bundle, via=copy, app_data_dir=/build/tmp42295dod)
    added seed packages: pip==26.0.1
  activators BashActivator,CShellActivator,FishActivator,NushellActivator,PowerShellActivator,PythonActivator
=========================== short test summary info ============================
FAILED tests/test_virtualenv_clone.py::TestVirtualenvClone::test_clone_contents - AssertionError: Found source path in cloned file /build/tmp4yzfbpjr/clone_v...
======================== 1 failed, 17 passed in 19.73s =========================
error: builder for '/nix/store/ds5qjcgihqwflisy49hjj7zhsrff32r7-python3.14-virtualenv-clone-0.5.7.drv' failed with exit code 1;
```
### Additional context

Maybe associated with this

https://github.com/edwardgeorge/virtualenv-clone/issues/83

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/elaine/.config/nix/nix.conf:/nix/store/16dyn9l9jcad3vfg65p2k4k6qki2lx85-stylix-kde-config/nix/nix.conf:/home/elaine/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/elaine/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/elaine/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/elaine/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/n91kx462hfrhl34nrpk7n3xxycviwazb-lix-2.96.0-pre-20260408_bc9fb560ac2d/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540347
