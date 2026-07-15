From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jedi-language-server: 0.46.0 -> 0.47.0
Date: Wed, 15 Jul 2026 01:01:42 +0000
Message-ID: <542018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542018
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Bumps `jedi-language-server` 0.46.0 → 0.47.0.

0.47.0 switched its build backend from `poetry-core` to `hatchling`, so
`build-system` is updated to match. Upstream also relaxed its `jedi` bound to
`<0.21`; nixpkgs' `jedi` 0.20.0 and `pygls` 2.1.1 satisfy 0.47.0's
requirements, so no dependency changes are needed.

Changelog: https://github.com/pappasam/jedi-language-server/blob/v0.47.0/CHANGELOG.md

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Ran the package's own test suite in the sandbox (104 passed) via
  `nix-build -A python3Packages.jedi-language-server`
- [x] Tested compilation of all packages that depend on this change using
  `nixpkgs-review` — **5 packages built, 0 failed**:
  `python313Packages.jedi-language-server`, `python314Packages.jedi-language-server`,
  `ycmd`, `vimPlugins.YouCompleteMe`, `vscode-extensions.ms-python.python`
- [x] Tested basic functionality of the resulting binary:
  `result/bin/jedi-language-server --version` → `0.47.0`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542018
base-commit: 8ac9488fa5d221ac37ab7c7f437737b2ebb90838
