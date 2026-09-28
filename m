From: "MeiNic" <MeiNic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] signal-desktop: fix taskbar/launcher badge count on Linux
Date: Mon, 28 Sep 2026 13:56:55 +0000
Message-ID: <567882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567882
X-GitHub-Login: MeiNic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signal's unread-message badge doesn't show up on the taskbar/launcher icon on Linux. Electron implements this via a runtime dlopen() of libunity to emit the com.canonical.Unity.LauncherEntry D-Bus signal that shells like KDE Plasma and GNOME listen for, but signal-desktop doesn't provide libunity on LD_LIBRARY_PATH, so the dlopen silently fails and nothing is ever emitted.

Tested on KDE Plasma 6 with `dbus-monitor --session "interface='com.canonical.Unity.LauncherEntry'"`: no signal at all before this change, an Update signal with count/count-visible set (and the badge rendering) after.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## AI disclosure
I used Claude (Anthropic, Sonnet 5, via Claude Code) to help root-cause this (tracing the D-Bus signal, comparing ldd vs strings/dlopen behavior) and to draft this patch. I reviewed the diff, understand why it works, and verified the fix myself end-to-end on my own machine before opening this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567882
base-commit: 7fd6b3400f82e746525e9bbb81aab4706885fda8
