From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] silverbullet-cli: init at 2.6.1
Date: Fri, 17 Apr 2026 08:55:15 +0000
Message-ID: <510825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510825
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `silverbullet-cli` package, built from source using `buildGoModule`.

Per @aorith's suggestion: the CLI is Go-based and can be built from the silverbullet monorepo (`cmd/cli` subpackage). Version injected via ldflags.

> **Note:** `aorith` maintains the main `silverbullet` package. This `silverbullet-cli` is a companion CLI tool; both are co-maintained here.

## Things done

- Built on platform:
  - [x] x86_64-linux *(native build + binary tested: `silverbullet-cli version` → `2.6.1`)*
  - [x] aarch64-linux *(cross-compiled via `pkgsCross.aarch64-multiplatform`)*
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. *(not applicable)*
  - [x] [Package tests] at `passthru.tests`. *(`testers.testVersion` with `silverbullet-cli version` — passes)*
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510825
base-commit: 672abebc3bec4a1cccdeb9fdeb739bbe4e4783dd
