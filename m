From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 20:51:05 +0000
Message-ID: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup for
- #540720

This PR ensures that one can always remove `meta.problems.unsupportedPython` with `<pkg>.overridePythonAttrs`, even if the original argument says `{ disabled = true; }`.

The magic is achieved with a layer inside `python-packages-base.nix` which converts `{ disabled = true; }` to `meta.problems.unsupportedPython` and drop the `disabled` argument, so `mk-python-derivation.nix` will only receive `meta.problems` when `buildPythonPackage` is called.

This layer additionally enable `mk-python-derivation.nix` to distinguish the `disabled` argument from `<pkg>.overridePythonAttrs`, as it becomes the only source of the `disabled` argument.
To make good use of it, this PR adds a `meta.problems` case whenever `disabled` is used inside `<pkg>.overridePythonAttrs`, which becomes an evaluation error, with messages guiding users to override `meta.problems` instead.

In case the above-mentioned implementation is not what we want, we could at least merge the first commit, which prioritise `meta.problems ? unsupportedPython` when argument `meta` comes with attribute `problems` -- a light-weight fix that enhance `<pkg>.overridePythonAttrs` a bit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570621
base-commit: 474f7d8c0be875a1faa1c01a185b1ccc18eaf499
