From: "techie2000" <techie2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcddb: fix getsockopt type (socklen_t)
Date: Fri, 28 Nov 2025 18:42:00 +0000
Message-ID: <466018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466018
X-GitHub-Login: techie2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The libcddb build was failing when building a new package that had it as a dependency due to incorrect type usage in `getsockopt()`. This patch replaces `size_t` with `socklen_t` for the length argument, which is the correct type per POSIX.

This resolves build issues on modern Linux systems.

Patch added: pkgs/by-name/li/libcddb/fix-getsockopt.patch

Changelog: libcddb: fix getsockopt type for compatibility

## Things done

###### Things done
- [x] Added patch: `pkgs/by-name/li/libcddb/fix-getsockopt.patch`
- [x] Updated `package.nix` to apply the patch
- [x] Built and tested locally with `nix-build -A libcddb`
- [x] Verified patch applies cleanly and fixes the build

###### Meta
- [x] `meta.changelog` entry added: `libcddb: fix getsockopt type for compatibility`
- [ ] `meta.license` unchanged
- [ ] `meta.platforms` unchanged

###### Notes
This fix aligns libcddb with POSIX requirements and ensures compatibility with
glibc and modern Linux kernels.

---

**Changelog category:** Fixes
**Changelog entry:** `libcddb: fix getsockopt type for compatibility`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/466018
base-commit: 930af0a285695b74e92ef1c6f90d9b875d327866
