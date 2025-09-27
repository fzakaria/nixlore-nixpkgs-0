From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exploitdb: fix nix/store path warning
Date: Sat, 27 Sep 2025 03:30:03 +0000
Message-ID: <446526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446526
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request aims to fix a warning that appears when using the program. As shown in the screenshot, the warning appears constantly, which can be annoying when using it frequently for pen testing.

|  exploitdb without the change  |  exploitdb with the change   |
|-----|----|
| https://github.com/user-attachments/assets/002503ee-d274-46f0-96d5-6c48d7113aaa |https://github.com/user-attachments/assets/789dec32-1bf4-41a2-ba65-b707f3eb33de |

Packaging improvements:

* Updated the `substituteInPlace` command in the install phase to replace hardcoded `/opt/exploitdb` and `/opt/exploitdb-papers` paths in `.searchsploit_rc` with the correct Nix store path, ensuring `searchsploit` works out of the box.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446526
base-commit: 9eb103501fe7eb6ad521129e54e7b988517efc04
