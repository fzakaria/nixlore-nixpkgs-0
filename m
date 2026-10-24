From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Sat, 24 Oct 2026 21:53:30 +0000
Message-ID: <578526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #573019. Uses aw-core 0.5.18 from #573451.

Updates ActivityWatch to `0.14.2` and resolves build failures across components.

Changelog: https://github.com/ActivityWatch/activitywatch/releases/tag/v0.14.2

Changes:
- Updated version from `0.13.2` to `0.14.2`.
- Migrated `aw-notify` to `buildRustPackage` following upstream Rust rewrite.
- Restricted `aw-server-rust` build and test flags to `--package aw-server` to skip broken/experimental `aw-sync` workspace crate.
- Replaced `override-version.patch` and `commit-hash.patch` with `substituteInPlace`, as the old patches no longer applied.
- Removed obsolete `aw-notify-desktop-notifier-6.patch`.
- Re-enabled `aw-webui` tests and added `tzdata` to `aw-notify` check inputs.
- Moved `qt6.qtbase` and `qt6.qtsvg` in `aw-qt` from `dependencies` to `buildInputs` (from #583935).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578526
base-commit: 82ac1c56e24d024a70d935c9c5fb6603add3df3e
