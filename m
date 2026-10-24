From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gotenberg: 8.36.0 -> 8.40.0
Date: Sat, 24 Oct 2026 17:32:41 +0000
Message-ID: <578403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578403
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Gotenberg 8.37.0 pins unoconverter v0.5.0. That release already contains
  the change from `5.patch` (gotenberg/unoconverter#5) and also removes the
  `LooseVersion` call in `Listener.__init__` that the patch left in place, so
  `5.patch` goes away. The version check from #558211 is what has kept the
  automatic update from going through.
- 8.37.0 requires Go 1.27, hence `buildGo127Module`.
- 8.37.0 no longer exports telemetry to `localhost:4318` when no
  `OTEL_*_EXPORTER` is set
  ([gotenberg/gotenberg#1643](https://github.com/gotenberg/gotenberg/issues/1643)),
  so the module needs no OTEL defaults.
- 8.39.0 and 8.40.0 carry security fixes, among others for ExifTool metadata
  keys and for QPDF password arguments. 8.40.0 is the final release of
  Gotenberg 8; Gotenberg 9 changes routes and fields and is not part of this.
- Behaviour changes worth knowing:
  - `downloadFrom` now fetches at most 10 URLs concurrently per request
    (`--api-download-from-max-concurrency`), previously unbounded.
  - Every Chromium conversion gets its own browser context, so cookies and
    storage no longer carry over (`--chromium-shared-browser-context` restores
    this).
  - The Chromium URL routes reject schemes other than `http` and `https`.
  - The `*_DENY_PRIVATE_IPS` checks refuse more address ranges.
  - An invalid `--chromium-host-resolver-rules` stops Gotenberg at startup.
- `nixosTests.gotenberg` now also converts a document through LibreOffice
  with `updateIndexes=false`. It only checked `/health` before, which is how
  the plain unoconv regression fixed in #558211 went unnoticed. Against
  release-26.05 (still on plain unoconv) this test fails with
  `exit status 255`.

Changelogs:
[8.37.0](https://github.com/gotenberg/gotenberg/releases/tag/v8.37.0),
[8.38.0](https://github.com/gotenberg/gotenberg/releases/tag/v8.38.0),
[8.38.1](https://github.com/gotenberg/gotenberg/releases/tag/v8.38.1),
[8.39.0](https://github.com/gotenberg/gotenberg/releases/tag/v8.39.0),
[8.40.0](https://github.com/gotenberg/gotenberg/releases/tag/v8.40.0)

Tested on x86_64-linux with this commit on top of master (1824ad32):
`nixosTests.gotenberg` passes, including the LibreOffice conversion, and the VM
log shows no OTLP export errors.

Disclosure: I used Claude Code (Claude Opus 5.5) to draft this change and
description; I reviewed both and tested the result.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578403
base-commit: cd62f2a6822fcf5f8a6f31393fa29169bb360991
