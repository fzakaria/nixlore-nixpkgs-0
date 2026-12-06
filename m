From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] t3code: 0.1.8 -> 0.1.14
Date: Sun, 06 Dec 2026 04:59:40 +0000
Message-ID: <598204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598204
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update t3code from 0.1.8 to 0.1.14.

Changelog: https://github.com/pingdotgg/t3code/releases/tag/v0.1.14

Supersedes #589125: carries over its changes after verifying each hunk against the v0.1.14 source (KDE/Hyprland capture helpers, T3CODE_DESKTOP_LAUNCHER_PATH wrappers, resource-monitor GNU date fix, autoPatchelf for node-pty/koffi/transcribe-cpp, speech install check, desktop entry fixes).

Dropped the vite.config.ts host substitution: upstream already defaults to 127.0.0.1 since v0.1.14, so --replace-fail would hard-error.

Also stacks: expose runtimePackages in passthru (#597431), use $HOME as the desktop backend working directory (#575673), and Linux headless-browser libraries with pty/web smoke tests (rebased #575675; web-smoke.py tolerates the server's transient boot-time 503 at v0.1.14). The downloaded browser still needs nix-ld or manual ELF patching for its interpreter (noted in the code comment). #582335 attempts a nixpkgs-Chromium approach instead; leaving that design decision to reviewers.

Second commit adds me (@DuskyElf) as maintainer.

Fixes #589114.
Fixes #582297.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`t3 --version` = 0.1.14 on x86_64-linux.)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (No PR ref at time of testing; local `nix build .#t3code .#t3code.tests.pty .#t3code.tests.web` all pass.)
  - [x] [Package tests] at `passthru.tests`. (`t3code.tests.pty` and `t3code.tests.web` build and pass.)
  - [ ] [NixOS tests] in [nixos/tests]. (N/A — no NixOS module touched.)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (N/A.)
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking. (Minor update, no breaking change.)
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module. (N/A.)
  - [ ] Module update: when the change is significant. (N/A.)

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598204
base-commit: cb0131dc64ec55c8aeb05a85e8d153c1cae41b49
