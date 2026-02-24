From: "JaxTheWolf" <JaxTheWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anki
Date: Tue, 24 Feb 2026 17:41:03 +0000
Message-ID: <493728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493728
X-GitHub-Login: JaxTheWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

For a couple days now this package is failing to compile on unstable and unstable-small.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322265982

### Relevant log output
```console
anki> ==================================== ERRORS ====================================
anki> ____________________ ERROR collecting tests/test_addons.py _____________________
anki> ImportError while importing test module '/build/source/qt/tests/test_addons.py'.
anki> Hint: make sure your test modules/packages have valid Python names.
anki> Traceback:
anki> /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
anki>     return _bootstrap._gcd_import(name[level:], package, level)
anki>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
anki> qt/tests/test_addons.py:10: in <module>
anki>     from aqt.addons import AddonManager, package_name_valid
anki> qt/aqt/__init__.py:65: in <module>
anki>     from aqt import gui_hooks
anki> qt/aqt/gui_hooks.py:11: in <module>
anki>     from _aqt.hooks import *
anki> out/qt/_aqt/hooks.py:18: in <module>
anki>     from aqt.qt import QDialog, QEvent, QMenu, QModelIndex, QWidget, QMimeData
anki> qt/aqt/qt/__init__.py:19: in <module>
anki>     from .qt6 import *
anki> qt/aqt/qt/qt6.py:17: in <module>
anki>     from PyQt6.QtWebChannel import QWebChannel
anki> E   ImportError: libQt6WebChannel.so.6: cannot open shared object file: No such file or directory
anki> =========================== short test summary info ============================
anki> ERROR qt/tests/test_addons.py
anki> !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
anki> =============================== 1 error in 0.41s ===============================
error: Cannot build '/nix/store/fmg0fp3n0rfyy3c045bddnnzywdcrwjn-anki-25.09.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/087a4gdf8q99721nl6dmmsff8b1bppr4-anki-25.09.2-man
         /nix/store/2whdvx5fpwf6r9f22k9zw3xsx1r8jv71-anki-25.09.2-doc
         /nix/store/f85s25g2n7x26x0b4m8kfma27bn46gjy-anki-25.09.2-lib
         /nix/store/r747gg5ll5b985m77p3y99lv7hpya9f3-anki-25.09.2
       Last 25 log lines:
       > ==================================== ERRORS ====================================
       > ____________________ ERROR collecting tests/test_addons.py _____________________
       > ImportError while importing test module '/build/source/qt/tests/test_addons.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > qt/tests/test_addons.py:10: in <module>
       >     from aqt.addons import AddonManager, package_name_valid
       > qt/aqt/__init__.py:65: in <module>
       >     from aqt import gui_hooks
       > qt/aqt/gui_hooks.py:11: in <module>
       >     from _aqt.hooks import *
       > out/qt/_aqt/hooks.py:18: in <module>
       >     from aqt.qt import QDialog, QEvent, QMenu, QModelIndex, QWidget, QMimeData
       > qt/aqt/qt/__init__.py:19: in <module>
       >     from .qt6 import *
       > qt/aqt/qt/qt6.py:17: in <module>
       >     from PyQt6.QtWebChannel import QWebChannel
       > E   ImportError: libQt6WebChannel.so.6: cannot open shared object file: No such file or directory
       > =========================== short test summary info ============================
       > ERROR qt/tests/test_addons.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > =============================== 1 error in 0.41s ===============================
       For full logs, run:
         nix log /nix/store/fmg0fp3n0rfyy3c045bddnnzywdcrwjn-anki-25.09.2.drv
error: Cannot build '/nix/store/kxjxgif6hqr7pmi0fp89p790raqzdqrh-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hzwim4bjjp5xs663cgvl4qn90wldri5f-system-path
error: Cannot build '/nix/store/p2zhw58r211930acibqpbfhsxy4g405d-nixos-system-epiquev2-26.05.20260223.2fc6539.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ipvspam1qbffwp4r8m7bb0p4cd5sxjbb-nixos-system-epiquev2-26.05.20260223.2fc6539
┏━ 3 Errors: 
 ⋮ 
┃        > qt/tests/test_addons.py:10: in <module>
┃        >     from aqt.addons import AddonManager, package_name_valid
┃        > qt/aqt/__init__.py:65: in <module>
┃        >     from aqt import gui_hooks
┃        > qt/aqt/gui_hooks.py:11: in <module>
┃        >     from _aqt.hooks import *
┃        > out/qt/_aqt/hooks.py:18: in <module>
┃        >     from aqt.qt import QDialog, QEvent, QMenu, QModelIndex, QWidget, QMimeData
┃        > qt/aqt/qt/__init__.py:19: in <module>
┃        >     from .qt6 import *
┃        > qt/aqt/qt/qt6.py:17: in <module>
┃        >     from PyQt6.QtWebChannel import QWebChannel
┃        > E   ImportError: libQt6WebChannel.so.6: cannot open shared object file: No such file or directory
┃        > =========================== short test summary info ============================
┃        > ERROR qt/tests/test_addons.py
┃        > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
┃        > =============================== 1 error in 0.41s ===============================
┃        For full logs, run:
┃          nix log /nix/store/fmg0fp3n0rfyy3c045bddnnzywdcrwjn-anki-25.09.2.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260222.aaf43e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lzlad3lryg3a6hh16r2fgw6lswyc2mh9-source`

### Notify maintainers

@euank @junestepp @oxij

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493728
