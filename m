From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pyqt6
Date: Fri, 06 Nov 2026 14:32:10 +0000
Message-ID: <584033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584033
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On aarch64-darwin:

1. Try to build pyqt6 on Darwin, e.g. `nix-build -A python314Packages.pyqt6`
2. See build failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350283333

### Relevant log output

The full logs are too long for GitHub's issue body, but here's the relevant phase:
```console
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: PyQt6 PyQt6.QtCore PyQt6.QtQml PyQt6.QtWidgets PyQt6.QtGui PyQt6.QtQuick PyQt6.QtWebSockets PyQt6.QtMultimedia PyQt6.QtPositioning PyQt6.QtTextToSpeech PyQt6.QtPdf
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 924, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 816, in module_from_spec
  File "<frozen importlib._bootstrap_external>", line 1057, in create_module
  File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
ImportError: dlopen(/nix/store/l51gjnzci9d288cp16xag7ygz2n1yfm3-python3.14-pyqt6-6.11.0/lib/python3.14/site-packages/PyQt6/QtCore.abi3.so, 0x0002): symbol not found in flat namespace '__ZN13QPyTableRange16staticMetaObjectE'
error: Cannot build '/nix/store/6v052mcwncsn0k5a2jqpxmq449dyx1ch-python3.14-pyqt6-6.11.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cqafdjgghnhnz1px4kwsw2dm73z5vk4x-python3.14-pyqt6-6.11.0-dev
         /nix/store/ghldvhagqqqx15j2miqgakrspsbyy101-python3.14-pyqt6-6.11.0-dist
         /nix/store/l51gjnzci9d288cp16xag7ygz2n1yfm3-python3.14-pyqt6-6.11.0
       Last 25 log lines:
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: PyQt6 PyQt6.QtCore PyQt6.QtQml PyQt6.QtWidgets PyQt6.QtGui PyQt6.QtQuick PyQt6.QtWebSockets PyQt6.QtMultimedia PyQt6.QtPositioning PyQt6.QtTextToSpeech PyQt6.QtPdf
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 924, in _load_unlocked
       >   File "<frozen importlib._bootstrap>", line 816, in module_from_spec
       >   File "<frozen importlib._bootstrap_external>", line 1057, in create_module
       >   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
       > ImportError: dlopen(/nix/store/l51gjnzci9d288cp16xag7ygz2n1yfm3-python3.14-pyqt6-6.11.0/lib/python3.14/site-packages/PyQt6/QtCore.abi3.so, 0x0002): symbol not found in flat namespace '__ZN13QPyTableRange16staticMetaObjectE'
       For full logs, run:
         nix log /nix/store/6v052mcwncsn0k5a2jqpxmq449dyx1ch-python3.14-pyqt6-6.11.0.drv
```
### Additional context

_No response_

### System metadata

(Note that this build failure was noticed directly in Nixpkgs and won't necessarily occur on the nixpkgs revision used by the system)

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.9) 2.34.8`
 - nixpkgs: `/nix/store/6nwzgfvznah5rg192x0hnl5ykchdgi59-source`

### Notify maintainers

@LunNova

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
GitHub: https://github.com/NixOS/nixpkgs/issues/584033
