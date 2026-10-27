From: "kushvinth" <kushvinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] crowbar-cli: init at 0.1.5
Date: Tue, 27 Oct 2026 16:25:42 +0000
Message-ID: <579696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579696
X-GitHub-Login: kushvinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [crowbar](https://github.com/kushvinth/crowbar) as `crowbar-cli`: an offline vulnerability-intelligence index (NVD CVEs with CPE ranges, CISA KEV, EPSS, SSVC, Exploit-DB, Nuclei, Metasploit, OSV, Debian, MSRC, Apple) in one SQLite + FTS5 database, queried through a CLI (`crowbar`) and an MCP server (`crowbar-mcp`). Pure Python, standard library only, MIT.

The attribute is `crowbar-cli` (the upstream project name) because `crowbar` is already taken by galkan's brute-force tool. Both install a `crowbar` binary, so they can't share a profile.

Also adds myself to the maintainer list.

The upstream test suite runs through `unittestCheckHook` (tests that need the downloaded corpus skip themselves); `versionCheckHook` checks `crowbar --version`.

AI disclosure: the package expression, maintainer entry and this description were drafted with Claude Code (Claude Opus 5.5). I reviewed them, built the package and tested the binaries myself. Both commits carry an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579696
base-commit: 5f9880cb30e73e4f8090e9e69acba3b14c0bd5bd
