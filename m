From: "pipegalera" <pipegalera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github-desktop: fix OAuth sign-in on Linux
Date: Sun, 18 Oct 2026 14:21:37 +0000
Message-ID: <575624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575624
X-GitHub-Login: pipegalera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signing in to GitHub Desktop hangs on Linux after authorizing in the browser.

After authorizing in the browser, GitHub redirects to `x-github-desktop-dev-auth://oauth?code=...`. On Linux:

1. xdg-open runs `github-desktop x-github-desktop-dev-auth://oauth?...`.
2. That new process sees GitHub Desktop is already running, so it passes its arguments to the existing instance (Electron's `second-instance` event) and exits.
3. The existing instance only checks those arguments for a protocol URL on Windows, where the app registers itself as `--protocol-launcher "%1"`. On macOS the URL arrives via the `open-url` event instead, which Electron never fires on Linux.

This adds a `postPatch` that takes the same argv-scanning path on Linux when an argument starts with one of the registered protocols. Windows and macOS behaviour is unchanged.

Tested on x86_64-linux: sign-in now completes. The app log shows `Processing protocol url` > `account resolved` after the browser step; previously it stopped at `opening in browser: ...`.

Fixes #344911

AI disclosure: the root-cause investigation and the patch were produced with Claude Code (Claude Opus 5.5). I reviewed, built and tested the change myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575624
base-commit: 62aebf14def9863cb4dcaba75b730c9ceb245720
