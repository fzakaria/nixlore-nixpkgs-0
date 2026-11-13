From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Backport release-26.05] gotenberg: 8.34.0 -> 8.40.0
Date: Fri, 13 Nov 2026 17:16:18 +0000
Message-ID: <587767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587767
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of the gotenberg update series from master, as asked in #578404.
Supersedes #578404 and #578405.

Cherry-picked with `-x`, in order, without conflicts:
- 31a38a0796 gotenberg: 8.34.0 -> 8.35.0
- 4aae1f6334 gotenberg: 8.35.0 -> 8.36.0
- a996e5dd1d gotenberg: use upstreams forked unoconv
- cc0a23e456 gotenberg: 8.36.0 -> 8.40.0 (#578403)

After this, `pkgs/by-name/go/gotenberg` and `nixos/tests/gotenberg.nix` are
identical to master.

Why backport a version update to stable:
- 8.39.0 and 8.40.0 carry security fixes (ExifTool metadata keys, QPDF
  password arguments, private IP checks).
- 26.05 currently ships plain unoconv, which breaks LibreOffice conversions
  (the regression fixed on master in #558211).
- 8.37+ no longer exports telemetry to `localhost:4318` by default, so the
  module change in #578405 is not needed.

Behaviour changes on 26.05 users should know about:
- Since 8.35 the outbound HTTP client no longer honours `HTTP_PROXY`/
  `HTTPS_PROXY`; the new `--*-enable-environment-proxy` flags restore it.
- Since 8.38 every Chromium conversion gets its own browser context
  (`--chromium-shared-browser-context` restores the old behaviour).
- `downloadFrom` is limited to 10 concurrent URLs per request, Chromium URL
  routes reject non-http(s) schemes, `*_DENY_PRIVATE_IPS` refuses more
  ranges.
- Requires Go 1.27 (`buildGo127Module`), which is available on 26.05.

Tested on x86_64-linux on top of release-26.05 (a2deec7972):
`nixosTests.gotenberg` passes, including the LibreOffice conversion, and the
VM log shows no OTLP export errors.

Disclosure: I used Claude Code (Claude Opus 5.5) to prepare this backport and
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587767
base-commit: a2deec797260257d2ed4aa7ada708dc1b5c3a657
