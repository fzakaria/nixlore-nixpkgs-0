From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Thu, 26 Feb 2026 23:14:47 +0000
Message-ID: <494511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the Supabase Python client stack to **v2.28.0**, aligning nixpkgs with upstream’s `supabase/supabase-py` monorepo.

Fixes #480059
Related: #476392

Packaging changes:
- Fetch from `supabase/supabase-py` at `v2.28.0` and build individual subprojects via `sourceRoot` (`src/<project>`).
- Relax upstream’s pinned `uv_build` upper bound (`<0.9.0`) to allow nixpkgs’ `uv-build` 0.9.x.

Changelog:
- https://github.com/supabase/supabase-py/blob/v2.28.0/CHANGELOG.md
- https://github.com/supabase/supabase-py/releases/tag/v2.28.0

nixpkgs-review note:
- `python3Packages.exegol` is already failing on `master` due to `storage3` runtime dependency checks (missing `pydantic`). This PR updates the Supabase stack and fixes the `storage3` issue, but `exegol` (in version `5.1.2` still fails due to a strict `pydantic~=2.11.1` constraint vs nixpkgs `pydantic 2.12.x`. This should be handled in a follow-up PR (update `exegol` to version `5.1.8`).

## Things done

- Built on platform:
  - [x] x86_64-linux (NixOS)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

  Commands run:
  - `nix build -L .#python3Packages.postgrest`
  - `nix build -L .#python3Packages.supabase`
  - `nix build -L .#python3Packages.realtime`
  - `nix build -L .#python3Packages.storage3`
  - `nix build -L .#python3Packages.supabase-auth`
  - `nix build -L .#python3Packages.supabase-functions`

- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494511
base-commit: 4a9c28f19e6eef3e2dd17bc2732616b5d1ea6bbb
