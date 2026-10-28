From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skillshare: init at 0.37.1
Date: Wed, 28 Oct 2026 20:07:32 +0000
Message-ID: <580216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580216
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[skillshare](https://github.com/runkids/skillshare) syncs AI agent skills, agents, MCP servers and plugins from a single source to the tools that read them (Claude Code, Codex, Cursor, Gemini CLI, …), and shares them across machines and teams through git.

- Built from source with the same flags as upstream's `.goreleaser.yaml`; the web UI is not embedded, the binary downloads it to its cache on first `skillshare ui`.
- The binary is wrapped with `gitMinimal` appended to `PATH` (`wrapProgram --suffix`): installing, syncing, pushing and pulling skills all shell out to `git` (about 270 `exec.Command("git", …)` calls, with no setting for its path). Being a suffix, a user's own git still wins when there is one.
- Ships bash, fish and zsh completions.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

This package was written with the help of Claude Code (claude-opus-5-5), as recorded in the commit's `Assisted-by:` trailer. I reviewed the derivation, built it and tested the binary myself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580216
base-commit: 569e7532d1ce7f31089ba53e5f4dcd2cad4ab1c7
