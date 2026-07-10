From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Fri, 10 Jul 2026 19:48:56 +0000
Message-ID: <540488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces the `brave-origin` variant and extracts a shared builder for Brave. 

- `brave`:  new, 1.92.144
- `brave-origin`: new, 1.92.144

[Brave Origin](https://support.brave.app/hc/en-us/articles/38561489788173-What-is-Brave-Origin) is a stripped-down build of the browser that drops the non-privacy extras (rewards, wallet, AI, etc.) while keeping Shields and the Chromium-based engine.

This is a continuation of #513143. To address @buckley310's [concerns](https://github.com/NixOS/nixpkgs/pull/513143#issuecomment-4930564783) about the maintenance burden of nightly and beta versions, this new PR is **strictly scoped to stable channels only**. Since the `brave-origin` stable releases are tied directly to the standard `brave` stable releases, the maintenance overhead is effectively zero. As @buckley310 [suggested](https://github.com/NixOS/nixpkgs/pull/513143#issuecomment-4757164630), experimental beta/nightly channels are better suited for a separate flake or repository.

All references to `beta` and `nightly` channels have been removed from the package and the update script.

The shared builder lives outside `pkgs/by-name/` because `by-name` forbids cross-directory file references, which rules out sharing one `make-brave.nix` across multiple by-name packages. Layout follows the `firefox{,-esr-*}` pattern.

**cc**
cc package maintainers: @uskudnik, @jefflabonte, @nasirhm, @buckley310
cc @Dreaming-Codes (author of #513143).

## Things done

- Built on platform:
  - [x] x86_64-linux (both packages — `nix-build -A brave -A brave-origin`)
  - [x] aarch64-linux
  - [x] aarch64-darwin
- [x] Verified each commit evaluates cleanly in isolation (each expected attribute builds at every intermediate commit).
- [x] `brave` store path is unchanged between master and the refactor commit.
- [x] Tested basic functionality of all binary files: each `./result/bin/brave{,-origin} --version` reports the correct channel name.
- [x] Ran the maintainer check: `nix-build lib/tests/maintainers.nix`.
- [x] Ran `nixfmt` on every touched `.nix` file.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540488
base-commit: ea4c60137f1c51e53ee5efc966477f949510b611
