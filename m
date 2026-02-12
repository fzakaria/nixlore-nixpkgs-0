From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] inetutils: fix darwin builds not working due to warning
Date: Thu, 12 Feb 2026 20:28:26 +0000
Message-ID: <489909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489909
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #488689. When building on MacOS/darwin, the build uses clang reports a format-security error that upstream has stated [they won't fix](https://lists.gnu.org/r/bug-gnulib/2025-06/msg00327.html). This disables format-security to avoid that error and also tweaks the existing libls test patch ignore an error on APFS caused by -c ("last changed for sorting or printing) and -u ("last access time") having the same result.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

EDIT:
Apologies for the messy PR. Working my way around understanding the repo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489909
base-commit: b51b9398ad4fe5c6082548a5f9f22b8dad158951
