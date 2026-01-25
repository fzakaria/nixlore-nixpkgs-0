From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mdformat
Date: Sun, 25 Jan 2026 11:15:46 +0000
Message-ID: <483613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483613
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Reproducible with https://github.com/sheeeng/nix/commit/bc7434a390a4b85b30934356fee217fd84b0af11 on `x86_64-darwin`, `x86_64-linux`, and `aarch64-darwin`.
```shell
sudo nix run github:lnl7/nix-darwin -- switch --flake ~/github/sheeeng/nix --print-build-logs 2>&1 | nix run nixpkgs#nix-output-monitor
```
```shell
sudo --preserve-env=SSH_AUTH_SOCK nixos-rebuild switch --print-build-logs --show-trace --flake ~/github/sheeeng/nix 2>&1 | nix run nixpkgs#nix-output-monitor
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$ Sourcing python-remove-tests-dir-hook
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
unpacking source archive /nix/store/4k657c23a5li3z7p7aphj8f0vnr8cwdc-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/utils.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating src/mdformat.egg-info
writing src/mdformat.egg-info/PKG-INFO
writing dependency_links to src/mdformat.egg-info/dependency_links.txt
writing entry points to src/mdformat.egg-info/entry_points.txt
writing requirements to src/mdformat.egg-info/requires.txt
writing top-level names to src/mdformat.egg-info/top_level.txt
writing manifest file 'src/mdformat.egg-info/SOURCES.txt'
reading manifest file 'src/mdformat.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'src/mdformat.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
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
creating build/lib/mdformat
copying src/mdformat/plugins.py -> build/lib/mdformat
copying src/mdformat/_api.py -> build/lib/mdformat
copying src/mdformat/_cli.py -> build/lib/mdformat
copying src/mdformat/__init__.py -> build/lib/mdformat
copying src/mdformat/_util.py -> build/lib/mdformat
copying src/mdformat/_conf.py -> build/lib/mdformat
copying src/mdformat/_compat.py -> build/lib/mdformat
copying src/mdformat/__main__.py -> build/lib/mdformat
creating build/lib/mdformat/renderer
copying src/mdformat/renderer/__init__.py -> build/lib/mdformat/renderer
copying src/mdformat/renderer/_context.py -> build/lib/mdformat/renderer
copying src/mdformat/renderer/_util.py -> build/lib/mdformat/renderer
copying src/mdformat/renderer/typing.py -> build/lib/mdformat/renderer
copying src/mdformat/renderer/_tree.py -> build/lib/mdformat/renderer
creating build/lib/mdformat/codepoints
copying src/mdformat/codepoints/_unicode_whitespace.py -> build/lib/mdformat/codepoints
copying src/mdformat/codepoints/_unicode_punctuation.py -> build/lib/mdformat/codepoints
copying src/mdformat/codepoints/__init__.py -> build/lib/mdformat/codepoints
running egg_info
writing src/mdformat.egg-info/PKG-INFO
writing dependency_links to src/mdformat.egg-info/dependency_links.txt
writing entry points to src/mdformat.egg-info/entry_points.txt
writing requirements to src/mdformat.egg-info/requires.txt
writing top-level names to src/mdformat.egg-info/top_level.txt
reading manifest file 'src/mdformat.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'src/mdformat.egg-info/SOURCES.txt'
copying src/mdformat/py.typed -> build/lib/mdformat
installing to build/bdist.macosx-14.0-x86_64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-x86_64/wheel
creating build/bdist.macosx-14.0-x86_64/wheel/mdformat
copying build/lib/mdformat/plugins.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
creating build/bdist.macosx-14.0-x86_64/wheel/mdformat/renderer
copying build/lib/mdformat/renderer/__init__.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat/renderer
copying build/lib/mdformat/renderer/_context.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat/renderer
copying build/lib/mdformat/renderer/_util.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat/renderer
copying build/lib/mdformat/renderer/typing.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat/renderer
copying build/lib/mdformat/renderer/_tree.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat/renderer
copying build/lib/mdformat/_api.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
copying build/lib/mdformat/_cli.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
creating build/bdist.macosx-14.0-x86_64/wheel/mdformat/codepoints
copying build/lib/mdformat/codepoints/_unicode_whitespace.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat/codepoints
copying build/lib/mdformat/codepoints/_unicode_punctuation.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat/codepoints
copying build/lib/mdformat/codepoints/__init__.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat/codepoints
copying build/lib/mdformat/__init__.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
copying build/lib/mdformat/_util.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
copying build/lib/mdformat/_conf.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
copying build/lib/mdformat/py.typed -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
copying build/lib/mdformat/_compat.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
copying build/lib/mdformat/__main__.py -> build/bdist.macosx-14.0-x86_64/wheel/./mdformat
running install_egg_info
Copying src/mdformat.egg-info to build/bdist.macosx-14.0-x86_64/wheel/./mdformat-0.7.22-py3.13.egg-info
running install_scripts
creating build/bdist.macosx-14.0-x86_64/wheel/mdformat-0.7.22.dist-info/WHEEL
creating '/nix/var/nix/builds/nix-44625-1133447774/source/dist/.tmp-adkki_op/mdformat-0.7.22-py3-none-any.whl' and adding 'build/bdist.macosx-14.0-x86_64/wheel' to it
adding 'mdformat/__init__.py'
adding 'mdformat/__main__.py'
adding 'mdformat/_api.py'
adding 'mdformat/_cli.py'
adding 'mdformat/_compat.py'
adding 'mdformat/_conf.py'
adding 'mdformat/_util.py'
adding 'mdformat/plugins.py'
adding 'mdformat/py.typed'
adding 'mdformat/codepoints/__init__.py'
adding 'mdformat/codepoints/_unicode_punctuation.py'
adding 'mdformat/codepoints/_unicode_whitespace.py'
adding 'mdformat/renderer/__init__.py'
adding 'mdformat/renderer/_context.py'
adding 'mdformat/renderer/_tree.py'
adding 'mdformat/renderer/_util.py'
adding 'mdformat/renderer/typing.py'
adding 'mdformat-0.7.22.dist-info/licenses/LICENSE'
adding 'mdformat-0.7.22.dist-info/METADATA'
adding 'mdformat-0.7.22.dist-info/WHEEL'
adding 'mdformat-0.7.22.dist-info/entry_points.txt'
adding 'mdformat-0.7.22.dist-info/top_level.txt'
adding 'mdformat-0.7.22.dist-info/RECORD'
removing build/bdist.macosx-14.0-x86_64/wheel
[1m[92mSuccessfully built [4mmdformat-0.7.22-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mdformat-0.7.22-py3-none-any.whl
  - markdown-it-py<4.0.0,>=1.0.0 not satisfied by version 4.0.0
```
### Additional context

_No response_

### System metadata
```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"x86_64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`
```
```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown                                   
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260120.ed142ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/0fss98zylksrdnrqsws3ml39y5lwzvxj-source`
```
```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown   
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/fky7wjvjv3dwrivwjssk4mxgcvkhlxir-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483613
