From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] block-catch: init at 0.5.1
Date: Fri, 30 Oct 2026 10:25:13 +0000
Message-ID: <580909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580909
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `block-catch`, [Catch](https://github.com/block/catch): Block's macOS shortcut for finding and starting Goose agent sessions. It's built from source with nixpkgs' Swift and the macOS 26 SDK, which it requires. The attribute isn't `catch` because that name is still taken by the removal alias of the old C++ library.

Catch runs standalone, where it starts `goose serve` itself, or embedded in a host app. Berd embeds it for its global shortcut, and the next PR uses this package for Berd on macOS instead of the prebuilt binary upstream's script downloads. The package installs `Catch.app` with the Info.plist from upstream's release script, plus `bin/catch`, and points standalone Catch at nixpkgs' goose (`GOOSE_BINARY`), since it otherwise only looks in Homebrew's paths.

The check phase runs upstream's `swift test` (73 tests, none skipped). Three things make them pass in the sandbox: ICU data for URL parsing, the AppKit appearance bundle for the panel tests, and a home directory the build-script tests can compare. The Xcode-only `#Preview` block is turned into a plain function because the open-source toolchain has no preview macros.

On a macOS runner, standalone Catch starts `goose serve` from nixpkgs' goose-cli. Catch embedded in Berd isn't tested: it opens with the global shortcut, which I couldn't trigger there.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

*Prepared with Claude Code (claude-opus-5-5); the commit carries an `Assisted-by:` trailer.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580909
base-commit: 0f62e8a5633f22092ebcea5dd05b56ab5c39c14b
