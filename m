From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg-server: 21.1.24 -> 21.1.25
Date: Sun, 18 Oct 2026 08:25:56 +0000
Message-ID: <575526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575526
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security update. xorg-server 21.1.25 fixes 11 CVEs: CVE-2026-88812, CVE-2026-93515 to CVE-2026-93524.

Announcement: https://lists.x.org/archives/xorg-announce/2026-October/003748.html

`xvfb` inherits `version` and `src`, so this is 12933 rebuilds on x86_64-linux (nixpkgs-review count). Target: staging.

## Tests (x86_64-linux, on master base)

- Built `xorg-server`, `xorg-server.dev`, `xvfb`, `xorg-server.tests` (pkg-config check), `xvfb-run`, `xf86-input-libinput`, `xf86-input-evdev`.
- `Xorg -version` prints 1.21.1.25.
- Started the new `Xvfb` and ran `xdpyinfo` (vendor release 12101025), `xrandr`, `xinput list`, `setxkbmap us` + `-query`, `xprop -root`, `xterm`, `xdotool search`: all OK.
- Not done: full nixpkgs-review (too many rebuilds for my machine), NixOS VM tests (no KVM), aarch64 and darwin.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575526
base-commit: 4dbba7dcf81e3974a6a1ed427d89ca0a8f97bd07
