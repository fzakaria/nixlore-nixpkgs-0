From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-sphinx-prompt-1.10.2
Date: Mon, 23 Feb 2026 22:23:12 +0000
Message-ID: <493470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493470
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

* try and build python3.13-sphinx-prompt-1.10.2 from current nixpkgs git master (e.g. 443a16aecf6bd020a82c8f6ca1149d82f3d76df0)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321444234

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
unpacking source archive /nix/store/9mqsillfxgmp38fjgv0kvv7hk20csw5p-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_sphinx_prompt.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 1.10.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Traceback (most recent call last):
  File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
    ~~~~^^
  File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        wheel_directory, config_settings, metadata_directory
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/api.py", line 58, in build_wheel
    return WheelBuilder.make_in(
           ~~~~~~~~~~~~~~~~~~~~^
        poetry,
        ^^^^^^^
    ...<2 lines>...
        config_settings=config_settings,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py", line 95, in make_in
    wb.build(target_dir=directory)
    ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py", line 135, in build
    self._copy_module(zip_file)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py", line 307, in _copy_module
    to_add = self.find_files_to_add()
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/builders/builder.py", line 157, in find_files_to_add
    for include in self._module.includes:
                   ^^^^^^^^^^^^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/functools.py", line 1025, in __get__
    val = self.func(instance)
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/builders/builder.py", line 70, in _module
    return Module(
        self._package.name,
    ...<2 lines>...
        includes=includes,
    )
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/utils/module.py", line 76, in __init__
    PackageInclude(
    ~~~~~~~~~~~~~~^
        self._path,
        ^^^^^^^^^^^
    ...<3 lines>...
        target=package.get("to"),
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/utils/package_include.py", line 31, in __init__
    self.check_elements()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-core-2.3.0/lib/python3.13/site-packages/poetry/core/masonry/utils/package_include.py", line 72, in check_elements
    raise ValueError(
        f"{self._base / self._include} does not contain any element"
    )
ValueError: /build/source/sphinx-prompt does not contain any element

ERROR Backend subprocess exited when trying to invoke build_wheel
```
### Additional context

tried to build on x86-84 nixos

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.git.0ccffdeb46f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qjr1fm8hzppvjmmhk4slxxpa9iv3djfd-lix-2.94.0/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@KAction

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493470
