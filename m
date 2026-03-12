From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] volatility3: fix read-only symbol/cache paths
Date: Thu, 12 Mar 2026 00:09:35 +0000
Message-ID: <499092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499092
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ## Summary

  - Wrap `vol` and `volshell` so Volatility 3 uses writable XDG-style defaults for symbols and cache instead of trying to write under `/nix/store`
  - Add `caverav` to `volatility3`'s `meta.maintainers`

Resolves #395974
Resolves #374085

Cause: Volatility 3 includes packaged symbol directories under its installed Python module tree. On NixOS those paths live in `/nix/store` and are read-only. When Volatility needs to generate or download Windows symbols, upstream writes to the first symbol directory, which can fail against the store path.

Why wrapping: Upstream already supports `--symbol-dirs` and `--cache-path`, so nixpkgs can redirect runtime state without patching Python sources. Wrapping the installed executables is the (I think) smallest upstream-aligned fix and preserves normal CLI behavior.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499092
base-commit: 5648767c28de8f681f24437fe19c66e132dac1c8
