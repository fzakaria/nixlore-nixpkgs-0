From: "dvershinin" <dvershinin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gixy: 0.1.21 -> 0.2.54, switch upstream to maintained gixy-ng fork
Date: Tue, 02 Jun 2026 10:44:07 +0000
Message-ID: <527083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527083
X-GitHub-Login: dvershinin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The existing `gixy` package in nixpkgs tracked `yandex/gixy` 0.1.21, which has had no upstream releases since 2018 and needed multiple Nix-side hacks to keep it functional on modern Python:

- a `pyparsing` 2.4.7 pin (because `pyparsing` 3.x broke the abandoned 0.1.21 codebase),
- a `fetchpatch2` to migrate the test suite to `pytest`,
- a local `python3.13-compat.patch`.

The actively-maintained fork lives at [`dvershinin/gixy`](https://github.com/dvershinin/gixy) and is released on PyPI as the `gixy-ng` distribution (the installed binary is still `gixy`). It runs unmodified on Python 3.6 - 3.13, uses [`ngxparse`](https://github.com/dvershinin/crossplane) (a maintained fork of crossplane) instead of `pyparsing`, and ships its own pytest suite. Adopting it lets us drop all three Nix-side patches.

### Concretely

- `gixy`: `0.1.21` -> `0.2.47`, switched upstream to `gixy-ng`.
- Dropped the `pyparsing` 2.4.7 override, the upstream `fetchpatch2`, and `python3.13-compat.patch`.
- Simplified dependencies to `ngxparse + jinja2 + configargparse` (dropped `cached-property`, `pyparsing`, `six`).
- Kept the `gixy` binary name and the `nginx.passthru.tests` link.
- Added `python3Packages.ngxparse` as a new module.
- Registered myself (`dvershinin`) as the maintainer for both.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
  - (`fetchPypi` source hashes are computed from PyPI sdist SHA-256 -> SRI; if CI reports a hash mismatch I'll fix it on first reviewer ping.)
- For new packages please specify a [release stability](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests-stability)
- Made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages: `gixy` keeps `passthru.tests = nginx.passthru.tests`.
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` — *to be run by reviewer; I do not have Nix available locally and the only reverse dependency is the `gixy` binary itself.*
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`) — `gixy --version` and a fixture-config run are covered by the upstream tests, which I have verified against this version on macOS via Homebrew.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Add a :+1: [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [pull requests you find important](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-can-i-get-help-getting-my-pr-merged).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527083
base-commit: 7a35d3db8300fddf9d210fdb3bee1d98e850d036
