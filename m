From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Sat, 03 Jan 2026 08:33:00 +0000
Message-ID: <476532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `python3Packages.supabase-functions` (import name: `supabase_functions`) packaged from PyPI `supabase_functions` 2.28.0.

nixpkgs already provides `python3Packages.supafunc`, but upstream has deprecated the `supafunc` distribution name in favor of `supabase_functions`. Downstream consumers are migrating their dependency name and imports accordingly (e.g. `from supabase_functions import ...`). This PR introduces the `supabase-functions` package/module name to match upstream naming and avoid import failures for consumers expecting `supabase_functions`, while keeping `supafunc` available for compatibility.

Note: upstream pins the build backend requirement as `uv_build>=0.8.3,<0.9.0` in `pyproject.toml`. nixpkgs currently provides `uv-build` 0.9.x, so this PR relaxes the upper bound to `<0.10.0` to allow non-isolated PEP-517 builds with the nixpkgs backend (consistent with uv’s build-backend documentation).

Homepage: https://github.com/supabase/supabase-py/tree/v2.28.0/src/functions
PyPI: https://pypi.org/project/supabase-functions/
Upstream deprecation/migration reference:
- https://pypi.org/project/supafunc/ (deprecation notice)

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

  Commands run:
  - `nix build -L .#python3Packages.supabase-functions`
  - `python -c "import supabase_functions"` via `python3.withPackages`

- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476532
base-commit: fe0360e3d2c6364bd9a3cba991d6e097b5a4b48d
