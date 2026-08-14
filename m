From: "rschaffar" <rschaffar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gogcli: 0.29.0 -> 0.36.0
Date: Fri, 14 Aug 2026 16:45:43 +0000
Message-ID: <552706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552706
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #536328 by updating gogcli to the current v0.36.0 release and including the required linker-path fix.

cc @macalinao

Upstream changes: https://github.com/openclaw/gogcli/compare/v0.29.0...v0.36.0

The upstream Go module moved from `github.com/steipete/gogcli` to
`github.com/openclaw/gogcli`. The old `ldflags` targets were silently ignored,
leaving the embedded commit and build date empty even though the version itself
was present.

This update:

- updates gogcli from 0.29.0 to 0.36.0;
- updates all linker targets to the current Go module path;
- strengthens `passthru.tests.version` to verify the version, tag, and build date.

Verified on `x86_64-linux`:

- `nix build --no-link --print-out-paths .#gogcli`;
- `nix build --no-link --print-out-paths .#gogcli.tests.version`;
- `nix run nixpkgs#nixpkgs-review -- rev HEAD -b master -p gogcli --no-shell --print-result`
  at `e2fdd56864951db0cdecf79f1e68d17fb6a82d54`: one package built;
- installed on a NixOS system and confirmed:
  - direct and wrapped version metadata;
  - authenticated, bounded read-only Gmail search;
  - authenticated, bounded read-only Calendar event listing;
  - authenticated, bounded read-only Drive listing.

Verified on `aarch64-linux` under binfmt emulation:

- `nix build --no-link --print-out-paths .#legacyPackages.aarch64-linux.gogcli`;
- `nix build --no-link --print-out-paths .#legacyPackages.aarch64-linux.gogcli.tests.version`;
- confirmed the resulting binary is an ARM aarch64 ELF executable;
- executed the binary and confirmed its version, tag, and build date metadata.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (under binfmt emulation)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

## Automation/AI disclosure

The routine version and hash update was produced with `nix-update`. The
linker-path diagnosis, regression-test change, validation plan, and this pull
request summary were prepared with assistance from pi
(`openai-codex/gpt-5.6-sol`). I reviewed the changes and test results.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552706
base-commit: d741393c4e6450038828e47a5394e91bc7d6da32
