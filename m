From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport staging-25.05] libarchive: 3.8.0 -> 3.8.2
Date: Mon, 20 Oct 2025 13:46:18 +0000
Message-ID: <453870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453870
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Changes: https://github.com/libarchive/libarchive/releases/tag/v3.8.1
 - Changes: https://github.com/libarchive/libarchive/releases/tag/v3.8.2

This backports:

 - https://github.com/NixOS/nixpkgs/pull/452612
 - https://github.com/NixOS/nixpkgs/pull/413493

And additionally:

 - https://github.com/NixOS/nixpkgs/pull/435487

The latter backport done under the assumption that 25.05 could benefit from this, and we're already causing the mass rebuild this would cause. cc @trofi for any comment regarding this.

cc @vcunat for [the backport question](https://github.com/NixOS/nixpkgs/pull/452612#issuecomment-3421808306). I believe it's better to ship the software as upstream intended. We're already using `3.8`, and both minor updates in the `3.8` series are bugfixes/security fixes (going from their release notes). I don't think it would be worth the headache to extricate the security fixes, and double-triple-check that it's still working as intended, even if trivial.

**NOTE**: The branch is based off of `25.05`, and I verified that it can be re-targeted to `staging` as well as `staging-next`. So **feel free to move it into `staging-next` if appropriate here.** I don't know what the current status of the staging workflow is with `25.05`.

## Things done

I have built the package using `nix-build --attr libarchive`, and `libarchive.tests`.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/453870
base-commit: 20c7d3510ed9be0e7cacb907085043fd8a0d1086
