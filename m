From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] taisei: 1.4.2 -> 1.4.4
Date: Tue, 26 Aug 2025 15:17:06 +0000
Message-ID: <437146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437146
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.4.3 changelog: https://github.com/taisei-project/taisei/releases/tag/v1.4.3
1.4.4 changelog: https://github.com/taisei-project/taisei/releases/tag/v1.4.4
Diff: https://github.com/taisei-project/taisei/compare/v1.4.2...v1.4.4

- Use `sdl3` which is now required over `SDL2`
- Added `mimalloc` as it's now preferred
- Removed `libzip` and disable `package_data` and `vfs_zip` meson options to prevent a crash when loading a new game:
```
4873  {taskmgr:global/5}  WARNING  vfs/zippath vfs_zippath_open: Opening compressed file '/nix/store/azsg6dv4q4md9g1awmfpyq706r07p9ms-taisei-1.4.4/share/taisei/00-taisei.zip/models/hud.iqm' in seekable mode, this is suboptimal. Consider storing this file without compression  [vfs/zippath.c:87]
4873  {taskmgr:global/5}  ERROR  resource/iqm_loader/iqm_loader iqm_load_stream: res/models/hud.iqm: mesh 0: vertices out of range  [resource/iqm_loader/iqm_loader.c:391]
4873  {taskmgr:global/5}  FATAL  resource load_resource_finish: Required model 'hud' couldn't be loaded from '/nix/store/azsg6dv4q4md9g1awmfpyq706r07p9ms-taisei-1.4.4/share/taisei/00-taisei.zip/models/hud.iqm'  [resource/resource.c:1425]
```
- Added `gamemode` to `LD_LIBRARY_PATH`, gamemode doesn't automatically start as expected without this

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/437146
base-commit: 8df3205b0611c3dc654ea473c2ef8fc485a3b88e
