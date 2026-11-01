From: "gurkulsahoo08" <gurkulsahoo08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpaste: 45.5 -> 50.11
Date: Sun, 01 Nov 2026 04:24:05 +0000
Message-ID: <581644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581644
X-GitHub-Login: gurkulsahoo08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates gpaste from 45.5 to 50.11, the current release series for GNOME 50 (nixpkgs has gnome-shell 50.5).

Changelog: https://github.com/Keruspe/GPaste/blob/v50.11/NEWS

## Changes

- Bump version to 50.11 and update the source hash.
- Rebase `fix-paths.patch`: in `create_g_settings` the `else` branch lost its braces upstream, so the old hunk no longer applied.
- Add `fix-test-autoptr.patch`: `tests/clipboard/test-clipboard.c` used `g_autoptr (GdkContentFormatsBuilder)`, which gtk4 4.22 does not provide, so the build failed. It now uses a plain pointer, matching the daemon code.
- Drop `gjs` and `gtk3` from `buildInputs`: meson's configure output for 50.11 no longer looks for them, and the NEWS says the build-time gjs dependency was removed.

## Testing

- Built on x86_64-linux with sandboxing.
- Ran on NixOS with GNOME on real hardware: the daemon, `gpaste-client`, the UI and the shell extension all work, and copied text shows up in the history.

## AI disclosure

Assisted by Claude (Claude Sonnet 5.5) for diagnosing build failures and drafting the patches. I reviewed and tested all changes.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581644
base-commit: 0134fe0dcb73c4dd7192d157313c8416b0960412
