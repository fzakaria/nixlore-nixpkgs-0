From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agent-safehouse: 0.11.0 -> 0.13.1
Date: Tue, 01 Dec 2026 18:34:04 +0000
Message-ID: <596214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596214
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `agent-safehouse` from 0.11.0 to 0.13.1. The release fixes subprocess lookup for Node-based agents and named herdr sessions. The Nixpkgs release notes summarize the breaking sandbox defaults introduced since 0.11.0. [Upstream release notes](https://github.com/eugene1g/agent-safehouse/releases/tag/v0.13.1)

Declare Bash as a runtime dependency so Nix patches the generated executable’s shebang. Preserve the build’s `PATH` for the install version check because Safehouse calls `dirname` during startup.

## Things done

- [x] Fits [CONTRIBUTING.md] and [pkgs/README.md].
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files. The installed `safehouse --version` reported 0.13.1, and `safehouse -- /usr/bin/true` exited successfully.
  - [x] `nix-build -A agent-safehouse --no-out-link --option sandbox true` passed, including the install version check.
  - [x] `nixfmt --check`, package version evaluation, and source hash verification passed.
- [Nixpkgs Release Notes]
  - [x] Package update with breaking changes.

The full upstream test suite and Nixpkgs manual build were outside this verification.

## Automation and AI disclosure

Codex (`gpt-6.2-sol`) assisted with the packaging changes, release-note entry, commit message, verification, and this PR description. Verification used `nix-update`, Nix build and evaluation commands, `nix hash path`, `nixfmt`, and the CLI smoke tests above. The submitting maintainer reviewed the changes before submission.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596214
base-commit: 0dbf9a30f8b7ed94989d4114ee1cbb1bccafee2f
