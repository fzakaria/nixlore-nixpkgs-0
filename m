From: "agustinrojas1" <agustinrojas1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] whykey: init at 2.4.0
Date: Fri, 16 Oct 2026 12:44:27 +0000
Message-ID: <574829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574829
X-GitHub-Login: agustinrojas1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[whykey](https://github.com/agustinrojas1/whykey) is a CLI that explains where a key combination is handled on Linux: which layer (remapper, compositor or window manager, terminal, TTY driver, input method, multiplexer, application) takes it, what it does with it, and the file and line that bind it. Rust, MIT.

I'm the upstream author and add myself as maintainer in a separate commit.

Notes on the package:
- Installs the binary, the `whykey-nvim`/`whykey-vscode`/`whykey-emacs` editor extensions (Python scripts, shebangs patched to `python3`), the vscode defaults table they read from `../share/whykey`, and the man page.
- One upstream test is skipped: it spawns `sleep` with `argv[0]` set to `vim`, which the multi-call coreutils binary rejects as an unknown program. The test will be fixed upstream so the skip can go at the next release.

## AI disclosure

This PR was prepared with Claude Code (Claude Opus 5.5): it wrote `package.nix` and the maintainer entry, ran the builds and tests listed below, and drafted this description. Both commits carry an `Assisted-by:` trailer. It is opened as a draft: I will review the diff myself and mark it ready for review only after that.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Built with `nix-build -A whykey` and `sandbox = true` (in the `nixos/nix` container): the upstream test suite passes with the one skip above, and `versionCheckHook` passes. Checked `whykey --version`, `whykey ctrl+c`, `whykey-vscode --test`, the patched extension shebangs, and `nixfmt --check`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574829
base-commit: 1ff7e405d343dac875ad9f209895a7fe85a2a0af
