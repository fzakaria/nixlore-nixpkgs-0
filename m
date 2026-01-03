From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.supabase-auth: init at 2.28.0
Date: Sat, 03 Jan 2026 07:00:26 +0000
Message-ID: <476518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `python3Packages.supabase-auth` (import name: `supabase_auth`) packaged from PyPI `supabase_auth` 2.28.0.

While nixpkgs already provides `python3Packages.gotrue`, upstream has deprecated the `gotrue` distribution name in favor of `supabase_auth`, and downstream consumers are migrating their imports accordingly (e.g. `from supabase_auth import ...`). This PR provides the new package name/module to match upstream naming and avoid import failures for consumers expecting `supabase_auth`.

Note: upstream pins the build backend requirement as `uv_build>=0.8.3,<0.9.0` in `pyproject.toml`. nixpkgs currently provides `uv-build` 0.9.x, so this PR relaxes the upper bound to `<0.10.0` to allow non-isolated PEP-517 builds with the nixpkgs backend.

Homepage: https://github.com/supabase/supabase-py/tree/v2.28.0/src/auth
PyPI: https://pypi.org/project/supabase-auth/2.28.0/
Upstream deprecation/migration references:
- https://pypi.org/project/gotrue/ (deprecation notice)
- https://github.com/supabase/supabase-py/issues/1166
- https://github.com/orgs/supabase/discussions/37798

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
  - `nix build -L .#python3Packages.supabase-auth`
  - `python -c "import supabase_auth"` via `python3.withPackages`

- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476518
base-commit: 5cb930dd992abfca5733d50a0d05e4adf96cb305
