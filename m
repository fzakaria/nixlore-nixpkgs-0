From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtk: remove obsolete Rust 1.97 workaround
Date: Mon, 27 Jul 2026 18:32:16 +0000
Message-ID: <546378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546378
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The temporary `RUSTFLAGS = "--cap-lints warn"` workaround was added for rtk 0.43.0 to avoid Rust 1.97 dead-code errors during test builds.

rtk 0.44.0 includes the upstream fix, and its full test suite now succeeds without the lint override. Remove the obsolete flag and its associated comment.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits relevant nixpkgs contribution guidelines.
- [x] Follows the automation/AI policy.

Validation: `nix build .#rtk --no-link` passed on x86_64-linux, including 2,564 passing tests and the version install check.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546378
base-commit: a4cc6198f20b9dbbecb57c57ce7cc2a38d0a1f72
