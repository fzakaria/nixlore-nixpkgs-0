From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Tue, 11 Aug 2026 11:40:42 +0000
Message-ID: <551448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Flame](https://github.com/pawelmalak/flame), a self-hosted
startpage/dashboard for organizing apps and bookmarks, packaged from the
v2.4.0 release tag.

Also adds a NixOS service module (`services.flame`) with typed options for
the full `config.json` settings surface, declarative `apps`/`categories`/
`bookmarks` seeding, and declarative `customCSS`. Secrets are handled via
`passwordFile` and `settings.weatherApiKeyFile` options only, compatible
with sops-nix and agenix; no plaintext secrets are stored in the Nix store.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (cross-compiled from x86_64-linux via `pkgsCross.aarch64-multiplatform`, not natively tested)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (`nixosTests.flame`)
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://nixos.org/manual/nixpkgs/unstable/#var-passthru-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automation-and-artificial-intelligence

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551448
base-commit: 6063fd7f61eda7e091e6d963e2be18b5ebb83ca2
