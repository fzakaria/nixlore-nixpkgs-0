From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/8]_ceph:_20.2.3_->_20.2.4_(=E2=84=962)?=
Date: Sun, 06 Sep 2026 15:19:06 +0000
Message-ID: <560576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560576
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ceph version 20.2.4 including changes to the tests:

- moving towards only having two sets of tests, single node and multi node
  - this means pushing more functionality into the multi node test (such as the dmcrypt or dashboard tests)
  - and removing the old tests (this may merit discussion among maintainers)
- updating the multi node test to use the new credential format all the way
- switching to `ceph-volume lvm` for OSD creation
- using the CephFS volumes and the `ceph fs authorize` subcommands for credentials
- ironing out some parts that our tests apparently skipped over by accident (the crashes being so fast that the OSDs are never marked down)
- switching to aes256k by pulling in a current kernel
- bumping the linux kernel used for the tests so that we can actually use the new credential format (merged 7.0)

Related:

- fixes #560235
- conflicts with #554686
- depends on #560020

Notes:

- this has been running in my prod environment for a few weeks now
- [backporting this to *nixos-26.05* should be fine](https://hydra.cloud.bsocat.net/build/1265790) by and large
  - the release notes will probably need adjustments
- ~~to fully resolve #560235, we'll need #560020 to actually fix the full build~~; *done*
- Hydra build using this PR (plus some minor extra patches): https://hydra.cloud.bsocat.net/build/1265873
  - tests for that build also pass

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560576
base-commit: d7793dc278a790f802f3d100d504ebc47f1d851f
