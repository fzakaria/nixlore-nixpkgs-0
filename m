From: "kalmenn" <kalmenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pypy3Packages.fs
Date: Sun, 30 Nov 2025 20:19:53 +0000
Message-ID: <466651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466651
X-GitHub-Login: kalmenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `nix build nixpkgs#pypy3Packages.fs`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
# nix build nixpkgs#pypy3Packages.fs
this derivation will be built:
  /nix/store/hmw63d7m0mhk310vw74zvkil71d7ii7k-pypy3.11-fs-2.4.16.drv
building '/nix/store/hmw63d7m0mhk310vw74zvkil71d7ii7k-pypy3.11-fs-2.4.16.drv'...
error: builder for '/nix/store/hmw63d7m0mhk310vw74zvkil71d7ii7k-pypy3.11-fs-2.4.16.drv' failed with exit code 1;
       last 25 log lines:
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/5iw558bxdjzi0nkj3i3d355wzbyhyixy-fs-2.4.16.tar.gz
       > /nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.utf-8): No such file or directory
       > source root is fs-2.4.16
       > setting SOURCE_DATE_EPOCH to timestamp 1651483357 of file "fs-2.4.16/setup.cfg"
       > Running phase: patchPhase
       > substituteStream() in derivation pypy3.11-fs-2.4.16: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'tests/test_ftpfs.py')
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > /nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.utf-8): No such file or directory
       > debug: OperationError:
       > debug:  operror-type: Error
       > debug:  operror-value: unsupported locale setting
       For full logs, run:
         nix log /nix/store/hmw63d7m0mhk310vw74zvkil71d7ii7k-pypy3.11-fs-2.4.16.drv

# nix log /nix/store/hmw63d7m0mhk310vw74zvkil71d7ii7k-pypy3.11-fs-2.4.16.drv
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.utf-8): No such file or directory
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
unpacking source archive /nix/store/5iw558bxdjzi0nkj3i3d355wzbyhyixy-fs-2.4.16.tar.gz
/nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.utf-8): No such file or directory
source root is fs-2.4.16
setting SOURCE_DATE_EPOCH to timestamp 1651483357 of file "fs-2.4.16/setup.cfg"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation pypy3.11-fs-2.4.16: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'tests/test_ftpfs.py')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
/nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.utf-8): No such file or directory
debug: OperationError:
debug:  operror-type: Error
debug:  operror-value: unsupported locale setting
```

### Additional context

This is preventing me from building `fonttools` with pypy as the interpreter since `fs` seems to be a dependency of `fonttools`.

My machine uses nixos-25.05 but this issue is also present when I run `nix build github:nixos/nixpkgs/nixos-unstable#pypy3Packages.fs`

Also, I don't think this has any effect since I'm not doing an impure build, but I am already using the `en_US.UTF-8` locale on my system anyways:
```console
# locale 
LANG=en_US.UTF-8
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251113.3acb677`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zb9wscd33psnx104xs09qf5y0pn6ijah-source`

### Notify maintainers

@lovek323 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466651
