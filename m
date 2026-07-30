From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.meraki: 3.0.1 -> 4.3.1
Date: Thu, 30 Jul 2026 20:51:32 +0000
Message-ID: <547528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547528
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `python3Packages.meraki` from `3.0.1` to `4.3.1`.

Changelog: https://github.com/meraki/dashboard-api-python/releases/tag/4.3.1

Diff: https://github.com/meraki/dashboard-api-python/compare/3.0.1...4.3.1

Meraki 4.x replaces the previous `aiohttp`/`requests` dependencies with `httpx`, so the Nix dependency metadata is updated accordingly and the obsolete relaxation is removed. The downstream `meraki-cli` user-agent test is disabled because its `requests-mock` fixture cannot intercept Meraki 4.x's `httpx` client; the remaining downstream suite continues to pass.

Local validation on x86_64-linux:
- `python3Packages.meraki` full build and import check
- `meraki-cli` full build and import check
- 86 enabled `meraki-cli` tests passed
- `meraki --help` smoke test

Automation disclosure: This package update and PR summary were prepared with assistance from Kiro CLI using GPT 5.6 Sol.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/547528
base-commit: 4fc9df026dfe23988d498c117e8bc572f7b6cabb
