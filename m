From: "Dreaming-Codes" <Dreaming-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] brave,brave-beta,brave-nightly,brave-origin-beta,brave-origin-nightly: share builder, init 1.90.114, 1.91.111, 1.91.110, 1.91.111
Date: Fri, 24 Apr 2026 18:46:40 +0000
Message-ID: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the beta and nightly channels of Brave, plus both channels of the new Brave Origin variant, on top of a shared builder so the five packages can be kept in sync from a single `update.sh`.

- `brave` — unchanged (stable, 1.89.137)
- `brave-beta` — new, 1.90.114
- `brave-nightly` — new, 1.91.111
- `brave-origin-beta` — new, 1.91.110
- `brave-origin-nightly` — new, 1.91.111

[Brave Origin](https://support.brave.app/hc/en-us/articles/38561489788173-What-is-Brave-Origin) is a stripped-down build of the browser that drops the non-privacy extras (rewards, wallet, AI, etc.) while keeping Shields and the Chromium-based engine. Upstream only publishes it on the beta and nightly tracks.

### Supersedes #511131

This PR supersedes #511131 (which initialised `brave-origin` as a parallel copy of `pkgs/by-name/br/brave/`) by folding both flavors — the regular browser and Origin — through a single `make-brave.nix` parameterised by `channel` and `flavor`. That removes the maintenance tax of having two near-identical derivations and matches the suggestion [`@buckley310`](https://github.com/NixOS/nixpkgs/pull/511131#issuecomment-4274608691) and [`@Bad3r`](https://github.com/NixOS/nixpkgs/pull/511131#issuecomment-4306410681) raised on that thread. Thanks to [`@WitteShadovv`](https://github.com/WitteShadovv) for the original work that informed the layout here.

The shared builder lives outside `pkgs/by-name/` because by-name forbids cross-directory file references, which rules out sharing one `make-brave.nix` across multiple by-name packages. Layout follows the `firefox{,-beta,-nightly,-devedition,-esr-*}` pattern.

### cc

cc package maintainers: @uskudnik, @rht, @jefflabonte, @nasirhm, @buckley310

cc @WitteShadovv (author of #511131).

## Things done

- Built on platform:
  - [x] x86_64-linux (all five packages — `nix-build -A brave -A brave-beta -A brave-nightly -A brave-origin-beta -A brave-origin-nightly`)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Verified each commit evaluates cleanly in isolation (each expected attribute builds at every intermediate commit).
- [x] `brave` store path is unchanged between master and the refactor commit.
- [x] Tested basic functionality of all binary files: each `./result*/bin/brave{,-beta,-nightly,-origin-beta,-origin-nightly} --version` reports the correct channel name.
- [x] Ran the maintainer check: `nix-build lib/tests/maintainers.nix`.
- [x] Ran `nixfmt` on every touched `.nix` file.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513143
base-commit: a4bb1c91fb42d2a32e09bac530ebc145308497ec
