From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.pdftotext: fix build
Date: Thu, 28 May 2026 14:00:38 +0000
Message-ID: <525219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525219
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `pdftotext` for https://github.com/NixOS/nixpkgs/pull/521260 by applying upstreamable compatibility patches submitted to the upstream SourceHut patch tracker.

The patches cover:

- `cxx-sources`/modern Cabal metadata for the C++ sources
- the `range` 1.0 `Ranges` API migration in the CLI
- relaxed stale dependency bounds for the current Haskell package set

Patch submissions:

- https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69754
- https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69755
- https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69756

(done with codex gpt-5)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Additional validation:

- `git diff --check`
- `nix shell nixpkgs#nixfmt -c nixfmt --check pkgs/development/haskell-modules/configuration-common.nix`
- SourceHut `fetchpatch` mbox URLs for all three patches fetched and normalized successfully with the committed hashes
- `nix build -L --show-trace .#haskell.packages.ghc984Binary.pdftotext --no-link` on `claude-netcup` with `range-1.0.0.0`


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
GitHub: https://github.com/NixOS/nixpkgs/pull/525219
base-commit: b8880df8ac8f6a4fb1132d88e277ac96469a4bd2
