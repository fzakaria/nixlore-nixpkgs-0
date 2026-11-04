From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lean-cli: init at 1.0.233
Date: Wed, 04 Nov 2026 00:14:28 +0000
Message-ID: <582912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582912
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [LEAN CLI](https://github.com/QuantConnect/lean-cli), the `lean`
command that drives QuantConnect's LEAN engine through Docker, built from the
upstream tag.

Two packaging details:

- The CLI downloads its catalogue of brokerages, data providers and plugins from
  the QuantConnect CDN once a day and stores it next to the package, which is
  read-only in the Nix store. The patch moves the refreshable copy into `~/.lean`
  and keeps a pinned snapshot as the offline fallback.
- The repository keeps `__version__ = "0.0.0-dev"` and its release workflow sets
  the real one, so `postPatch` sets it here.

The repository's test suite runs: 2777 passed, 81 skipped. Two are deselected:
one assumes an empty `HOME`, the other is a test helper that returns a mock.

Also adds the dependencies the CLI cannot do without:

- `python3Packages.quantconnect-stubs` (18228), which `setup.py` lists and only
  publishes to PyPI.
- `python3Packages.plotext_6` (6.1.0): the CLI needs the 6.x figure API. The
  default `plotext` stays at 5.3.2 because `textual-plotext` 1.0.1 imports 5.x
  internals (`plotext._figure`, `plotext._dict`) and caps the version.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: AI assistance disclosure is in the PR body and in the commit trailer.
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Depends on #565159 (`python3Packages.plotext: 5.3.2 -> 6.1.0`, required by
`lean-cli`) and #582903 (`python3Packages.quantconnect-stubs`).

## Maintainer

- [x] I am a maintainer of the packages I'm adding or updating.

AI assistance: the derivation was drafted with `pi` (model `deepseek-v4.1-flash`)
and verified by building and testing it locally before submission.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582912
base-commit: 57ed03d20ba33416d6fbb81406dde0f6928e1fe6
