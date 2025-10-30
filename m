From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Thu, 30 Oct 2025 03:07:45 +0000
Message-ID: <456881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the master of `nixpkgs`, Electrum fails to build:
```
$ nix build .#electrum
error: Package ‘python3.13-ecdsa-0.19.1’ in /nix/store/q8r9hxrb181ksv6kj0bqd2ca53griq66-source/pkgs/development/python-modules/ecdsa/default.nix:43 is marked as insecure, refusing to 
evaluate.
```
After fixing this I found that it fails tests and starting the app because of missing protobuf files. Fixed this as well in a separate commit.

## Things done

### Disable python-ecdsa by default

Some Electrum plugins use python-ecdsa which is known to be vulnerable (CVE-2024-23342). In this commit these plugins are disabled. It is possible to re-enable it via option `enablePythonEcdsa`.

The list of affected plugins:
     - ckcc-protocol
     - keepkey
     - trezor
     - bitbox02

### Generated protobuf files

Starting from version 4.3.1, source-only Electrum tarball excludes generated protobuf files.

Build generated protobuf file from electrum/paymentrequest.proto.

Tests and wrappers include protobuf dependencies to start successfully.

### Version update

4.6.0 -> 4.6.2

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/456881
base-commit: 26eb9049122f76d1632cf8aeec1fdf61554ec2d1
