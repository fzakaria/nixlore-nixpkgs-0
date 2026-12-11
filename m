From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnuradio: blocked by pyqtgraph build failure
Date: Fri, 11 Dec 2026 08:01:20 +0000
Message-ID: <600665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600665
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211080120.neBMm5sGjGjm42XKXpuLCI6o66DNoZ5tLm-R5eb3TVk@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

pyqtgraph build failure (https://github.com/NixOS/nixpkgs/issues/599862) blocks building gnuradio.

### Steps to reproduce

```
$ git checkout release-26.11
$ git rev-parse HEAD
b9fb6251be61a49729c32c118e231c5136915570
$ nix-build -A gnuradio
[...]
=========================== short test summary info ============================
FAILED tests/test_functions.py::test_arrayToQPath[xs26-ys26-connect26-expected26] - assert False
FAILED tests/test_functions.py::test_arrayToQPath[xs27-ys27-connect27-expected27] - assert False
FAILED tests/test_functions.py::test_arrayToQPath[xs28-ys28-connect28-expected28] - assert False
FAILED tests/test_functions.py::test_arrayToQPath[xs29-ys29-connect29-expected29] - assert False
FAILED tests/test_functions.py::test_arrayToQPath[xs30-ys30-connect30-expected30] - assert False
FAILED tests/test_functions.py::test_arrayToQPath[xs31-ys31-connect31-expected31] - assert False
FAILED tests/test_functions.py::test_arrayToQPath[xs32-ys32-connect32-expected32] - assert False
FAILED tests/test_functions.py::test_arrayToQPath[xs33-ys33-connect33-expected33] - assert False
= 8 failed, 1063 passed, 708 skipped, 14 deselected, 8 xfailed, 12 warnings in 8.61s =
error: Cannot build '/nix/store/67gz3dlvgm4i55gf9f6z7573a83a8gaz-python3.14-pyqtgraph-0.14.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8kmwpr0avklhz4gwdx7860i0jx2a4gg9-python3.14-pyqtgraph-0.14.0-dist
         /nix/store/ypxp4yfra37fkdf6y6nc66flyj5gc36g-python3.14-pyqtgraph-0.14.0
       Last 25 log lines:
       >     arr.shape = -1      # in-place unravel
       >
       > tests/graphicsItems/test_ROI.py::test_getArrayRegion[True-roi0-baseroi]
       > tests/graphicsItems/test_ROI.py::test_getArrayRegion[True-roi1-rectroi]
       > tests/graphicsItems/test_ROI.py::test_getArrayRegion[True-roi2-ellipseroi]
       > tests/graphicsItems/test_ROI.py::test_getArrayRegion[True-roi3-polylineroi]
       > tests/graphicsItems/test_ROI.py::test_getArrayRegion[False-roi0-baseroi]
       > tests/graphicsItems/test_ROI.py::test_getArrayRegion[False-roi1-rectroi]
       > tests/graphicsItems/test_ROI.py::test_getArrayRegion[False-roi2-ellipseroi]
       > tests/graphicsItems/test_ROI.py::test_getArrayRegion[False-roi3-polylineroi]
       >   /build/source/pyqtgraph/functions.py:808: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
       >   As an alternative, you can create a new view using np.reshape (with copy=False if needed).
       >     origin.shape = (len(axes),) + (1,)*len(shape)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_functions.py::test_arrayToQPath[xs26-ys26-connect26-expected26] - assert False
       > FAILED tests/test_functions.py::test_arrayToQPath[xs27-ys27-connect27-expected27] - assert False
       > FAILED tests/test_functions.py::test_arrayToQPath[xs28-ys28-connect28-expected28] - assert False
       > FAILED tests/test_functions.py::test_arrayToQPath[xs29-ys29-connect29-expected29] - assert False
       > FAILED tests/test_functions.py::test_arrayToQPath[xs30-ys30-connect30-expected30] - assert False
       > FAILED tests/test_functions.py::test_arrayToQPath[xs31-ys31-connect31-expected31] - assert False
       > FAILED tests/test_functions.py::test_arrayToQPath[xs32-ys32-connect32-expected32] - assert False
       > FAILED tests/test_functions.py::test_arrayToQPath[xs33-ys33-connect33-expected33] - assert False
       > = 8 failed, 1063 passed, 708 skipped, 14 deselected, 8 xfailed, 12 warnings in 8.61s =
       For full logs, run:
         nix-store -l /nix/store/67gz3dlvgm4i55gf9f6z7573a83a8gaz-python3.14-pyqtgraph-0.14.0.drv
error: Cannot build '/nix/store/bizaj3lli9ljvg45myp4ckr8w1j4z0rz-gnuradio-3.10.12.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fgwqh69zyfk9hg7ay108wmhrdvcmwi7w-gnuradio-3.10.12.0
         /nix/store/jbwg4ia29vdjy75pd82nh3q8pmgx0wz9-gnuradio-3.10.12.0-man
error: Cannot build '/nix/store/4qcgndvqiv6d7h42r11hy4r6476lblf8-gnuradio-wrapped-3.10.12.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i4wki8am4c647m9xq5gg3v3gj3l3i77r-gnuradio-wrapped-3.10.12.0-man
         /nix/store/pymvddkqnsdr50ivzp5lk6w79hm7fgxz-gnuradio-wrapped-3.10.12.0
```

### Minimal reproducer

```nix
nix-build -E 'let pkgs = import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/b9fb6251be61a49729c32c118e231c5136915570.tar.gz") { config = {}; overlays = []; }; in pkgs.gnuradio'
```

### Expected behaviour

Packages build / work like before.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/qqkr0nk9ljjsybbw0nw3kiigrhpdqpkc-source`


### Notify maintainers

@dotlambda 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600665
