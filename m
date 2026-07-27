From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.xstatic-*: pin to setuptools_80 to fix build
Date: Mon, 27 Jul 2026 06:59:56 +0000
Message-ID: <546199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546199
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xstatic-*` packages are failing to build due to setuptools 83 removing `pkgs_resources`:
```bash
python3.14-xstatic> Running phase: buildPhase
python3.14-xstatic> Executing pypaBuildPhase
python3.14-xstatic> Creating a wheel...
python3.14-xstatic> pypa build flags: --no-isolation --outdir dist/ --wheel
python3.14-xstatic> * Getting build dependencies for wheel...
python3.14-xstatic> Traceback (most recent call last):
python3.14-xstatic>   File "/nix/store/gxrvc2gq4kzz54dqi1mlqw7h4zy4l6aw-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
python3.14-xstatic>     main()
python3.14-xstatic>     ~~~~^^
python3.14-xstatic>   File "/nix/store/gxrvc2gq4kzz54dqi1mlqw7h4zy4l6aw-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
python3.14-xstatic>     json_out["return_val"] = hook(**hook_input["kwargs"])
python3.14-xstatic>                              ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
python3.14-xstatic>   File "/nix/store/gxrvc2gq4kzz54dqi1mlqw7h4zy4l6aw-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
python3.14-xstatic>     return hook(config_settings)
python3.14-xstatic>   File "/nix/store/xv8alksljvbyk0mrbf9xvl16ygx27ajn-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py", line 333, in get_requires_for_build_wheel
python3.14-xstatic>     return self._get_build_requires(config_settings, requirements=[])
python3.14-xstatic>            ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.14-xstatic>   File "/nix/store/xv8alksljvbyk0mrbf9xvl16ygx27ajn-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
python3.14-xstatic>     self.run_setup()
python3.14-xstatic>     ~~~~~~~~~~~~~~^^
python3.14-xstatic>   File "/nix/store/xv8alksljvbyk0mrbf9xvl16ygx27ajn-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py", line 520, in run_setup
python3.14-xstatic>     super().run_setup(setup_script=setup_script)
python3.14-xstatic>     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.14-xstatic>   File "/nix/store/xv8alksljvbyk0mrbf9xvl16ygx27ajn-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py", line 317, in run_setup
python3.14-xstatic>     exec(code, locals())
python3.14-xstatic>     ~~~~^^^^^^^^^^^^^^^^
python3.14-xstatic>   File "<string>", line 11, in <module>
python3.14-xstatic> ModuleNotFoundError: No module named 'pkg_resources'
python3.14-xstatic> 
python3.14-xstatic> TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
python3.14-xstatic> ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
```
## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546199
base-commit: 445681e1dc83689cdfa84c5552d78627a9bac497
