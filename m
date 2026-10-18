From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kbd: 2.9.0 -> 2.10.0
Date: Sun, 18 Oct 2026 08:26:37 +0000
Message-ID: <575528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575528
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update kbd from 2.9.0 to 2.10.0 (upstream tag v2.10.0, 2026-05-25). `search-paths.patch` still applies.

kbd is in the systemd closure, so this goes to staging.

## Tests (x86_64-linux, on master base)

- Built `kbd`, `kbdVlock` and `kbd.tests.cross` (aarch64 cross build).
- Same 33 programs as 2.9.0. New keymap: `i386/qwerty/mac-no.map`.
- `setfont -V`, `dumpkeys -l`, `loadkeys -b` and `loadkeys -m` on us, de and fr keymaps work.
- Behavior change from upstream, seen in `loadkeys -m`: Shift+Tab now sends `ESC [ Z` (backtab), and one shifted key action changed (`0xf809` -> `0xf1ff`).
- Not done: full nixpkgs-review (mass rebuild), NixOS tests `keymap`, `kbd-setfont-decompress`, `kbd-update-search-paths-patch` (no KVM), aarch64 native and darwin.

AI disclosure: this change and this description were prepared with Claude Code (Claude Opus 5.5). I reviewed the diff and the build results before I opened this PR.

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
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575528
base-commit: 4dbba7dcf81e3974a6a1ed427d89ca0a8f97bd07
