From: "PhysShell" <PhysShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/command-not-found: stop prompting on EOF
Date: Wed, 21 Oct 2026 05:44:23 +0000
Message-ID: <576697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576697
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both auto-run prompts in command-not-found.pl read <STDIN> inside while (1) without checking for EOF.

Pressing Ctrl-D, closing stdin, or exhausting a pipe makes the loops spin indefinitely, flooding stderr with prompts and Perl warnings while consuming 100% CPU.

Reproduced on NixOS-WSL with NIX_AUTO_RUN=1. The unmodified script produced over 100 MB of output in 3 seconds before being killed.
### Change

- Exit with status 127 on EOF in both the single-candidate confirmation and multiple-candidate selection prompts.
- Add nixosTests.command-not-found-auto-run with a small SQLite fixture and a fake nix-shell, requiring no network access.
- Cover valid and invalid answers, EOF, and Ctrl-D through pipes and a real PTY.

### Testing

- `nix-build -A nixosTests.command-not-found-auto-run`: 18/18 tests pass on x86_64-linux (KVM).
- Negative control (fix reverted): all 8 EOF/Ctrl-D cases fail with timeout (124), while the 10 normal-input cases pass.
- `nix-build ci -A fmt.check`: no changes.

### Related

- #512785 and #574536 restructure the module and its tests but don't address EOF. This fix is independent and can be adapted if either lands first.

### AI disclosure

I wrote this change with Claude Code (Opus 5.5): it diagnosed the loop, drafted the patch, the test and this description, and ran the checks above. I reviewed the diff and test results before submitting. The commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576697
base-commit: 65ac15a93954a6069e018e06649c739dbad183fc
