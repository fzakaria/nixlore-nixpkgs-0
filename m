From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] discord: fix update blocking on Darwin
Date: Thu, 05 Nov 2026 01:00:45 +0000
Message-ID: <583412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583412
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Discord on Darwin to unpack modules to the new updater's expected layout and block updates via a mock update server. Since Darwin is forced to use the new updater, the current update blocking workaround (written for the legacy updater) doesn't work there.

Fixes #576234
Partially supersedes #532084

There are still some changes which could/should be made, but that I would ask for feedback on:
1. This still does not properly wrap the binary launched by Spotlight/Finder, so updates are not blocked when using those. It seems like making any changes inside the `.app` directory presents code-signing issues though so I'm not sure how to do this correctly.
2. It would also be possible to switch Linux to use the new updater for consistency between the two platforms, but it requires copying the host distro into the user's config dir so the binary can run from the `app-<version>` dir instead of the Nix store and the new updater can initialize.
3. Less intrusive, the mock update server solution for blocking updates can be used on Linux while still using the legacy updater (but the `SKIP_{HOST,MODULE}_UPDATE` settings do work fine).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583412
base-commit: 981f2c6894c58d1359dc333fff05fd1a0116d9cc
