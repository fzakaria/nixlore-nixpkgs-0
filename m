From: "koppor" <koppor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] authpass: init at 1.9.12-unstable-2026-07-27
Date: Tue, 28 Jul 2026 13:19:23 +0000
Message-ID: <546687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546687
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KeePass-compatible password manager based on Flutter.

Fixes https://github.com/NixOS/nixpkgs/issues/208272

This was my password manager on Debian; and I wanted to run it on nixOS, too.

Assisted-by: Claude Code (Claude Fable 5, model claude-fable-5)

Because I am new to nixOS packaging and I trust Fable somehow...

Built from a main-branch snapshot: the latest tagged release v1.9.11 (2024-02) no longer builds with any Flutter version in Nixpkgs. Uses the F-Droid entrypoint since upstream's production entrypoint is GPG-encrypted; OAuth credentials for the proprietary cloud storage integrations can be supplied via override arguments (documented in the Nixpkgs manual).

---

Notes for reviewers:

 - Why a main-branch snapshot (1.9.12-unstable-2026-07-27): the latest tagged release v1.9.11 (2024-02) pins a lockfile no Flutter version remaining in Nixpkgs can build. Upstream main is active and pins Flutter 3.44.7, matching flutter344.
- Why the F-Droid entrypoint: upstream's production entrypoint is GPG-encrypted (contains their service credentials), so the F-Droid flavor is the supported third-party build. Analytics disabled; local files, WebDAV and AuthPass Cloud work out of the box.
- Proprietary cloud storage (Dropbox/Google Drive/OneDrive) needs OAuth app credentials upstream cannot redistribute. Following the chromium API-key precedent, they can be supplied via override arguments — documented in a new manual section (doc/packages/authpass.section.md), including the Dropbox permission-scope pitfall.
- License is GPL-3.0-only per upstream LICENSE/README ("version 3", no or-later grant); the issue's gpl2+ was incorrect.
- The desktop file is installed as authpass.desktop (not upstream's Flatpak-oriented app.authpass.AuthPass  name) so GNOME/KDE can match the window's WM_CLASS/app-id to the launcher.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546687
base-commit: 92b8c13952937d85ebdee218d2eefc1d5f7c548b
