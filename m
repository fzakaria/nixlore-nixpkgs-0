From: "christofmuc" <christofmuc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] knobkraft-orm: 2.7.2 -> 2.10.0
Date: Fri, 04 Sep 2026 16:01:48 +0000
Message-ID: <559948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559948
X-GitHub-Login: christofmuc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update KnobKraft Orm from 2.7.2 to 2.10.0, using the upstream release tag and a new source hash including submodules.

The existing downstream patch hardcodes the application's version as 2.7.1. Pass the package version through CMake instead, so the application and package agree and future updates do not need another patch edit. Also correct `CMAKE_INTERPROCEDURAL_OP` to `CMAKE_INTERPROCEDURAL_OPTIMIZATION` so CMake recognizes the existing option. Retain the existing archive workaround. Upstream PR https://github.com/christofmuc/KnobKraft-orm/pull/486 was closed without merging.

Install the 83 bundled Python adaptations and their five support packages under `share/knobkraft-orm/adaptations`. Update all four bundled-adaptation lookup locations so Python imports, discovery, built-in synth names and adaptation export use this directory. Wrap the launcher with `PYTHONHOME` pointing at the packaged Python 3.12 runtime, so standard-library extension modules such as `math`, `_struct` and `binascii` can be imported. Without these two fixes the application opens but lacks some or all Python synth support.

Related: https://github.com/NixOS/nixpkgs/pull/493880 is an open automated update to 2.9.0. This proposed update targets the newer upstream release and fixes the stale application version as well.

Release notes: https://github.com/christofmuc/KnobKraft-orm/releases/tag/2.10.0

Upgrade considerations: updates from 2.7.x cross the database migration introduced in 2.8.0; Orm automatically backs up the database before attempting the migration. Version 2.10.0 also requires an explicit reindex for affected Roland JV/JD-Xi/XV patches, and recordings named by old fingerprints are not automatically renamed. See https://github.com/christofmuc/KnobKraft-orm/blob/2.10.0/docs/roland-fingerprints.md and https://github.com/christofmuc/KnobKraft-orm/blob/2.10.0/release_notes/2.8.0.md.

## Validation

The exact PR commit `71d7582d2c0c01100d7ce8fc9ea0775761694e6b` built successfully on x86_64-linux using Nix 2.18.1 in Ubuntu 24.04 WSL2. Nix verified the source and submodule hash. The resulting store path was `/nix/store/13gf4wzskf8g0b71gpm8zxlqqpbkmk6z-KnobKraft-orm-2.10.0`.

The installed package contains all 83 Python adaptations and five support packages under `share/knobkraft-orm/adaptations`; `bin/adaptations` is absent. Starting the generated wrapper without manually setting `PYTHONHOME` opened the V2.10.0 main and Quick Access windows under Xvfb. The fresh application log contains 83 `Loaded module` entries and no warnings, errors, failures or tracebacks.

`nixpkgs-review pr 559948` completed successfully on x86_64-linux. It built `knobkraft-orm` and the affected `nixpkgs-manual`; its unrelated NixOS test-system entry was blacklisted by the tool. `Lint / treefmt`, parsing, nixpkgs-vet, commit checks and package evaluation passed in upstream CI. The initially rate-limited labeling job was rerun by Nixpkgs automation and now passes.

No hardware MIDI test was possible because WSL has no `/dev/snd/seq`. aarch64 builds and full interactive desktop use were not tested.

## Things done

- Built on platform:
  - [x] x86_64-linux.
  - [ ] aarch64-linux: not built.
- [x] Ran `nixpkgs-review` on x86_64-linux.
- [x] Tested the packaged launcher, application startup and all 83 Python adaptation imports.
- [x] Added the database upgrade and Roland reindexing notice to Nixpkgs release notes.
- [x] Reviewed contribution guidelines, commit conventions and disclosure requirements.
- [x] Follows the automation/AI policy; the changes were reviewed by @christofmuc before submission.

AI disclosure: OpenAI Codex using GPT-5.6-sol assisted with the packaging changes, investigation, validation commands and this description. The changes were reviewed by @christofmuc before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559948
base-commit: 6e2d3fe12f15d592ebd45e721f65831232838b2e
