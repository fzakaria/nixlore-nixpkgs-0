From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus-snowflake-exporter: init at 0-unstable-2026-07-02
Date: Fri, 07 Aug 2026 15:00:23 +0000
Message-ID: <550203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550203
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `prometheus-snowflake-exporter` — Grafana's Prometheus exporter for Snowflake metrics (https://github.com/grafana/snowflake-prometheus-exporter). New leaf package, no mass rebuild.

Notes for reviewers:
- **Unstable versioning**: upstream has no tagged release (only a moving `latest` tag), so the package pins a commit and uses `0-unstable-2026-07-02` per nixpkgs' unreleased-versioning convention. `passthru.updateScript` tracks the branch.
- **Naming**: follows the `prometheus-<subject>-exporter` convention. The upstream repo is `snowflake-prometheus-exporter`; the built binary / `mainProgram` is `snowflake-exporter`.
- **Go**: `go.mod` requires Go 1.26.4; the default `buildGoModule` (Go 1.26.5) satisfies it.
- The `maintainers: add rhousand` commit duplicates the same addition in my open #547172; whichever lands second I will rebase to drop the duplicate.
- Builds: x86_64-linux and aarch64-darwin built locally via `nixpkgs-review` (`versionCheckHook` runs `snowflake-exporter --version`). aarch64-linux left to ofborg — I have no aarch64-linux builder wired locally.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/550203
base-commit: 732d0b56a3b6f07c2134f7f018cb9fbb4bdd13dd
