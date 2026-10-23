From: "bet4it" <bet4it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] athas: 0.7.2 -> 0.17.0
Date: Fri, 23 Oct 2026 07:17:37 +0000
Message-ID: <577692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577692
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update athas from 0.7.2 to 0.17.0.
- Rebuild from source using `cargo-tauri.hook` and `bun` instead of wrapping the upstream prebuilt Linux binary tarball:
  - The previous packaging wrapped prebuilt binaries because upstream bundled CEF in earlier releases (0.7.2).
  - Upstream has since moved entirely to `wry` using system WebKitGTK (`webkitgtk_4_1`) on Linux, so Chromium/CEF is no longer required or used.
  - Resolves broken builds caused by upstream tarball directory layout changes (removal of `libexec/`).
- Build frontend dependencies with an offline `node_modules` fixed-output derivation (`bun install --frozen-lockfile`).
- Configure `passthru.updateScript = nix-update-script` with `--subpackage=node_modules` so `r-ryantm` and `nix-update` can automatically update all hashes across releases.

Changelog: https://github.com/athasdev/athas/releases/tag/v0.17.0

Assisted by AI (Antigravity), manually reviewed and verified by contributor (@bet4it).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577692
base-commit: b2f3456d0856ac6886a5da1c4eb09d825e264936
