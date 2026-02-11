From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ollama: fix sandboxed build on darwin
Date: Wed, 11 Feb 2026 14:37:59 +0000
Message-ID: <489430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489430
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ollama fails to build on Darwin, because a test added in version 0.15.5 of Ollama fails to run.

The test failure is caused by the build sandbox preventing access to the Metal compiler service (`MTLCompilerService`). A similar issue was solved [here](https://github.com/NixOS/nixpkgs/commit/275411d99d123478fad2c77b916cf7c886f41d38), also by removing the test. I believe this is the correct cause of action, as the build sandbox should prevent such service access, so the test itself cannot be salvaged.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489430
base-commit: defcbaa76c3a6ab6af9012b390a80dbcf35a4c23
