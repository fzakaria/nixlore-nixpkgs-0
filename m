From: "Orisphera" <Orisphera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.ruamel-yaml-clib
Date: Wed, 22 Apr 2026 07:34:01 +0000
Message-ID: <512284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512284
X-GitHub-Login: Orisphera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. `nix-shell python314Packages.ruamel-yaml-clib --run ""`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing python-remove-tests-dir-hook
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cpl9bgd9kg63vgi3dr5ifdgpcik0g1hb-hg-archive
source root is hg-archive
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "hg-archive/yaml_private.h"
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
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
Traceback (most recent call last):
  File "/nix/store/c984h6rqhidsf2xfg908c8cz1w6g1zwx-python3.14-pyproject-hooks-1.2.0/lib/py>
    main()
    ~~~~^^
  File "/nix/store/c984h6rqhidsf2xfg908c8cz1w6g1zwx-python3.14-pyproject-hooks-1.2.0/lib/py>
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/c984h6rqhidsf2xfg908c8cz1w6g1zwx-python3.14-pyproject-hooks-1.2.0/lib/py>
    return hook(config_settings)
  File "/nix/store/lv9z6s379qh4q4q6dr63lmavj02m5r60-python3.14-setuptools-80.9.0/lib/python>
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/lv9z6s379qh4q4q6dr63lmavj02m5r60-python3.14-setuptools-80.9.0/lib/python>
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/lv9z6s379qh4q4q6dr63lmavj02m5r60-python3.14-setuptools-80.9.0/lib/python>
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 79, in <module>
ImportError: cannot import name 'Str' from 'ast' (/nix/store/89xsb0xxs1d4drhd903kvrh79x8dz7>

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
```
### Additional context

This issue seems to stem from the fact that it pulls version 0.2.12 for Python 3.14 even though the repo has it pinned to 0.2.15 (and I couldn't find how it does this for specific Python versions)

UPD: Apparently, it also does so for Python 3.13. This makes it even weirder that I had this issue even with
```
    nixpkgs-direct.url = "github:NixOS/nixpkgs";

    ...

    tg-ws-proxy.inputs.nixpkgs.follows = "nixpkgs-direct";

```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.20260417.c7f4703`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"bizhawk, emacs, musnix, nixos-25.11, unstable"`
 - nixpkgs: `/nix/store/x6syzklc01b6hqdbf4dgs2ilg4gs21qh-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512284
