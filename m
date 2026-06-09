From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcan: init at 0.1.0-unstable-2026-06-08
Date: Tue, 09 Jun 2026 15:07:03 +0000
Message-ID: <529974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529974
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[gcan](https://github.com/applicative-systems/gcan) is a small CLI tool that analyzes, filters, and prunes Nix GC roots. It reports each root's transitive closure size, age, and location so you can see which roots (direnv envs, old profile generations, forgotten build symlinks) are really keeping disk alive, and prune them safely.

Subcommands: `list` (table/JSON/raw), `delete` (with confirmation), and `tui` (interactive browser).

Homepage: https://github.com/applicative-systems/gcan

Upstream has no tagged releases yet, so this is pinned to the latest commit using the `0.1.0-unstable-<date>` versioning scheme.

Notes:
- gcan shells out to `nix-store` / `nix-collect-garbage` at runtime; these are expected on the host, so it is intentionally not wrapped with a nix on PATH (matches upstream's own flake).
- `cargoLock.lockFile` is used with the upstream `Cargo.lock` (all deps from crates.io, no git deps).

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/529974
base-commit: 2a305d8dd1b7ad59440f3c2751fd76a35355f72c
