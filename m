From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wprs: 0-unstable-2025-09-05 -> 0-unstable-2026-03-23, add NixOS module
Date: Mon, 23 Mar 2026 22:48:45 +0000
Message-ID: <502847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502847
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 support landed upstream ([wayland-transpositor/wprs#146](https://github.com/wayland-transpositor/wprs/pull/146), closing [wayland-transpositor/wprs#31](https://github.com/wayland-transpositor/wprs/issues/31)). Remove hardcoded x86 `RUSTFLAGS` — upstream `.cargo/config.toml` handles architecture-specific target selection. Enable `aarch64-linux`.

Add `services.wprs` NixOS module: systemd user service for `wprsd`, freeform settings passed as CLI flags, optional socket buffer tuning per the [Arch Wiki recommendation](https://wiki.archlinux.org/title/sysctl#Increase_the_memory_dedicated_to_the_network_interfaces) cited in the upstream README.

Add `nix-update-script` (`branch=master`, no tagged releases). Add `nadja-y` as co-maintainer.

Supersedes draft [#474946](https://github.com/NixOS/nixpkgs/pull/474946).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502847
base-commit: c9971bfbabf2fa3f3b7e6e4cbeaa2abd6295b478
