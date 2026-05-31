From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] podman-desktop: patch for deadlock on darwin
Date: Sun, 31 May 2026 05:50:19 +0000
Message-ID: <526224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526224
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes the original single commit from [this PR](https://github.com/NixOS/nixpkgs/pull/508532), split into atomic commits per `CONTRIBUTING.md` and updated for `podman-desktop` `1.27.2` (the tree moved from `1.26.2` while the old PR was in draft).

Commits:

1. `podman-desktop: fix tray crashing on darwin` - On recent macOS the menu-bar status item deadlocks the Electron main thread against WindowServer (`NSSceneStatusItem _requestScene` -> `FBSScene activateWithCompletion:` -> `dispatch_async_and_wait`, parked in `kevent_id`), leaving the app unresponsive. Adds `disable-tray-darwin.patch`, applied only on Darwin, skipping tray creation on macOS.
2. `podman-desktop: disable pnpm auto-bump in update script` - `pnpm` is pinned to a minor (`pnpm_10_29_2`). The updater extracted only the major version and rewrote it to `pnpm_10`, which does not exist in nixpkgs and breaks the build. Removes the `pnpm` rewrite from the updater.
3. `podman-desktop: derive .desktop entry from upstream .flatpak.desktop` - Generates the entry from upstream's `.flatpak.desktop` at install time, rewriting only the launcher command and icon name and dropping `X-Flatpak`. Keeps `Categories` and `Keywords` aligned with upstream; the `--replace-fail` patterns fail the build if upstream renames those lines.

## Deviations from the original PR

- Dropped the `installPhase` concatenation to `lib.optionalString` change. It was stylistic and equivalent, per @booxter's review.
- Dropped the version check. @booxter suggested `versionCheckHook` plus `writableTmpDirAsHomeHook` to run the check at build time. I implemented that, but it cannot pass for this package: `podman-desktop` is a GUI Electron app with no `--version` or `--help` flag that prints a version and exits. Every invocation boots the app and acquires the single-instance lock, so the check only produced `An instance of Podman Desktop is already running` and failed the build on Darwin. The main process has no headless version path, so the check was removed rather than forced.
- `.desktop` keywords and categories are now parsed from upstream's `.flatpak.desktop` instead of a hardcoded subset, which is @booxter's suggested approach to stay aligned and avoid regressions. This drops the previously hand-set `GenericName` and `Comment`, since upstream's file does not define them.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526224
base-commit: 5a9b364c4497a3debd88664323219ef1e2a5e2a6
