From: "decipheredsystems" <decipheredsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ms-vscode.cpptools: fix dependencies for version 1.33.8+
Date: Thu, 26 Nov 2026 19:08:27 +0000
Message-ID: <593771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593771
X-GitHub-Login: decipheredsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In ms-vscode.cpptools v1.33.8 on August 17th, 2026, Microsoft included a new binary called cpptools-srv2 (PR: https://github.com/microsoft/vscode-cpptools/pull/14426). This is a breaking change because the binary is read-only by default must be executed. It cannot be modified after installation due to the read-only filesystem.

This issue has been raised and solved previously (https://github.com/NixOS/nixpkgs/issues/311425), but a new update added an additional binary which breaks the extension on NixOS. Modified the postPatch and postFixup in the default.nix to include the new binary.

For more details, issue previously reported: https://github.com/NixOS/nixpkgs/issues/593691

Closes #593691 

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593771
base-commit: 06096d222b1f5a522c98f6d2ab258a88dc1035c5
