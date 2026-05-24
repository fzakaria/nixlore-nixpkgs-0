From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/85] nodejs{22,24}: fix libuv kqueue assertion crash on Darwin
Date: Sun, 24 May 2026 16:40:19 +0000
Message-ID: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fixes a `SIGABRT` (`Abort trap: 6`) crash in Node.js on Darwin (macOS) caused by libuv's kqueue poller asserting `errno == EINTR` after `kevent()` fails.

`kevent()` can also return `EBADF` (closed fd still in changelist) or `ENOENT` (fd removed between changelist submit and kevent call). This triggers most reliably with Node.js 24.15.0+ running pnpm with large package sets (1400+ packages) inside the Nix build sandbox, due to changes in ArrayBuffer transfer semantics ([nodejs/node#61372](https://github.com/nodejs/node/pull/61372)) that alter file descriptor lifecycle timing.

The assertion (`deps/uv/src/unix/kqueue.c:294`) is present in all Node.js versions (22, 24, 26) since they all bundle libuv 1.51.0. The patch relaxes it to accept `EBADF` and `ENOENT` alongside `EINTR` — all transient conditions that the existing retry logic already handles correctly.

**Root cause chain:**
1. Node.js 24.15.0 changed ArrayBuffer transfer behavior
2. This alters how native addons (SQLite bindings in pnpm's store) manage memory/FD lifecycle
3. An FD gets closed while still registered in kqueue's changelist
4. `kevent()` returns `EBADF` instead of `EINTR`
5. libuv's strict `assert(errno == EINTR)` fires → SIGABRT

**Upstream references:**
- https://github.com/libuv/libuv/issues/976 (kevent abort under load)
- https://github.com/nodejs/node/issues/62991 (related crash on Windows in 24.15.0)
- Not yet fixed in libuv (1.52.1 latest)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/523674
base-commit: 554b454a251e5b822d0d75f651b0962802423749
