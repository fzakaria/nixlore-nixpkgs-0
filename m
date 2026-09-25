From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] librelane: allow ciel 3.x; pdk-ciel: 2.6.1 -> 3.0.0
Date: Fri, 25 Sep 2026 06:19:46 +0000
Message-ID: <566725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566725
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Andreas: I believe the generated message below and the whole PR is right.
Now Claude:

## Summary

Supersedes/incorporates #566590 (r-ryantm's automated `pdk-ciel: 2.6.1 -> 3.0.0` bump), which was failing `nixpkgs-review` because `librelane` depends on `pdk-ciel` and its `pyproject.toml` pins `ciel>=2.3.1,<3`.

## Fix

- `librelane`: add `ciel` to `pythonRelaxDeps`. librelane only uses `ciel.Family.by_name`, `ciel.get_ciel_home`, and `ciel.fetch()` (see `librelane/container.py`, `librelane/flows/cli.py`, `librelane/config/config.py`), all of which are present and API-compatible in ciel 3.0.0 (confirmed against ciel's own 2.6.1...3.0.0 diff, which only adds an `ihp-sg13cmos5l` PDK family and removes an unrelated `get`/`push` API that librelane doesn't use). librelane's own upstream `pyproject.toml` pin (`ciel>=2.3.1,<3`) hasn't been updated yet even in its latest release (3.0.14) or dev tag (3.1.0.dev3), so this is a nixpkgs-side relaxation, not upstream support.
- `pdk-ciel`: 2.6.1 -> 3.0.0 (cherry-picked from #566590).

## Verified

- `nix build .#librelane` succeeds, including `pythonCatchConflictsPhase` and `pythonImportsCheckPhase`.
- `librelane --version` runs.
- Directly imported the built `ciel` 3.0.0 package and confirmed `get_ciel_home`, `Family.by_name` (`sky130`, `gf180mcu`, `ihp-sg13`), and `fetch` are all present and match the call sites librelane uses.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via one or more NixOS test(s) if the change may impact the module system
- [ ] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Tested basic functionality of all binary files (`nix build`, `--version`, direct API check)
- [ ] Determined the impact on package closure size (by comparing the sizes before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

Assisted by Claude Code (Claude Sonnet 5, Anthropic) for investigation, verification, and drafting this PR.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566725
base-commit: ffb2a6e0dff68963e611c93905c7758970c4dbdf
