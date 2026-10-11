From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] python3Packages.uv-build: fix loongarch64-linux build
Date: Sun, 11 Oct 2026 21:36:37 +0000
Message-ID: <572976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572976
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uv-build 0.12.5 introduces the following regression (see https://hydra.nix4loong.cn/build/42947/nixlog/94 for the full log):
```shell
   Compiling uv-fs v0.0.72 (/build/source/crates/uv-fs)
error[E0432]: unresolved imports `linux_raw_sys::ioctl::FIEMAP_EXTENT_DATA_INLINE`, `linux_raw_sys::ioctl::FIEMAP_EXTENT_DELALLOC`, `linux_raw_sys::ioctl::FIEMAP_EXTENT_ENCODED`, `linux_raw_sys::ioctl::FIEMAP_EXTENT_LAST`, `linux_raw_sys::ioctl::FIEMAP_EXTENT_NOT_ALIGNED`, `linux_raw_sys::ioctl::FIEMAP_EXTENT_SHARED`, `linux_raw_sys::ioctl::FIEMAP_EXTENT_UNKNOWN`
  --> crates/uv-fs/src/space.rs:13:5
   |
13 |     FIEMAP_EXTENT_DATA_INLINE, FIEMAP_EXTENT_DELALLOC, FIEMAP_EXTENT_ENCODED, FIEMAP_EXTENT_LAST,
   |     ^^^^^^^^^^^^^^^^^^^^^^^^^  ^^^^^^^^^^^^^^^^^^^^^^  ^^^^^^^^^^^^^^^^^^^^^  ^^^^^^^^^^^^^^^^^^ no `FIEMAP_EXTENT_LAST` in `ioctl`
   |     |                          |                       |
   |     |                          |                       no `FIEMAP_EXTENT_ENCODED` in `ioctl`
   |     |                          no `FIEMAP_EXTENT_DELALLOC` in `ioctl`
   |     no `FIEMAP_EXTENT_DATA_INLINE` in `ioctl`
14 |     FIEMAP_EXTENT_NOT_ALIGNED, FIEMAP_EXTENT_SHARED, FIEMAP_EXTENT_UNKNOWN, FS_IOC_FIEMAP,
   |     ^^^^^^^^^^^^^^^^^^^^^^^^^  ^^^^^^^^^^^^^^^^^^^^  ^^^^^^^^^^^^^^^^^^^^^ no `FIEMAP_EXTENT_UNKNOWN` in `ioctl`
   |     |                          |
   |     |                          no `FIEMAP_EXTENT_SHARED` in `ioctl`
   |     no `FIEMAP_EXTENT_NOT_ALIGNED` in `ioctl`
```
This PR targets staging-next and should have no rebuilds on Hydra platforms. The conditionals will be removed in a future PR targetting staging.

## Things done

- Built on platform:
  - [x] loongarch64-linux
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572976
base-commit: a458ec3016a6bbce181963bf438a30dfc6d02b45
