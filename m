From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opentelemetry-cpp: 1.29.0 -> 1.30.0
Date: Sat, 24 Oct 2026 20:19:21 +0000
Message-ID: <578486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578486
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [Release notes](https://github.com/open-telemetry/opentelemetry-cpp/releases/tag/v1.30.0)
* [Diff 1.29.0...1.30.0](https://github.com/open-telemetry/opentelemetry-cpp/compare/v1.29.0...v1.30.0)
* Drop patch for unit tests: it is not necessary anymore since we disabled parallel checking in #573511. The patch conflicts with 1.30.0 and we would have to re-based it; it is easier to drop it. #573523 will allow to re-enable parallel checking in a future release.

  Contains security fixes
* [SECURITY] Fix baggage metadata injection and reject unsafe curl headers
[GHSA-j5cq-83xw-rx48](https://github.com/open-telemetry/opentelemetry-cpp/security/advisories/GHSA-j5cq-83xw-rx48)
  * Reject invalid baggage metadata during extraction and injection.
  * After the existing trimming of leading and trailing whitespace, members
    containing raw control bytes other than permitted HTAB are dropped.
  * Members with empty metadata properties (;; or a trailing ;), non-token
    property keys, or non-ASCII metadata are also dropped.
  * Baggage::Set() rejects invalid metadata without replacing
    existing entries or adding new ones.
  * The curl client now fails the whole request for non-token header names or
    header values containing control bytes other than HTAB, or DEL.
  * This includes configured exporter headers.
  * Applications must recompile to receive the header-only baggage fix,
    using API headers from opentelemetry-cpp 1.30.0 (or later)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `578eab91111d261b72ffedef3fa66bbbe440b301`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- azure-sdk-for-cpp.core-tracing-opentelemetry
- nginxModules.otel
- opentelemetry-cpp
- python313Packages.pluto
- python313Packages.pytango
- python313Packages.quango
- python314Packages.pluto
- python314Packages.pytango
- python314Packages.quango
- tango-cpp
- tango-database

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578486
base-commit: 2a9edc5db4cc06c3b32cd72d50e8e46647f0df43
