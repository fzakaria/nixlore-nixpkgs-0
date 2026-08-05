From: "davidlghellin" <davidlghellin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.langchain-sail: init at 0.2.1
Date: Wed, 05 Aug 2026 15:05:25 +0000
Message-ID: <549560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549560
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lakehq/langchain-sail/releases/tag/v0.2.1

Adds `python3Packages.langchain-sail` 0.2.1 — the LangChain integration for [Sail](https://github.com/lakehq/sail), a Rust-based Spark-compatible compute engine built on Apache Arrow and DataFusion. It provides a `SailSQL` utility (a `SparkSQL` subclass that connects over Spark Connect), a toolkit, and a SQL agent constructor.

Homepage: https://github.com/lakehq/langchain-sail

This complements `python3Packages.pysail`, already in Nixpkgs.

Note on tests: the upstream test suite is split into `tests/unit_tests` and `tests/integration_tests`. Only the unit tests are enabled — the integration tests require `pyspark-client` (not packaged) and a running Sail server, so they cannot work in the sandbox. The three unit tests pass at build time.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`. (N/A — library, no executables; `pythonImportsCheck` covers the import)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549560
base-commit: 9cf03030254a1cc8207e87b01905124ed6431901
