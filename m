From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] zig: replace generated dependencies with fixed-output derivations
Date: Sat, 30 Aug 2025 06:09:38 +0000
Message-ID: <438523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR replaces all usage of generated `build.zig.zon.nix` files (generated with `zon2nix`) with fixed-output derivations that are available as part of the Zig package, that was originally located in https://github.com/water-sucks/zig-deps-fod as a prototype. Zig dependencies are now specified as an extra `zigDeps` parameter that are combined with the Zig build hook.

As part of the update to 0.15.1, there was [a PR](https://github.com/ziglang/zig/pull/19975) that added a flag called `--fetch=all` to vendor all available dependencies regardless of their laziness or not. As packages transition to using 0.15.1 to build dependencies, this can be the canonical way to fetch all dependencies into a single FOD. However, there's a workaround in the fetcher for pre-0.15.1 versions of packages that uses `sed` to remove the `.lazy` from fetched packages. I'm not sure if this is a good way of doing things, but for the current packages that use Zig dependencies on Linux this seemed acceptable, especially as they gradually transition to using 0.15.1 in their toolchains.

Additionally, instead of having to write custom update  that update the `zon2nix`-generated file for each dependency that requires it for `passthru.updateScript`, this also removes them and replaces them with a standard invocation of `nix-update-script {}`. This will require an updated version of `nix-update` with [this PR merged](https://github.com/Mic92/nix-update/pull/437) to be available in `nixpkgs` first, which is why this PR is marked as a draft initially.

Additionally, this also fixes the `fancy-cat` package as a natural consequence, since that package was marked as broken due to broken dependency fetching.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/438523
base-commit: 687fa2001f9ac53c4d7bafa21d4db8fdbbea632c
