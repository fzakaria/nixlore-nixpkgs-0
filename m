From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vikunja, vikunja-desktop: 0.24.6 -> 1.0.0
Date: Mon, 02 Feb 2026 14:31:03 +0000
Message-ID: <486294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486294
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release (breaking changes):
  - https://vikunja.io/changelog/whats-new-in-vikunja-1.0.0/
  - https://github.com/go-vikunja/vikunja/releases/tag/v1.0.0

Changes:
  - Bump `vikunja` and `vikunja-desktop` from `v0.24.6` to `v1.0.0`
  - Switch frontend build inputs to `nodejs_24` and `pnpm_10` to match the lockfile’s toolchain.
  - Use `dart-sass` from `nixpkgs` by patching sass-embedded’s compiler path to avoid running bundled binaries in the sandbox (Adapted from [go-vikunja/vikunja#123](https://github.com/go-vikunja/vikunja/issues/347#issuecomment-2466789657), avoiding using `find`, which could lead to `ENOENT`)
  - Remove `nodejs-22.12-tailwindcss-update.patch` since Tailwind is updated upstream.
  - Change test targets to `test:feature` and `test:web` since the old `test:unit`/`test:integration` mage targets were removed.
  - Skip tests that need `service.publicurl`, since CORS is enabled by default.
  - Set `service.publicurl` in the NixOS module to prevent NixOS test failures.

**Note**: This PR is my second attempt at updating Vikunja and its related components. The original PR is #485860.

Resolves #485377

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486294
base-commit: 0fa97501242637d881a2de627bbba7ec97ba52f5
