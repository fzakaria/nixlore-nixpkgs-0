From: "mykiwi" <mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frankenphp: 1.13.2 -> 1.13.4
Date: Sun, 01 Nov 2026 16:03:55 +0000
Message-ID: <581816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581816
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/php/frankenphp/releases/tag/v1.13.3
https://github.com/php/frankenphp/releases/tag/v1.13.4

1.13.4 is a security release:

- Fixes GHSA-5f4m-ff4w-g458 (high, worker mode: a single unauthenticated request could crash the process; affects 1.13.2 and 1.13.3, so the version currently in nixpkgs)
- Fixes GHSA-rgpj-f2qx-xwhf
- Fixes GHSA-cm3q-jw2q-9rh5
- Fixes GHSA-8386-64gm-3m8q
- Fixes GHSA-pmvg-8483-mw84
- Fixes GHSA-h764-4wh7-m7j2
- Fixes GHSA-x6j6-qv7w-fq3c

`pkg-config` is moved out of the Darwin-only `nativeBuildInputs`. The `github.com/google/brotli/go/cbrotli` dependency was bumped from v1.1.0 to v1.2.1, which replaced `#cgo LDFLAGS: -lbrotlicommon -lbrotlidec -lbrotlienc` with `#cgo pkg-config: libbrotlicommon libbrotlidec libbrotlienc` ([cgo.go](https://github.com/google/brotli/blob/go/cbrotli/v1.2.1/go/cbrotli/cgo.go)). Without it, the build fails on Linux with `github.com/google/brotli/go/cbrotli: exec: "pkg-config": executable file not found in $PATH`.

Tested on x86_64-linux: `frankenphp version` reports `FrankenPHP 1.13.4 PHP 8.5.12 Caddy v2.11.7`, `frankenphp php-server` serves a PHP page, and `passthru.tests.phpinfo` builds.

This PR was prepared with Claude Code (Claude Opus 5.5), disclosed in the commit's `Assisted-by:` trailer, and reviewed by me.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581816
base-commit: dee789d9a3eaf30abcf2a59ee84c62dadba075b2
