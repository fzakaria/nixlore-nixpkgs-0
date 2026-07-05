From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ci: update pinned
Date: Sun, 05 Jul 2026 13:43:30 +0000
Message-ID: <538674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538674
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **ci/update-pinned.sh: import Nixpkgs relative to script**

Follow up to #529691, which switched from using whatever `nixpkgs` is on the impure system `NIX_PATH` to a local import, this commit improves that by making the import work regardless of CWD when executing `update-pinned.sh`. Previously, running `./ci/update-pinned.sh` from outside the `ci` directory would fail.

- **ci: nix_2_28 → stable**

Extract the ci changes that were dropped from https://github.com/NixOS/nixpkgs/pull/536372, which are needed for the bump.

- **ci: update pinned**

Update pinned Nixpkgs to latest `nixpkgs-unstable` (6edbf1a6a03e75886a6609c088801a0856449e88), which includes https://github.com/NixOS/nixpkgs/pull/538443 and https://github.com/NixOS/nixpkgs/pull/533944.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Tested basic functionality of `ci/update-pinned.sh`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/538674
base-commit: 55fe44650a3f28ae74a6e9edb694224ca94430cd
