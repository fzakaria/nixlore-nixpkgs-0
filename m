From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kotonoha: 0.2.1 -> 0.2.3
Date: Mon, 07 Sep 2026 23:36:52 +0000
Message-ID: <561087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561087
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update kotonoha from 0.2.1 to 0.2.3. Move the version and source hash into `hashes.json` and add `passthru.updateScript` to fetch the latest GitHub release and refresh both values. The script skips versions that are not newer and only replaces the JSON after fetching and hashing the source successfully.

Release notes: [v0.2.2](https://github.com/locez/kotonoha/releases/tag/v0.2.2), [v0.2.3](https://github.com/locez/kotonoha/releases/tag/v0.2.3).

Validation: built with `nix-build -A kotonoha --no-out-link --option sandbox false` in an OrbStack aarch64-linux Nix container. The build runs runtime dependency checks, Python imports, desktop-file validation, checks for the installed launcher and native library, and `kotonoha --help`. ShellCheck, nixfmt, and the updater's 0.2.1-to-0.2.3 and already-current paths also passed.

The PR author also manually tested kotonoha on a physical x86_64-linux machine and reported that it worked without issues.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files (manually tested by the PR author on a physical x86_64-linux machine).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

Automation disclosure: OpenAI Codex (GPT-6) assisted with the code, update script, commit message, PR description, and validation commands. Validation used Nix, ShellCheck, nixfmt, and an OrbStack container.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561087
base-commit: 15721fe9a43a1548816cd235ae287eca32608452
