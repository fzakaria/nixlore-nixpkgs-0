From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rimsort: 1.14.1 -> 1.17.1, add twstagg as maintainer, drop patches for upstream env hooks
Date: Fri, 16 Oct 2026 17:04:27 +0000
Message-ID: <574912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574912
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream v1.16.0 (RimSort/RimSort#2528) added first-class Nix support, including packager env hooks that make the downstream source patches obsolete:

- `RIMSORT_LAUNCH_PREFIX` (`apply_launch_prefix` in `app/utils/generic.py`) covers game and SteamCMD launches inside the Steam runtime, replacing `steam-run.patch`.
- `RIMSORT_TODDS_PATH` (`app/utils/todds/wrapper.py`) points at the nixpkgs `todds`, replacing `todds-path.patch`.
- `matches_wrapped_program()` in `app/windows/runner_panel.py` matches wrapped programs by executable basename, so steamcmd detection works through the launch prefix (upstream regression test in `tests/windows/test_runner_panel.py`).

Upstream v1.17.0 adapts Qt object lifetimes to PySide6 6.12 and bumps the dependency, keeping the test suite green against nixpkgs' Qt 6.12.

Upstream v1.17.1 restores dragging mods between lists on PySide6 6.12.

Consequences in the package:

- Both `replaceVars` patches are dropped; tests now run against the same unpatched tree upstream uses.
- The `steamworksSrc` fetchzip (SDK 162 via web.archive.org) is gone: the Steamworks libraries are vendored in-tree under `libs/` now. `valveSDK` stays in `meta.license` for the shipped `libs/libsteam_api.so`.
- The three tests that were disabled because the patches hard-coded executable paths are re-enabled (they pass unpatched).
- Ships a `version.xml` so the app reports its version instead of "Unknown version" (mirrors the upstream flake package).
- Adds me (`twstagg`) as co-maintainer; I maintain upstream RimSort.

Changelog: https://github.com/RimSort/RimSort/releases/tag/v1.17.0

## AI disclosure

Per the automation/AI policy: this PR text and the commits were drafted with LLM assistance (OpenCode agent "Bob", model Qwen3.8-Flash-Yamz). All changes were manually reviewed by me, built, and tested before submission; commits carry `Assisted-by:` trailers.

## `nixpkgs-review` result

---
### `x86_64-linux`
```
<details>
  <summary>:white_check_mark: 1 package built:</summary>
  <ul>
    <li>rimsort</li>
  </ul>
</details>
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574912
base-commit: 3f167c7628032c931599b3bfb06c3fdc6538a04e
