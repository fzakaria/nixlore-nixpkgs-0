From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Partially fix cross compilation for Zig
Date: Sat, 30 Aug 2025 13:27:02 +0000
Message-ID: <438621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/414824#issuecomment-3229795367

- [ ] (Only did for ncdu) `nativeBuildInputs = [ zig_*.hook ];` oops splicing footgun #211340, need to change all of those to `pkgsBuildHost.zig_*.hook`
- [X] `zig_*.hook` should pass a proper `-Dtarget=...`
- [X] `zig_*.hook` should pass a proper `-Ddynamic-linker=...`
- [X] zig doesn't like `*-unknown-linux-{gnu,musl}` and insists on `*-linux-{gnu,musl}`, we need some sort of `*Platform.zigTarget`
- [ ] `darwinSdkVersion` in `zigTarget` or hook
- [ ] `glibc.version` (?) in `zigTarget` or hook
- [ ] `zig build -Dtarget=...` ignores `NIX_LDFLAGS` because it has its own linker? (gives us binaries with improper `DT_RUNPATH`)

This fixes `pkgsStatic.ncdu`, but not other cross (due to the `DT_RUNPATH` problem). It also isn't clean or complete, so marking as draft.

cc @andrewrk, zig team: @figsoda @RossComputerGuy

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/438621
base-commit: d08231a8299033c520b97ee8a320de73602f56e9
