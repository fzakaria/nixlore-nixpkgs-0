From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] libcec: fix pythonSupport
Date: Mon, 12 Oct 2026 18:21:36 +0000
Message-ID: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python support was broken when outputs were split in https://github.com/NixOS/nixpkgs/pull/570484.

Specifically the `cec` python module would fail to import when implicitly propagated from some other dependency like `pycec` (because `$out` & `$dev` wouldn't include the python module).

See https://github.com/NixOS/nixpkgs/pull/570484#issuecomment-6123054848

<hr>

I've added a new test to `pycec` that reproduces the problem, and modified the `outputs` of libcec so that libraries are installed to `$out` and binaries are installed to `$bin`. This fixed the propagation error.

Also:
- I split off python-specific files into separate outputs and the new `python` output is used from the wrapped python module
- I noticed that the `pyCecClient` binary that's generated with `pythonSupport = true` was not directly executable, so I wrapped it with `wrapPythonProgramsIn`
- I enabled `pythonSupport` by default to reduce the number of variants of `libcec` that get built by hydra. This should have minimal impact on people who don't need python support, because all python specific files will be installed to separate outputs.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573303
base-commit: acdfd93d32e2ca537960c653486d497e937ebb17
