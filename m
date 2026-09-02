From: "mettavi" <mettavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: enabling rar support --> unrar/dll.hpp: No such file
Date: Wed, 02 Sep 2026 11:02:38 +0000
Message-ID: <559101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559101
X-GitHub-Login: mettavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

As per the nixos wiki, I am attempting to add `unrar` support to the calibre package like this:
```
        home.packages = with pkgs; [
          (calibre.override {
            # to open .cbr and .cbz files
            unrarSupport = true;
          })
        ];
```
However, recently, this stopped working. The version of `calibre` is 9.13. Now I get a build error:
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pbx6kndp14bs50sjc2n83lh253ihgj8a-unrardll-0.1.7.tar.gz
source root is unrardll-0.1.7
setting SOURCE_DATE_EPOCH to timestamp 1678351021 of file "unrardll-0.1.7/setup.cfg"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
setup.py build flags: ''
/nix/store/3zlx10nf4db20nvmiyylvkk9wrsbb3as-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: Setup>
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
creating build/lib.linux-x86_64-cpython-314/unrardll
copying src/unrardll/__init__.py -> build/lib.linux-x86_64-cpython-314/unrardll
running build_ext
building 'unrardll.unrar' extension
creating build/temp.linux-x86_64-cpython-314/src/unrardll
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -DSILENT=1 -DRARDLL=1 -DUNRAR=1 -D_UNIX=1 -I/nix/store/b5bpi6zf>
src/unrardll/wrapper.cpp:19:10: fatal error: unrar/dll.hpp: No such file or directory
   19 | #include <unrar/dll.hpp>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
error: command '/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/g++' failed with exit code 1
```
I notice there was a recent commit that made some changes: https://github.com/NixOS/nixpkgs/commit/a437cbec63f74801d7e8f361e91d3e7936bbe3b4

I am not sure if the problem is with the nixpkgs package or upstream, but I thought it was best to report here first.

Many thanks for any assistance.

### Steps to reproduce

1. Add the code above to your nix configuration to enable `unrar` support in calibre, like this:
```
 home.packages = with pkgs; [
          (calibre.override {
            # to open .cbr and .cbz files
            unrarSupport = true;
          })
        ];
```
2. Use the `nixos-unstable` channel as the default source for `nixpkgs`, rev. `83199d0d373dd3ac2b9a1996b1d0263f76ab7a4c`

3. Run `sudo nixos-rebuild switch`

4. Observe the error reported above. The build errors out.

### Expected behaviour

The calibre package should be installed with unrar support without a build error.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.2-cachyos, NixOS, 26.11 (Zokor), 26.11.20260828.83199d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/mfaj27iam74lx445ppslfjnb0nsz7ww8-source`
```
### Notify maintainers

@GaetanLepage @pSub @sempiternal-aurora
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559101
