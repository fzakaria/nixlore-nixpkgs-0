From: "KapJI" <KapJI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cgt-calc: clean up dependencies and metadata
Date: Wed, 02 Dec 2026 15:54:01 +0000
Message-ID: <596682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596682
X-GitHub-Login: KapJI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removed `jinja2`, `iso4217parse` and `types-requests`. v4.1.0 doesn't use them.
- Moved `hatch-vcs` and `setuptools-scm` to `build-system`. They are only needed to build the package, not to run it. With the three removals above, the installed package is about 20 MB smaller.
- Stopped relaxing the `yfinance` version check. nixpkgs has 1.8.0, which already meets cgt-calc's minimum of 1.7.0. `pandas` and `shtab` still need it, because nixpkgs is behind on both.
- Removed the empty `patches = [ ];`.
- Added a version check.
- Brought the description and homepage in line with upstream. The description now matches `pyproject.toml`, and the homepage is [cgt-calc.uk](cgt-calc.uk).
- Added a release notes link for the packaged version.
- Licence changed from MIT only to MIT, OFL-1.1 and OGL-UK-3.0. v4.1.0 bundles Noto Sans fonts (under OFL) and HMRC data (under the Open Government Licence). OGL-UK-2.0 is missing because nixpkgs has no entry for it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596682
base-commit: c9c7b85161f93780865eef2a3b1a940c2c418012
