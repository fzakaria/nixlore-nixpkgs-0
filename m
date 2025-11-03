From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 11:59:47 +0000
Message-ID: <458084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes static build of the library, which broke with the move to pkgs/by-name in #446190 (98a16089ef58d31311fdc177fdf07189658b3fb8).
Also fixes the static cli build using the same workaround for the gcc_eh linking issue as in #391424, which did not produce a statically linked binary even before the move to pkgs/by-name.

(Note that both builds previously ran through without errors, but neither was usable as intended, the library archive wasn't usable for static linking and the cli was dynamically linked)

Also see commit messages.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458084
base-commit: 2e98a05fca3d263d327789c623d6b7b86725eb60
