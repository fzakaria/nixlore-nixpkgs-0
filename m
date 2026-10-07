From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goimapnotify: set version at build time
Date: Wed, 07 Oct 2026 10:33:22 +0000
Message-ID: <571267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571267
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`goimapnotify -version` prints an empty line, and the startup log says `Running commit , tag , branch`, because upstream expects the version to be injected with `-X main.gittag=…` (see its `Makefile`) and the package never did.

This sets `main.gittag` through `ldflags` and adds `versionCheckHook` (with `-version`) so the build fails if it regresses.

Before: `-version` prints an empty line. After: `2.5.7`.

It touches different lines than the pending bump in #554135, so the two should not conflict.

I used Claude Code (claude-opus-5-5) to find the cause, write the change and this description; I reviewed the diff.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571267
base-commit: 2878f09f4e746af44c016c9a0b71f8cc5f9e2a43
