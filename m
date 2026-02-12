From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] update cross-seed 6.13.5 -> 6.13.6
Date: Thu, 12 Feb 2026 17:04:21 +0000
Message-ID: <489850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489850
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross-seed was updated from `6.13.5` to `6.13.6` in `pkgs/by-name/cr/cross-seed/package.nix`, including refreshed `src.hash` and `npmDepsHash` for the new upstream release.

The NixOS module in `nixos/modules/services/torrent/cross-seed.nix` was also updated to make `services.cross-seed.settings.outputDir` nullable (`types.nullOr types.path`). Related module logic was adjusted so `tmpfiles`, `ReadWritePaths`, and `RequiresMountsFor` only include `outputDir` when it is not `null`. This avoids evaluation/runtime issues when users intentionally set `outputDir = null`.:
https://github.com/user-attachments/assets/e20b8234-a4dc-490e-95e2-e7c0e5b81370

## Upstream release/changelog:
- https://github.com/cross-seed/cross-seed/releases/tag/v6.13.6
- https://github.com/cross-seed/cross-seed/compare/v6.13.5...v6.13.6

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/489850
base-commit: 3cbf09a009b202ccaadc8af075f341ddc3b4fee7
