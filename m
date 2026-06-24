From: "solareslucas" <solareslucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinygo: build with go 1.26
Date: Wed, 24 Jun 2026 22:17:49 +0000
Message-ID: <535086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535086
X-GitHub-Login: solareslucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TinyGo 0.41 officially supports Go 1.26, but the package is still pinned to
`go_1_25` / `buildGo125Module`. As a result, TinyGo refuses to compile projects
when a Go 1.26 toolchain is present, failing with:

    cannot compile with Go toolchain version go1.26 (TinyGo was built using toolchain version go1.25.11)

This builds TinyGo with Go 1.26 instead, keeping the existing per-release
explicit version pins (`buildGo126Module` / `go_1_26`). LLVM stays at
`llvmPackages_20`.

Upstream Go 1.26 support: https://github.com/tinygo-org/tinygo/releases/tag/v0.41.0

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535086
base-commit: 798607c40ec96f858ec3c976f689b588c299f3ae
