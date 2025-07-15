From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] [Backport staging-25.05] sdl3: 3.2.14 -> 3.2.16; cleanup dependencies; fix cross compilation
Date: Tue, 15 Jul 2025 02:10:43 +0000
Message-ID: <425265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425265
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings an update and some nice cross-related improvements from the following PRs:

https://github.com/NixOS/nixpkgs/pull/408880
https://github.com/NixOS/nixpkgs/pull/413222
https://github.com/NixOS/nixpkgs/pull/414169
https://github.com/NixOS/nixpkgs/pull/414472 (partial)
https://github.com/NixOS/nixpkgs/pull/418644
https://github.com/NixOS/nixpkgs/pull/418646

Built `sdl3.passthru.tests` against release-25.05
```
$ nix-build -A sdl3.passthru.tests
/nix/store/m1563yphzjvg9gmgxbap7sbk9cz0qgxl-SDL2_gfx-1.0.4
/nix/store/d6dv4244l5cyd8wk7dsnc4sxq8n43iwg-SDL2_image-2.8.8
/nix/store/rz7zhdc41zpgfnzxq2rzpbs228in6fpf-SDL2_mixer-2.8.1
/nix/store/jllli5ywagab2q57mk2f7zaswm51009k-SDL2_net-2.2.0
/nix/store/10s02nnnbaprkrssidspv9f6wmsnpdvh-SDL2_sound-2.0.1
/nix/store/33425j1k1s8z9pdknvvw5vxnjkgyj7f5-SDL2_ttf-2.24.0
/nix/store/rqf0rp1zzzvp141ihs5kv4549sy1rg19-SDL_compat-1.2.68
/nix/store/j3x7kkv9w2sl9qdprsm9s97g7f5xq1ab-SDL_image-1.2.12-unstable-2025-04-27
/nix/store/x6qy5rdcs0hbzhcf8cky7y0pzpxm3y5f-SDL_mixer-1.2.12
/nix/store/95yfznchla91mfd05iy2pbfagr6a6rlh-SDL_sound-1.0.3
/nix/store/965dnbn0rdxfj00bfl2glm1j8a9a5jx4-SDL_ttf-2.0.11-unstable-2024-04-23
/nix/store/hqjrwyj61pi6mjlx53b04w687p4a73qz-sdl3-debug-text-example-3.2.16
/nix/store/f6az3m5dy4nfhr4xf3bdhcv3ss34cny3-dosbox-0.74-3
/nix/store/jqlw0wbpynm0q6a1zb67vad361n44si0-monado-25.0.0
/nix/store/0xqhn8k2a6blnijjxhppdadciyib3pzj-vm-test-run-sdl3
/nix/store/6bvrfq2nxk3313v5sb2k1w3715m426r9-check-pkg-config-sdl3
/nix/store/8105jl7nw916xdmihzqsz7z4pmgvmy67-sdl2-compat-2.32.56
/nix/store/vjpjll15blfn11qz60pryap78h0g5mca-sdl3-image-3.2.4-lib
/nix/store/4cl3vxjcdwlk47hzhmv8aqypfaia4fsp-sdl3-ttf-3.2.2
```
Thanks to @LordGrimmauld for most of these patches. CC @NixOS/sdl

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425265
base-commit: 5b0554fed7664727098dfe4afd17a065afcae5e9
