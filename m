From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chhoto-url: 7.5.5 -> 7.11.7
Date: Sun, 22 Nov 2026 11:49:13 +0000
Message-ID: <591716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591716
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `chhoto-url` from 7.5.5 to 7.11.7.

Changelog: https://github.com/SinTan1729/chhoto-url/releases (versions 7.6 to 7.11.7)

Package:

- Updates version and hashes.
- Drops the `rust-version` substitution, since nixpkgs now provides a new enough rustc.
- Updates the frontend path in `postPatch`, which moved to `src/utils.rs` in 7.11.

NixOS module:

Since 7.10, chhoto-url starts a health check server for `/healthz` on `127.0.0.1:1729`, configurable via `CHHOTO_HEALTH_PORT` (`0` disables it). The module's `SocketBindDeny = any` blocks that port, and the service then hangs without opening its main port (`Health handler failed to bind to 127.0.0.1:1729`).

- Adds `settings.CHHOTO_HEALTH_PORT` with the default `0` (disabled), since the endpoint is mainly meant for container health checks. The option keeps the upper-case name because chhoto-url only reads the variable under exactly this name.
- Allows binding the health check port via `SocketBindAllow` when it is enabled.
- The NixOS test now uses two nodes: one with the default (health endpoint off) and one with the health endpoint enabled on port 1729.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nixosTests.chhoto-url` passes on `x86_64-linux` against `59645adc` (282 s, both nodes).

AI assistance: This change was made with the assistance of Claude Code (Claude Opus 5.5); the commit carries the corresponding `Assisted-by` trailer. This description was written by me in German and machine-translated into English with Claude Code.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591716
base-commit: 76f66a75c27e2db836e7d20d245c680e0293f2b1
