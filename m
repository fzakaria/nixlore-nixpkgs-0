From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] herdr-core: 0.1.18 -> 0.1.20, herdr-desktop: 0.1.13 -> 0.1.15
Date: Wed, 11 Nov 2026 08:07:45 +0000
Message-ID: <586601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586601
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/herdrdev/herdr-core/blob/v0.1.20/CHANGELOG.md
- https://github.com/herdrdev/herdr-app/blob/v0.1.15/CHANGELOG.md

herdr-desktop now runs its tests as a debug build, as upstream CI does. With it, four tests run that the package skipped before: they read element bounds, which GPUI records only in debug builds. herdr-desktop 0.1.15 now checks whether a directory is writable through `/bin/sh` (herdrdev/herdr-app#696), so postPatch no longer replaces its `/bin/test` call.

herdr-core 0.1.20 brings two new tests that fail in the Nix build sandbox. A foreground test starts a `#!/bin/bash` script directly; postPatch has it start the script through bash, as herdrdev/herdr-core#229 does. A machines test expects `hc machine add --install` to copy hc to the remote machine. The package's existing `machines.rs` patch turns that copy off, so the test joins the two tests already skipped for that patch. The three skips can go once herdrdev/herdr-core#160 is in a release.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Written with Claude Code (claude-opus-5-5); I reviewed the changes and the text.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586601
base-commit: 9450fa81f217b64c3eb7e65c013f56fad53c576c
