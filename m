From: "tonybanters" <tonybanters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oxwm: 0.11.3 -> 0.12.0
Date: Sun, 17 May 2026 05:15:05 +0000
Message-ID: <521162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521162
X-GitHub-Login: tonybanters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps oxwm to 0.12.0, which migrates the project from Zig 0.15.2 to 0.16.0. Release: https://github.com/tonybanters/oxwm/releases/tag/v0.12.0

- Switches `zig_0_15.hook` -> `zig_0_16.hook`. The new release uses 0.16-only APIs (std.Io rework, removed `std.posix` wrappers like `execvpeZ`/`fork`/`waitpid`) and will not compile on 0.15.
- Adds `build.zig.zon.nix` (zon2nix output) and wires `--system "${deps}"`. Lua became a vendored Zig zon dependency starting in 0.11.4, the previous package version (0.11.3) had no zon deps, so this file is genuinely new and required for the offline sandbox build.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521162
base-commit: bd78d54f18fc660d6316f580be636c4f277d9f53
