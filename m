From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go-migrate: fix startup panic, set version
Date: Sat, 07 Nov 2026 19:43:57 +0000
Message-ID: <584660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584660
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`migrate` panics on every invocation, even `--help`, since 4.18.3 (#412215). `gosnowflake` 1.6.19 (added to `tags` in #300523) parses bundled CA certificates in `init()`, and since Go 1.23 one of them is rejected for its negative serial (snowflakedb/gosnowflake#1321). Upstream's release `Makefile` excludes `snowflake` from its default build.

Instead of carrying a `godebug` workaround, this drops the `snowflake` tag to match upstream's release build and resolve the panic cleanly without patches. While at it, `main.Version` is now stamped like upstream's Makefile does (without it, `-version` would print `dev`), with `versionCheckHook` on top.

Resolves #412215

The stable branches have the same panic (release-26.05 ships 4.19.1, release-25.11 4.19.0, both with the `snowflake` tag), so this should be backported to 26.05; I'll open the cherry-pick once it merges.

Tested on x86_64-linux:
- `migrate -version` prints `4.20.1` and `migrate -help` displays available drivers without panicking
- `migrate -path … -database postgres://… up`, `version` and `down -all` against PostgreSQL work as expected
- `versionCheckHook` passes cleanly
- builds on x86_64-linux, aarch64-linux and aarch64-darwin

No other package depends on go-migrate and there's no NixOS test for it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Assisted by Antigravity (gemini-3.8-flash).

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584660
base-commit: dfabf63ef43f128484384302dba6fa05a52d2bac
