From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] {samply, jotdown, typical, skate, python-launcher}: adopt
Date: Mon, 21 Sep 2026 12:49:17 +0000
Message-ID: <565527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565527
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #458096

Adopts samply, jotdown, typical, skate and python-launcher. All five are already at their latest upstream release, so no version bump is included.

Adds nix-update-script to the four that did not have it yet.

I deliberately did not add versionCheckHook to python-launcher: the `py` launcher forwards `--version` to the selected Python interpreter, so `py --version` reports the interpreter version (e.g. `Python 3.13.15`) rather than the launcher's own, which would make a version check incorrect.

The branch was refreshed on top of current master; skate is now 1.1.0 there.

## AI disclosure

This change was prepared with opencode (deepseek-flash). The assistant inspected the five derivations, checked upstream release status via the GitHub API, and drafted the maintainer and update-script edits. I reviewed the diff, built each package, ran the binaries and ran nixpkgs-review myself before submitting.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Testing performed locally:

`nix-build -A samply -A jotdown -A typical -A skate -A python-launcher` succeeded on x86_64-linux.

`--version` was invoked on all five binaries; samply, jotdown and typical exercise versionCheckHook during their build.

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
[458096]: https://github.com/NixOS/nixpkgs/issues/458096

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565527
base-commit: 001865b79e9378274ba3c36e77a2863fa903b1e1
