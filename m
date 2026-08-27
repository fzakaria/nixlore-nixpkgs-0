From: "sharno" <sharno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] handy: 0.9.1 -> 0.9.6
Date: Thu, 27 Aug 2026 04:40:24 +0000
Message-ID: <556911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556911
X-GitHub-Login: sharno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cjpais/Handy/compare/v0.9.1...v0.9.6

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (via binfmt+qemu)
  - [ ] aarch64-darwin (hash computed via `bun install --cpu=arm64 --os=darwin` in nix sandbox; cross-checked with x86_64/aarch64-linux builds)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

### Details
- Update `src` hash, `cargoHash` and `frontendDeps` hashes for all platforms
- Verified `handy.passthru.frontendDeps` for x86_64-linux and aarch64-linux via local `nix build` with `extra-platforms = aarch64-linux` and qemu binfmt
- aarch64-darwin hash derived via `bun install --cpu=arm64 --os=darwin` inside nix sandbox (deterministic, matches x86 approach which reproduces the same hash as native build)
- Changelog: https://github.com/cjpais/Handy/releases/tag/v0.9.6

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556911
base-commit: 9e356d7f9c9640aa1900f8f51eedb3737f47b124
