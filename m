From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 09 Jun 2026 23:59:23 +0000
Message-ID: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add `proton-drive-cli` at `0.8.0`
- add `cameroncandau` to `maintainers/maintainer-list.nix`

`proton-drive-cli` is the upstream Proton Drive command-line interface:
https://github.com/ProtonDriveApps/sdk/tree/5491f2eea473acaaa86b5969774b84610a37bd46/cli

This packages upstream [[`cli/v0.8.0`](https://github.com/ProtonDriveApps/sdk/releases/tag/cli%2Fv0.8.0).

The package is intentionally limited to `x86_64-linux`, since that is the only platform I validated.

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
- [x] Follows the [automation/AI policy].

### Testing
- `nix-build -A proton-drive-cli`
- `nix-build lib/tests/maintainers.nix`
- `nixpkgs-review rev HEAD --print-result --no-shell`
- `PROTON_DRIVE_CREDENTIALS_STORE=unsafe_file ./result/bin/proton-drive version`
- `PROTON_DRIVE_CREDENTIALS_STORE=unsafe_file ./result/bin/proton-drive help`
- `./result/bin/proton-drive auth login` to authenticate in browser. `./result/bin/proton-drive filesystem list /` to verify ability to list Drive contents.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530138
base-commit: 8827947c00bf607ab8c2513d54271ed1849a3e71
