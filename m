From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sat, 03 Oct 2026 11:50:14 +0000
Message-ID: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `opencode` and `opencode-desktop` from `1.19.0` to `2.0.32`.

### Summary of changes:
- `opencode`:
  - 1.19.0 -> 2.0.32
  - Single `node_modules` outputHash using `--cpu=* --os=*` and stripping Windows `.exe` binaries
  - Export JSON schemas via `passthru.jsonschema` (`cli.json`, `config.json`, `theme.json`). Since 2.0.30 the general config schema is generated from `packages/schema/script/config-schema.ts` instead of being a static file.
  - Wrap with `wayland` on Linux for clipboard image paste support
  - Fix `wrapProgram` arg ordering for Darwin compatibility
  - Remove legacy `opencode-stable.db` wrapper script
- `opencode-desktop`:
  - 1.19.0 -> 2.0.32
  - Upgrade to `electron_44`
  - Bundle `opencode` v2 CLI backend

Release tag: https://github.com/anomalyco/opencode/releases/tag/v2.0.32

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

cc @delafthi @DuskyElf @graham33 @xiaoxiangmoe @staticdev @MattSturgeon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569770
base-commit: cde8761548448d2abdd7e3e265179a7dbd364f16
