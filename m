From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Sat, 24 Jan 2026 19:38:06 +0000
Message-ID: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces a mechanism to progressively enable modern Nix build defaults (`__structuredAttrs`, `strictDeps`, `enableParallelBuilding`) for packages in `pkgs/by-name`, starting with directories that have minimal reverse dependencies.

### Changes

Adds configurable `enhancedDefaultRanges` to `pkgs/top-level/by-name-overlay.nix` to specify which shard ranges get enhanced defaults. Packages in these ranges automatically receive:
- `__structuredAttrs = true`
- `strictDeps = true`
- `enableParallelBuilding = true`

Initial range is `_0` to `a-`. Multiple ranges supported so people are not limited to sequential migration
```nix
enhancedDefaultRanges = [
  { from = "_0"; to = "a-"; }
  { from = "b0"; to = "c-"; }
  { from = "z0"; to = "zz"; }
];
```

Remaining commits fix packages that broke with these new defaults.

### Trade-off

This makes moving packages from `all-packages.nix` to `pkgs/by-name` harder for affected ranges, as it will trigger rebuilds due to the new defaults being applied.

---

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
GitHub: https://github.com/NixOS/nixpkgs/pull/483445
base-commit: ed4ecd3a0874a3fecddf9580748037756f15888e
