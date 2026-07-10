From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: arandr
Date: Fri, 10 Jul 2026 13:58:01 +0000
Message-ID: <540354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540354
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- have arandr in your config
-update to latest nixpkgs unstable
- rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336873235

### Relevant log output
```console
arandr> building '/nix/store/ys3wv2li0jypd6n7d42wxd2gj453dvmm-arandr-0.1.11.drv' on 'ssh://nixBuild@builder'
copying 0 paths
arandr> Sourcing python-remove-tests-dir-hook
arandr> Sourcing python-catch-conflicts-hook.sh
arandr> Sourcing python-remove-bin-bytecode-hook.sh
arandr> Sourcing pypa-build-hook
arandr> Using pypaBuildPhase
arandr> Sourcing python-runtime-deps-check-hook
arandr> Using pythonRuntimeDepsCheckHook
arandr> Sourcing pypa-install-hook
arandr> Using pypaInstallPhase
arandr> Sourcing python-imports-check-hook.sh
arandr> Using pythonImportsCheckPhase
arandr> Sourcing python-namespaces-hook
arandr> Sourcing python-catch-conflicts-hook.sh
arandr> Running phase: unpackPhase
arandr> unpacking source archive /nix/store/2adfp9g64j4gh9bdk76bkfnwd8c9agmz-source
arandr> source root is source
arandr> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/unxrandr"
arandr> Running phase: patchPhase
arandr> applying patch /nix/store/w5yl4ap9nk90y2y2brbsj0l9rf700ams-gzip-timestamp-fix.patch
arandr> patching file setup.py
arandr> Hunk #1 succeeded at 111 with fuzz 2.
arandr> Running phase: updateAutotoolsGnuConfigScriptsPhase
arandr> Running phase: configurePhase
arandr> no configure script, doing nothing
arandr> Running phase: buildPhase
arandr> Executing pypaBuildPhase
arandr> Creating a wheel...
arandr> pypa build flags: --no-isolation --outdir dist/ --wheel
arandr> * Getting build dependencies for wheel...
arandr> <string>:30: DeprecationWarning: dep_util is Deprecated. Use functions from setuptools instead.
arandr> * Building wheel...
arandr> <string>:30: DeprecationWarning: dep_util is Deprecated. Use functions from setuptools instead.
arandr> Traceback (most recent call last):
arandr>   File "/nix/store/48azs8q3m2gc3vgrjlb2i89c12klzsna-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
arandr>     main()
arandr>     ~~~~^^
arandr>   File "/nix/store/48azs8q3m2gc3vgrjlb2i89c12klzsna-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
arandr>     json_out["return_val"] = hook(**hook_input["kwargs"])
arandr>                              ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
arandr>   File "/nix/store/48azs8q3m2gc3vgrjlb2i89c12klzsna-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
arandr>     return _build_backend().build_wheel(
arandr>            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
arandr>         wheel_directory, config_settings, metadata_directory
arandr>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
arandr>     )
arandr>     ^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py", line 438, in build_wheel
arandr>     return _build(['bdist_wheel'])
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py", line 429, in _build
arandr>     return self._build_with_temp_dir(
arandr>            ~~~~~~~~~~~~~~~~~~~~~~~~~^
arandr>         cmd,
arandr>         ^^^^
arandr>     ...<3 lines>...
arandr>         self._arbitrary_args(config_settings),
arandr>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
arandr>     )
arandr>     ^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py", line 410, in _build_with_temp_dir
arandr>     self.run_setup()
arandr>     ~~~~~~~~~~~~~~^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py", line 520, in run_setup
arandr>     super().run_setup(setup_script=setup_script)
arandr>     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py", line 317, in run_setup
arandr>     exec(code, locals())
arandr>     ~~~~^^^^^^^^^^^^^^^^
arandr>   File "<string>", line 238, in <module>
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/core.py", line 186, in setup
arandr>     return run_commands(dist)
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/core.py", line 202, in run_commands
arandr>     dist.run_commands()
arandr>     ~~~~~~~~~~~~~~~~~^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/dist.py", line 1000, in run_commands
arandr>     self.run_command(cmd)
arandr>     ~~~~~~~~~~~~~~~~^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/dist.py", line 1107, in run_command
arandr>     super().run_command(command)
arandr>     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/dist.py", line 1019, in run_command
arandr>     cmd_obj.run()
arandr>     ~~~~~~~~~~~^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/command/bdist_wheel.py", line 370, in run
arandr>     self.run_command("build")
arandr>     ~~~~~~~~~~~~~~~~^^^^^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/cmd.py", line 341, in run_command
arandr>     self.distribution.run_command(command)
arandr>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/dist.py", line 1107, in run_command
arandr>     super().run_command(command)
arandr>     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/dist.py", line 1019, in run_command
arandr>     cmd_obj.run()
arandr>     ~~~~~~~~~~~^^
arandr>   File "<string>", line 203, in run
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/command/build.py", line 135, in run
arandr>     self.run_command(cmd_name)
arandr>     ~~~~~~~~~~~~~~~~^^^^^^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/cmd.py", line 341, in run_command
arandr>     self.distribution.run_command(command)
arandr>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/dist.py", line 1107, in run_command
arandr>     super().run_command(command)
arandr>     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
arandr>   File "/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/_distutils/dist.py", line 1019, in run_command
arandr>     cmd_obj.run()
arandr>     ~~~~~~~~~~~^^
arandr>   File "<string>", line 113, in run
arandr> AttributeError: 'build_man' object has no attribute 'dry_run'
arandr>
arandr> ERROR Backend subprocess exited when trying to invoke build_wheel
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/wf10bxvk5l480zbbpsgf5by77xy7978p-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540354
