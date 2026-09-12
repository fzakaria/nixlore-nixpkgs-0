From: "Riventh" <Riventh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] joplin-desktop: 3.6.16 -> 3.7.18
Date: Sat, 12 Sep 2026 16:10:27 +0000
Message-ID: <562630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562630
X-GitHub-Login: Riventh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Bump `joplin-desktop` from 3.6.16 to 3.7.18 (latest upstream release)
- Fix the sandboxed build against this newer release:
  - Upstream now pins yarn 4.16.0 via `yarnPath` and enables `npmMinimalAgeGate`, both of which require network access; strip them from `.yarnrc.yml` in `postPatch` so the nixpkgs-provided offline `yarn-berry` is used instead
  - Switch to `electron_42` to match the `42.3.0` electron dependency pinned by this release
  - Pre-populate electron's install markers before the `installElectron` gulp task runs, since its `install.js` no longer honors `ELECTRON_SKIP_BINARY_DOWNLOAD` and would otherwise try to download electron over the network
  - Drop the now-dead yarn.lock `version: 8 -> 9` postFetch hack; upstream's lockfile is already at `version: 10`

Resolves #561351

AI usage disclosure: Claude Code (claude-sonnet-5) assisted in writing this contribution (code and commit message), per the [automation/AI policy]. I reviewed and tested the change myself and take responsibility for it, as reflected in the `Assisted-by:` commit trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/562630
base-commit: 648c444e732f6e7674f65ef64c642716d83bb6f3
