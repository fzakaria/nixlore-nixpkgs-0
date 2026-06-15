From: "nikhilmaddirala" <nikhilmaddirala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] openclaw: 2026.6.5 -> 2026.6.6
Date: Mon, 15 Jun 2026 21:50:31 +0000
Message-ID: <532096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532096
X-GitHub-Login: nikhilmaddirala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update OpenClaw from 2026.6.5 to 2026.6.6.

Changelog: https://github.com/openclaw/openclaw/releases/tag/v2026.6.6

This also adjusts the pnpm dependency-fetch path for this release. OpenClaw's lockfile and workspace metadata currently disagree around `patchedDependencies`, which breaks reproducible frozen/offline installation. The package now normalizes those files before both `fetchPnpmDeps` and the build-time pnpm install, so both phases see the same input.

Changes:
- Update OpenClaw to 2026.6.6
- Update source and pnpm dependency hashes
- Keep `pnpm_11` for this package
- Use `fetcherVersion = 4` for `fetchPnpmDeps`
- Strip mismatched `patchedDependencies` metadata before dependency fetch and build

Assisted-by: Codex (GPT-5.5)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532096
base-commit: 9214c62a66d958ec8f1a40558dab61fd48f9351b
