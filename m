From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xyce: fix build
Date: Wed, 22 Apr 2026 18:02:26 +0000
Message-ID: <512476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512476
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/326493760
https://hydra.nixos.org/build/326493756
```
Traceback (most recent call last):
  File "/home/wish/hydra/Xyce/build/../../Xyce_Regression/TestScripts/compareHomotopy.py", line 353, in <module>
    main()
    ~~~~^^
  File "/home/wish/hydra/Xyce/build/../../Xyce_Regression/TestScripts/compareHomotopy.py", line 338, in main
    interpgooddata,interptestdata, errors = computeErrors(gooddata, testdata, goodtags, goodStepRanges, testStepRanges, reltols, abstols, poptions)
                                            ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/wish/hydra/Xyce/build/../../Xyce_Regression/TestScripts/compareHomotopy.py", line 203, in computeErrors
    error = rhsErrorArc(outGood[0], outGood[1], outTest[0], outTest[1], reltol, abstol)
  File "/home/wish/hydra/Xyce/build/../../Xyce_Regression/TestScripts/compareHomotopy.py", line 93, in rhsErrorArc
    errorSum = numpy.trapz(differenceSq, arcX)
               ^^^^^^^^^^^
  File "/nix/store/v36j2786dqdcpa7q94l4angl30dw8l63-python3-3.13.12-env/lib/python3.13/site-packages/numpy/__init__.py", line 792, in __getattr__
    raise AttributeError(f"module {__name__!r} has no attribute {attr!r}")
AttributeError: module 'numpy' has no attribute 'trapz'. Did you mean: 'trace'?
```
Applied an upstream commit for fix. Also added a hotfix for latex error.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512476
base-commit: 6645ac050c6e5b3b97698abe0ecbbf3d5da34ae1
