From: "markasoftware-tc" <markasoftware-tc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.angr
Date: Thu, 19 Mar 2026 18:19:59 +0000
Message-ID: <501379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501379
X-GitHub-Login: markasoftware-tc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Eg, `nix-shell -p python312Packages.angr` or `nix-shell -p python313Packages.angr`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

python313Packages.angr

    https://hydra.nixos.org/build/322403172
    https://hydra.nixos.org/build/322403174
    https://hydra.nixos.org/build/322403173
    https://hydra.nixos.org/build/322403170

python314Packages.angr

    https://hydra.nixos.org/build/322442941
    https://hydra.nixos.org/build/322442957
    https://hydra.nixos.org/build/322442944
    https://hydra.nixos.org/build/322442940

### Relevant log output
```console
this derivation will be built:
  /nix/store/9xsjg87a3a4gwp1kr8ra1jv3s0f6izb8-python3.13-angr-9.2.193.drv
building '/nix/store/9xsjg87a3a4gwp1kr8ra1jv3s0f6izb8-python3.13-angr-9.2.193.drv'...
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
Running phase: unpackPhase
unpacking source archive /nix/store/pjgnfxa046x6xl5c0ajdmfbhj3d15xc1-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/utils/test_segment_list.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
Traceback (most recent call last):
  File "<string>", line 18, in <module>
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'setuptools_rust'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
    ~~~~^^
  File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 20, in <module>
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
error: Cannot build '/nix/store/9xsjg87a3a4gwp1kr8ra1jv3s0f6izb8-python3.13-angr-9.2.193.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/21ww3bpr2kyb5wyq9g15dgc1bgkmh8d5-python3.13-angr-9.2.193
         /nix/store/9rly90jzk4ypq2qjkp8s8ajf4m11kkip-python3.13-angr-9.2.193-dist
       Last 25 log lines:
       >
       > The above exception was the direct cause of the following exception:
       >
       > Traceback (most recent call last):
       >   File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
       >     json_out["return_val"] = hook(**hook_input["kwargs"])
       >                              ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
       >     return hook(config_settings)
       >   File "/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 333, in get_requires_for_build_wheel
       >     return self._get_build_requires(config_settings, requirements=[])
       >            ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
       >     self.run_setup()
       >     ~~~~~~~~~~~~~~^^
       >   File "/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
       >     exec(code, locals())
       >     ~~~~^^^^^^^^^^^^^^^^
       >   File "<string>", line 20, in <module>
       > Exception: angr requires setuptools-rust to build
       >
       > ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
       For full logs, run:
         nix log /nix/store/9xsjg87a3a4gwp1kr8ra1jv3s0f6izb8-python3.13-angr-9.2.193.drv
```
### Additional context

The Rust component (added about a year ago) is not handled properly (needs rust-setuptools and friends). Annoyingly, [there is no Cargo.lock](https://github.com/angr/angr/tree/e665ec48d2693717e072b9e52f7561a4a272057d/native/angr) upstream; I've opened an issue there: https://github.com/angr/angr/issues/6264

Also tagging my personal account so I get notified: @markasoftware

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-14-generic, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/brbsh6jmfirfybqbk11a6hjaci3k9m91-nixpkgs/nixpkgs`

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501379
