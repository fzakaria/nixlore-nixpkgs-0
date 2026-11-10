From: "MrGBear" <MrGBear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Summon 0.13.0
Date: Tue, 10 Nov 2026 14:35:12 +0000
Message-ID: <586156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586156
X-GitHub-Login: MrGBear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Summon from 0.11.0 to 0.13.0, sets version metadata and adds a build-time version check using `versionCheckHook`.

[Upstream changelog](https://github.com/cyberark/summon/blob/v0.13.0/CHANGELOG.md).

Removes [upstream’s latest SDK override](https://github.com/cyberark/summon/blob/fa53b21e543c6891576ec984cbe0b27f1ae5df57/go.mod#L44) inline using postPatch, preserving the version already declared in `go.mod`.

Upstream unit-test selection remains unchanged. The full upstream suite is not run by this build.

## Verification

- `nix-build -A summon --no-out-link` passed
- Nixfmt, Statix and Deadnix passed
- `nixpkgs-review rev HEAD --remote . --branch master --package summon --tests --no-shell --build-graph nix`: passed

## Automation disclosure

The source patch was prepared with assistance from OpenCode using GPT-6.1 Sol. 

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586156
base-commit: 65b17f8b1a9524da15acd36fa90190d04e8badcc
