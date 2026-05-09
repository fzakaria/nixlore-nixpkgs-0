From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] anydesk: fix broken updateScript, fix multi-arch hash update, update 8.0.2 -> 8.0.3
Date: Sat, 09 May 2026 23:25:33 +0000
Message-ID: <518524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518524
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous `updateScript` was broken for two reasons:

1. **Cloudflare protection**: it scraped `anydesk.com/en/downloads/linux` to find the latest version, which is protected by Cloudflare and fails in automated environments.
2. **Multi-arch hash update**: the script used `genericUpdater` which relies on `update-source-version`, which only updates the hash for the platform it runs on — leaving the other arch with a stale hash.

This rewrites the `updateScript` as a standalone `update.sh` following the pattern used by other packages in nixpkgs:
- Fetches the latest version from `rpm.anydesk.com/rhel/x86_64/Packages/`, a plain nginx directory listing with no Cloudflare protection
- Explicitly declares its dependencies via the `nix shell` shebang
- Updates both `x86_64-linux` and `aarch64-linux` hashes in `pin.json` in a single run, regardless of the host platform

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/518524
base-commit: 4a29d733e8a7d5b824c3d8c958a946a9867b3eb2
