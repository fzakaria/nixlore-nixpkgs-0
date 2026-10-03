From: "plant99" <plant99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pydicom: Add stripExclude for data files in pydicom
Date: Sat, 03 Oct 2026 13:19:48 +0000
Message-ID: <569797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569797
X-GitHub-Login: plant99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some build failures in the [`dicomweb-client` package](https://hydra.nixos.org/build/347203158) which happen only for `aarch64-darwin`. The build [has not passed any time recently](https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.dicomweb-client.aarch64-darwin/all?page=1).

It happens because `llvm-strip` corrupts the data files shipped with `pydicom`, which this package also uses in its tests.

This MR adds exclude rules to `pydicom` to prevent `strip` on the data files.

Following is the past and current behaviour for these commands
```sh
# commands
f=pydicom/data/test_files/SC_rgb_rle.dcm
src=$(nix-build -A python313Packages.pydicom.src --no-out-link)
out=$(nix-build -A python313Packages.pydicom --no-out-link)
wc -c $src/src/$f $out/lib/python*/site-packages/$f
```
```sh
# past
2006 /nix/store/xp3p4499rznz4l105vpd0rfjc76jgaqv-source/src/pydicom/data/test_files/SC_rgb_rle.dcm
24 /nix/store/m1c1ppyw2i52q1kwzvbkl4a2x1zbddlq-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/data/test_files/SC_rgb_rle.dcm

```
```sh
# current
2006 /nix/store/xp3p4499rznz4l105vpd0rfjc76jgaqv-source/src/pydicom/data/test_files/SC_rgb_rle.dcm
2006 /nix/store/22ik0vwgkslssxs394y52klp7k2d9kmp-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/data/test_files/SC_rgb_rle.dcm

```
Please 'Hide Whitespace' during PR review as much of the single line changes are due to `nix fmt`.

Disclaimer: Claude/Opus 5.5 was used to reason about the failing build.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569797
base-commit: bfd3262f337986dcc1651fe45f9ec62c511f61e2
