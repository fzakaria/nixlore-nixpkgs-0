From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] microscheme: 0.9.3 -> 0.9.4
Date: Sat, 01 Aug 2026 13:17:22 +0000
Message-ID: <548087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548087
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bumps microscheme 0.9.3 -> 0.9.4.

also tidied the derivation while bumping:
- `tag` + `hash` instead of the deprecated `rev` + `sha256`
- `--replace-fail` instead of the deprecated `--replace`
- the 0.9.4 makefile has the default `all` target run cppcheck and clang-format (upstream dev lint) and compiles with `-Werror`. `-Werror` breaks on current gcc (maybe-uninitialized in scoper.c) and cppcheck isnt something that should gate the build, so i drop `-Werror` and build only the `build` target, which skips the lint. binary builds fine and reports 0.9.4.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests]
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test].
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548087
base-commit: df2e2d59f7361fb29168b90177a0396cad6c8413
