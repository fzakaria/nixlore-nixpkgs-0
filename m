From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bind: 9.20.24 -> 9.20.26, fix tests, enable structuredAttrs, adopt
Date: Sat, 27 Jun 2026 12:54:27 +0000
Message-ID: <536032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536032
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **bind: enable tests, always disable time_test partially**
- **bind: enable structuredAttrs**
- **bind: add bartoostveen as a maintainer**
- **bind: 9.20.24 -> 9.20.26**

Changelog: https://downloads.isc.org/isc/bind9/cur/9.20/doc/arm/html/notes.html#notes-for-bind-9-20-26

I noticed a few days ago that it was mentioned that bind9 does not have a maintainer. Since no one else (that might be more qualified) stepped up, I am willing to maintain it, given the fact that besides trivial bumps and testing, this probably only needs the migration to the meson build eventually (once a new even-numbered release gets cut), so I have more than enough time to maintain this. I use bind in a production environment as well as for my personal hobby infra.

Besides adopting, I also disabled a flaky test and made sure they all build:
```
$ nix-build -A bind.passthru.tests
/nix/store/p49qhibxk9q73alfbljpls1mc70jcrrj-vm-test-run-bind
/nix/store/72ih7qj031vziws1d26xsagrawb926f3-vm-test-run-kubernetes-dns-multinode
/nix/store/zgr254a2rajfg8lqg4cvx44xmmpqdbzx-vm-test-run-kubernetes-dns-singlenode
/nix/store/6qvf2g8mc8hi2xzb76q3w318bkrnysa4-container-test-run-prometheus-bind-exporter
/nix/store/crah9g0jmhsnj6q2pyxk3mv7wfnxn89q-bind-9.20.24
```
I also 'modernized' the package by turning on structuredAttrs.

I cannot reproduce the issues faced [almost four years ago](https://github.com/NixOS/nixpkgs/pull/192962#issuecomment-1686567566), so I'll test this on `aarch64-linux` first before marking as ready. Given these issues arised that long ago, it might've just been resolved upstream and does not need additional attention here.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/536032
base-commit: 9b79d0afb5eaae9161002bd4c0796053accb2ba2
