From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libddwaf: init at 2.0.1
Date: Wed, 23 Sep 2026 21:52:59 +0000
Message-ID: <566330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566330
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package [libddwaf 2.0.1](https://github.com/DataDog/libddwaf/releases/tag/2.0.1), Datadog's web application firewall library, as `pkgs.libddwaf`. This supplies a source-built dependency for a separate planned `phpExtensions.datadog_trace` update; this PR adds the library package and registers its maintainer, @jbiel.

Version 2.0.1 matches the Rust bindings vendored by dd-trace-php 1.25.1. Although libddwaf 2.1.0 is available, its large-container changes require compatible bindings; this package stays on 2.0.1 for the planned PHP update. See the [2.1 migration guide](https://github.com/DataDog/libddwaf/blob/2.1.0/docs/upgrading/UPGRADING-v2.1.md).

The build uses nixpkgs' RapidJSON instead of CMake downloads and produces a shared library linked to the packaged C++ runtime. Upstream's test suite is disabled because its CMake setup downloads additional test dependencies. A `passthru.tests.link` smoke test compiles a C consumer against the installed header and library, runs it, and checks `ddwaf_get_version()` returns `2.0.1`.

Maintained and reviewed by @jbiel. Other supported platforms have not been built locally.

Validation on x86_64-linux:

```console
nix-build -A libddwaf -A libddwaf.tests.link --no-out-link
# C smoke test: 2.0.1
nixfmt --check pkgs/by-name/li/libddwaf/package.nix
git diff --check
nix-build lib/tests/maintainers.nix --no-out-link
```

AI assistance: Codex (GPT-6) assisted with the package definition, smoke test, commit message, review, and this PR description. Verification used Nix builds, the included C link/load/version test, nixfmt, and git diff --check.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`. (Library only; C consumer tested above.)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. (Disclosed; human self-review completed by @jbiel.)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566330
base-commit: b410d718f9dc9d6260fa29421aec07c887908171
