From: "viewer12" <viewer12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nexus-shell: init at 1.6.9
Date: Sun, 09 Aug 2026 10:23:00 +0000
Message-ID: <550734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550734
X-GitHub-Login: viewer12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Nexus Shell, a native macOS SSH workspace distributed as a signed and notarized Apple Silicon DMG. The package installs the app bundle without fixups so the upstream code signature remains intact.

Homepage: https://nexusshell.app/
Release: https://github.com/viewer12/Nexus-Shell-Releases/releases/tag/v1.6.9

### Validation

Fork-only Apple Silicon workflows built the package with Nix and verified that:

- `result/Applications/Nexus Shell.app` exists
- `CFBundleShortVersionString` is `1.6.9`
- the main executable is `arm64`
- `codesign --verify --deep --strict` succeeds
- LaunchServices can start the app from the Nix output and the `Nexus Shell` process remains alive during the smoke-test window

Build and metadata validation: https://github.com/viewer12/nixpkgs/actions/runs/31308131687

Launch smoke test: https://github.com/viewer12/nixpkgs/actions/runs/31308905367

The application has not yet been interactively inspected by the responsible developer from the Nix store, so this remains a draft pending final human review and UI smoke testing.

### Automation/AI disclosure

This package definition, validation workflow, commit message, and pull request text were prepared with assistance from OpenAI Codex (GPT-5.6). The deterministic validation workflows and their successful results are linked above. This PR is intentionally marked draft until the developer performs the responsible-person review required by the Nixpkgs automation/AI policy. The commit includes the required `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the automation/AI policy for a draft contribution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550734
base-commit: 5abd6e7347ce50c5dd1425d3eb2d27e1fb5c8223
