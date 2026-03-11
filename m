From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sbarlua: 5.4 -> 5.5; add new maintainer
Date: Wed, 11 Mar 2026 08:04:59 +0000
Message-ID: <498766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498766
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `sbarlua` from `lua54Packages` to `lua55Packages` to track the upstream SbarLua release that added Lua 5.5 support. Homebrew's `lua` formula recently upgraded to 5.5, causing the previously built `sketchybar.so` (targeting `lib/lua/5.4/`) to no longer be found at runtime. This update bumps the package to the latest upstream commit, rebuilds against Lua 5.5, and installs the module to the correct `lib/lua/5.5/` path.

Also adds `kaynetik` as a co-maintainer.

**Changes:**
- `lua54Packages` → `lua55Packages` throughout
- `rev` + `hash` updated to latest upstream commit (`2026-03-06`)
- `version`: `0-unstable-2024-08-12` → `0-unstable-2026-03-06`
- `maintainers`: added `kaynetik`
- `maintainers/maintainer-list.nix`: added `kaynetik` entry

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [ ] Tests in `lib/tests` or `pkgs/test`
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files — `sketchybar.so` present and loads correctly under Lua 5.5
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking
- NixOS Release Notes
  - [ ] Module addition
  - [ ] Module update
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498766
base-commit: 55ed2016c8d3e8cbc6bb9e3c8753862ab5e6a106
