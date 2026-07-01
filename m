From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Wed, 01 Jul 2026 18:47:47 +0000
Message-ID: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lock **mimalloc** and **cadical** pins for lean4 in `cmake-content.json` (normal `fetchFromGitHub` FODs) and add `passthru.updateScript` so r-ryantm / `update.nix` can bump lean and refresh the lock.

Closes #536990.

### What changed
- `cmake-content.json` — lock for mimalloc + cadical (owner/repo/tag/hash)
- Offline mimalloc:
  - Lean ≤4.30 (`ExternalProject`): rewrite git clone → `SOURCE_DIR` FOD
  - Lean ≥4.31 (`FetchContent`): `FETCHCONTENT_SOURCE_DIR_MIMALLOC` + `FETCHCONTENT_FULLY_DISCONNECTED`
  - stage/runtime paths that expect `LEAN_BINARY_DIR/../mimalloc/...` pointed at the FOD
- Drop `mimalloc.patch`
- `cadical` package version tracks lock tag (`rel-2.1.2` → nixpkgs `2.1.2`); add that hash to `cadical`’s version map
- `passthru.updateScript`:
  1. `gitUpdater` with `rev-prefix = "v"` and `ignoredVersions = "-rc"`
  2. `update-cmake-content.py`: EP regex first, then FetchContent dependency provider (**FC wins** on name clash); sets `NIX_PATH=nixpkgs=<checkout>` so `nix-prefetch-github` works without host channels
- Bump **4.30.0 → 4.31.0** as the first update exercising this path (upstream pins unchanged: mimalloc `v2.2.3`, cadical `rel-2.1.2`)

### Why
lean4 had no `updateScript`, so the bot never opened version bumps. mimalloc/cadical must stay aligned with upstream CMake pins; the lock + second update step refresh those FODs when lean’s src moves.

### Testing notes (draft)
Evidence on this machine (x86_64-linux), **not** a full `lean4` package build:
- `nix-instantiate -A lean4` succeeds for 4.31.0
- content FODs for mimalloc + cadical fetch
- `update-cmake-content.py` succeeds with broken host `NIX_PATH` (lock rewrite)
- `nix-shell maintainers/scripts/update.nix --argstr package lean4` → 4.30.0 → **4.31.0**, lock keeps both deps
- Full `nixpkgs-review pr 537536` on x86_64-linux: **lean4 built** (see review comment)

### AI disclosure
Produced with assistance from an LLM (Grok 4.3 / xAI); human-reviewed before submission. Commit trailer: `Assisted-by: Grok 4.3 (xAI)`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/537536
base-commit: eeb2c37862a68d9582fbe60767df167c726fd3da
