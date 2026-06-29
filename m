From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.jax: disable test broken with numpy 2.5
Date: Mon, 29 Jun 2026 17:28:21 +0000
Message-ID: <536736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536736
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross0 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 2 dimensional instead.
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross1 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 3 dimensional instead.
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross2 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 2 dimensional instead.
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross3 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 2 dimensional instead.
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross4 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 2 dimensional instead.
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross5 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 2 dimensional instead.
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross6 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 3 dimensional instead.
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross8 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 2 dimensional instead.
FAILED tests/lax_numpy_test.py::LaxBackedNumpyTests::testCross9 - ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 2 and 3 dimensional instead.
```
This is caused by deprecation in numpy 2.5.
Jax commit https://github.com/jax-ml/jax/commit/d219f03b589a1075f499148113aa9c647e1be0b9 is supposed to fix this, but it is too far into jax 0.11 development, so it can't be applied as a patch. (It is not fixed by https://github.com/NixOS/nixpkgs/pull/527987 on master)
Given that the test is testing the deprecated functionality anyway (it has a DeprecationWarning suppression), I don't think fixing it makes any sense.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/536736
base-commit: 0d28c0688fd9831f288332b15f14173298b5b6ab
