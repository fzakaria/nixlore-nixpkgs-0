From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Wed, 15 Apr 2026 16:17:54 +0000
Message-ID: <510342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When switching from `update-users-groups.pl` to [`services.userborn`](https://search.nixos.org/options?show=services.userborn.enable), ids that were allocated and later freed only live in `/var/lib/nixos/{uid,gid}-map`. userborn allocates from `/etc/passwd` alone, so without this a new user could get a previously-used uid and inherit file ownership.

`userborn-import-legacy.service` makes `/etc/passwd` a superset of the legacy maps by adding locked stub entries for every recorded name without a live entry, and creates `previous-userborn.json` from `declarative-{users,groups}` so userborn's first run under `mutableUsers` knows which entries were declarative.

The unit has a `ConditionPathExists` on `uid-map` and a sentinel under `/var/lib/userborn`, so it runs at most once and is a no-op on fresh installs. It can be removed once the perl path has been gone for two releases.

`nixosTests.userborn-migration` has been extended to test the new code.

See: #475305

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/510342
base-commit: 0b4694db4a0737f8802ea4a40e2d9e7fcb13be7b
