From: "amaanq" <amaanq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jemalloc: default to 64KB page size on ppc64 and add overridable `pageSizeKiB`
Date: Tue, 10 Mar 2026 03:48:40 +0000
Message-ID: <498442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498442
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

POWER often defaults to 64KB pages, causing jemalloc to fail with "Unsupported system page size" at check time when built with `--with-lg-page=12`. This PR adds `isPower64` to the 64KB page size conditional, which matches the upstream kernel default for Book3S (POWER4+) as well as Fedora, SUSE, and Arch POWER which all ship `CONFIG_PPC_64K_PAGES=y`.

Additionally, the page size is now exposed as an overridable `pageSizeKiB` argument so users on systems with non-default page sizes can tune it via an overlay, e.g. `jemalloc.override { pageSizeKiB = 4; }`.

I've tested this on a POWER8 machine running Arch POWER (which has 64KB pages).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
  - [x] ppc64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/498442
base-commit: f6632d9faffd0156b52c8d417a318c7f9c3dcdfc
