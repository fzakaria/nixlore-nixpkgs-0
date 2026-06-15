From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] discord: fix Darwin wrapper bypass
Date: Mon, 15 Jun 2026 21:14:59 +0000
Message-ID: <532084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532084
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update all Discord variant sources using `update.py`. Additionally, three Darwin-specific fixes:

* Mirror the module symlink fix from #530640 for `darwin.nix`. The staging script now removes and recreates the modules directory on every launch so stale symlinks pointing at GC'd store paths are not reused.

* Wrap the binary in-place inside the `.app` bundle. The existing wrapper at `$out/bin` isn't invoked when launching via Spotlight/Dock/Finder (macOS runs `Contents/MacOS/<binary>` directly), so `disable-breaking-updates` and `stageModules` never ran. Moving the wrapper to the `CFBundleExecutable` path ensures they run regardless of how Discord is launched. stdout/stderr are redirected to `/dev/null` when no tty is attached to avoid `EIO`/`EPIPE` from `console.log` in the main process.

* Force the legacy updater and skip module updates on Darwin. The Rust updater (active since #515876) ignores `SKIP_HOST_UPDATE`, instead downloading the newer host and force-relaunching via ShipIt. This can't replace the immutable store bundle and causes an auth-prompt loop. Setting `USE_NEW_UPDATER=false` falls back to the legacy updater, which honors `SKIP_HOST_UPDATE` (matching Linux, where the Rust updater never initializes). Module updates are also skipped, since modules are read-only store symlinks the updater can't write to (EACCES).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532084
base-commit: f1e9650b64f293a7accfc69508c1e649b7e6a43a
