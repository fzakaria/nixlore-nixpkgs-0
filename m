From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ceph: compile with systemd support flag
Date: Thu, 04 Sep 2025 18:42:04 +0000
Message-ID: <440226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch turns on `WITH_SYSTEMD=ON` so that systemd units are generated under `$out/lib/systemd/system`. [These upstream units](https://github.com/ceph/ceph/tree/v19.2.3/systemd) would be compatible with `systemd.packages` inclusion, potentially usable by NixOS modules in the future (a larger integration not proposed here), or useful on non‑NixOS systems via tools like [system-manager](https://github.com/numtide/system-manager). The `WITH_SYSTEMD=ON` flag also enables [some improved journald logging support](https://github.com/ceph/ceph/pull/39738) as well.

Unfortunately, the unit definitions in the Ceph 19.2.3 release are not correctly prefixed at install time. However, [this has already been fixed upstream to install using `@CMAKE_INSTALL_PREFIX@`](https://github.com/ceph/ceph/pull/60575). This patch backports that fix, allowing the patch to be safely dropped in the future when Ceph releases with the upstream change included.

Tested with/without `withSystemd` and ran ceph NixOS module related tests.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/440226
base-commit: 039fab18ff9e433a154b7febeb5e8b36c8c44d8a
