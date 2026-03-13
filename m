From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] backintime: 1.5.6 -> 1.6.1
Date: Fri, 13 Mar 2026 02:19:42 +0000
Message-ID: <499443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499443
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog](https://github.com/bit-team/backintime/blob/dev/CHANGELOG.md#160-2026-02-08). Add gocryptfs which is preferred over encfs since [1.6.0](https://github.com/bit-team/backintime/releases/tag/v1.6.0) and meld/kompare for [diffs](https://github.com/bit-team/backintime/blob/dev/CONTRIBUTING.md#dependencies) (they are mutually exclusive; I chose to prefer meld mirroring the [upstream logic](https://github.com/bit-team/backintime/blob/v1.6.1/qt/snapshotsdialog.py#L46-L51)).

Note: one annoyance is keyring often depends on a backend, e.g. I use `keyring_pass.PasswordStoreBackend` which gives an error since keyring-pass isn't installed. Do we have a turnkey solution for this in nixpkgs? For now I have just added some common backends through an overridable `keyringBackends`.

Fixes https://github.com/NixOS/nixpkgs/issues/499012. (For those merging, this should be backported to nixos-stable.)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499443
base-commit: 84d57a69108bcf1368c30fdfcfec391bea670f59
