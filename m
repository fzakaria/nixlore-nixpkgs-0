From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.scipy: Fix cross compilation pulling in native python
Date: Fri, 16 Oct 2026 15:43:36 +0000
Message-ID: <574883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574883
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master of nixpkgs at commit e13b5a4314888907a05fe561b82401c3a897b39b (the base of this branch), the output of the scipy build yielded the following directory structure:

```sh
$> ls /nix/store/n5vlrwmyd1s1s5pv61s7krr6zva9isjv-python3.14-scipy-1.18.1/lib/python3.14/site-packages/scipy/__pycache__
__config__.cpython-314.pyc               __init__.cpython-314.opt-1.pyc
conftest.cpython-314.opt-1.pyc           __init__.cpython-314.pyc
conftest.cpython-314.pyc                 version.cpython-314.opt-1.pyc
_distributor_init.cpython-314.opt-1.pyc  version.cpython-314.pyc
_distributor_init.cpython-314.pyc
```

The `__config__.cpython-314.pyc` file contained refs for pybind11 on the build system, which propagated the build python into the runtime closure for cross builds. This PR widens the glob matching to remove that file as well, which results in the runtime closure going from 

| Branch | Runtime closure (bytes) | Runtime closure (MiB) |
  | --- | ---: | ---: |
  | `master` | 1,031,854,024 | 984.1 |
  | `scipy-cross-fix` | 976,870,312 | 931.6 |
  | **saved** | **54,983,712** | **52.4 (−5.33%)** |

  The fix drops 7 build-time-only paths from the runtime closure (sum ≈ 55 MB,
  matching the delta):

  - python3.14-pythran — 29.9 MB
  - python3.14-pybind11 — 12.1 MB
  - python3.14-setuptools — 11.6 MB
  - python3.14-ply — 0.6 MB
  - python3.14-gast — 0.4 MB
  - python3.14-beniget — 0.3 MB
  - pybind11-setup-hook — tiny

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574883
base-commit: 744164a394845711c88995ec6d7b0b28e8660733
