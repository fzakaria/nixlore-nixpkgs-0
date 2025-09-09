From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.locust: fix locust and locust.webui builds
Date: Tue, 09 Sep 2025 03:42:00 +0000
Message-ID: <441374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### python3Packages.locust: fix locust and locust.webui builds

#### Reason for Build Failure 
- The python3 package `locust` has been failing to build on Hydra (https://hydra.nixos.org/eval/1818358?filter=locust&compare=1818343&full=).

- One reason for this appears to be that:
    -   The automatic version bump of `locust` from 2.33.1 to 2.37.14 in https://github.com/NixOS/nixpkgs/commit/0c5bbee473da46c8426bb573535824533205fa84, did not update the `webui.nix` file that inherits the source in `default.nix`. This meant that the hash for the yarn dependencies was out of date. It also meant that it was using a fetcher that was not compatible with the `yarn.lock` file format used by `yarn berry`.
    - The upstream package moved from `yarn` to `yarn berry` in https://github.com/locustio/locust/commit/a863a60d5838cbe678620968cbc28e2ecf21213a.
    - The diff (https://github.com/locustio/locust/compare/2.33.1...2.37.14) shows that the change to yarn berry was made in between the version bump.

- Another reason for this appears to be that a new dependency was added during the version bump to `locust` of `locust-cloud`.

#### Things Done

- Added `locust-cloud` to python3Packages.
- Added `magicquark` as a maintainer for the above package (with an addition to `maintainers-list.nix`).
- Updated `default.nix` to add `locust-cloud` as a dependency.
- Added `flask-cors` to `pythonRelaxDeps` as version 6.0.1 is listed as 0.0.1 in the dependency check  so fails the check to ensure that it is >= 3.0.10.
- Updated the `webui.nix` file to use `yarn berry`.
- Added back in a preBuild hook, slightly reworked, that was removed in PR 388942.

#### Notes

- Resolves: https://github.com/NixOS/nixpkgs/issues/441033

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/441374
base-commit: a8f65d2b587a19dff539f97ce9a2c7b2eb3724d4
