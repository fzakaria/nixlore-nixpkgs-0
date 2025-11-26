From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] k3s: update all packages
Date: Wed, 26 Nov 2025 21:11:25 +0000
Message-ID: <465376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465376
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

There was a series of events that made k3s packaging more difficult for us:

- https://github.com/k3s-io/k3s/pull/12863: k3s removed `opencontainers/runc` as dependency but added a pin in go mod for build-time version selection
- This was only merged into the `release-1.34` branch, other versions are not affected
- This broke our build of 1.34, as we are forced to build with a vendor directory that (rightfully) doesn't contain `runc`, so the build-time version selection fails
- https://github.com/k3s-io/k3s/pull/12993: I overhasty opened a PR to add the `-mod=readonly` flag to the build-time version selection because I falsely thought it would fix our build
- https://github.com/NixOS/nixpkgs/pull/451748: Turns out we need additionally the `-e` flag and other hacks to make 1.34 build
- fast forward to now
- The `-mod=readonly` breaks the build of versions prior to 1.34
- ~~As a result, we now have to patch the build-time version selection for all versions - prior to 1.34 we remove `-mod=readonly` and otherwise we add `-e`~~

This isn't ideal, however, as time goes by and versions pre 1.34 go EOL we will only need to add the `-e` flag. Maybe we can upstream this as well to get rid of the replacement, but for now we have to life with it.

All tests pass locally.

Edit:

Turns out we only need to add the `-e` flag for all versions

@NixOS/k3s

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/465376
base-commit: 6ccd5afba38220612270af7794c40bae474d74bc
