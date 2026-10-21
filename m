From: "cremarch" <cremarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azure-cli: pin invoke to 2.2.1
Date: Wed, 21 Oct 2026 08:57:41 +0000
Message-ID: <576742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576742
X-GitHub-Login: cremarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`azure-cli` has been unevaluable on `nixpkgs-unstable` since `python3Packages.invoke` was bumped to 3.0.3: `python3Packages.fabric` 3.2.3 declares `invoke<3.0` and is marked `broken` when built against invoke 3 (fabric/fabric#2376), and azure-cli depends on fabric. See #575989.

Upstream azure-cli pins `invoke==2.2.0` and `fabric==3.2.2` ([requirements.py3.Darwin.txt](https://github.com/Azure/azure-cli/blob/azure-cli-2.91.0/src/azure-cli/requirements.py3.Darwin.txt)), so this pins invoke back to 2.2.1 inside azure-cli's own python package set, the same way other dependencies are pinned in `python-packages.nix`. fabric's `broken` flag is computed from the invoke version in that set, so it clears automatically.

Fabric itself is left as is: upstream only supports invoke 3 on its unreleased `main` (4.x), and deliberately pinned the 3.x line to `invoke<3`.

Tested on aarch64-darwin: `azure-cli` evaluates and builds again, `az version` works, and the closure contains `python3.14-invoke-2.2.1` and `python3.14-fabric-3.2.3` (`import invoke, fabric` from that environment loads 2.2.1 / 3.2.3).

Closes #575989

Disclosure: the change and this summary were drafted with Claude Code (Claude Fable 5.1); I reviewed and tested them per the automation/AI policy.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576742
base-commit: a551dbe1baa623df6cad54ff46309d69db39ad68
