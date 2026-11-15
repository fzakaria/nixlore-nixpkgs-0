From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buzz-cli: 0.5.28 -> 0.5.30
Date: Sun, 15 Nov 2026 04:48:37 +0000
Message-ID: <588470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588470
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/block/buzz/blob/desktop-v0.5.30/CHANGELOG.md

CLI-side changes since 0.5.28: `buzz users set-status --expires` and `buzz users status`, `buzz messages report`, attachments kept across edits, and the hickory-proto bump for RUSTSEC-2026-0487..0491. `ring` and `aws-lc-sys` pins are unchanged, so the darwin `ring` patch and the system aws-lc setup still apply.

0.5.29 added `proof_timeout_and_cancellation_close_the_socket_and_kill_lsof`, which polls its child with `/bin/kill -0`; the sandbox has no `/bin/kill` and the test panics with ENOENT, so it's skipped until block/buzz#9530 (runs `kill` from `PATH`) is in a release.

0.5.29 also added a socket ownership check that runs `/usr/sbin/lsof` on macOS; the darwin sandbox denies executing it (`deny process-exec* /usr/sbin/lsof`), which failed 14 `desktop_provider` tests. The package now points it at nixpkgs' `lsof`, so those tests run on darwin too.

The check phase now also runs the tests of the other workspace crates linked into `buzz` (buzz-core, buzz-persona, buzz-sdk, buzz-ws-client), not only buzz-cli's: 1481 tests pass in the sandbox on x86_64-linux, aarch64-linux and aarch64-darwin; the `/bin/kill` one is the only skip.

Assisted by Claude Code (claude-opus-5-5); I review the change and this text before marking it ready.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588470
base-commit: 1a08097fc1ed85575db39763b2c4a5d8970a37ba
