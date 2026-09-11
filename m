From: "alpblkba" <alpblkba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wl-clipboard: mark Darwin unsupported
Date: Fri, 11 Sep 2026 21:54:13 +0000
Message-ID: <562403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562403
X-GitHub-Login: alpblkba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wl-clipboard depends on Wayland, which is currently marked unsupported on Darwin.

Without this metadata, wl-clipboard is considered supported on Darwin and evaluation only fails later when evaluating its Wayland dependency. Mark Darwin unsupported directly on wl-clipboard as well.

Resolves #536453

Tested:
- aarch64-darwin: wl-clipboard is rejected directly as unsupported
- aarch64-linux: package builds successfully
- aarch64-linux: `wl-copy --version` and `wl-paste --version` both run successfully

AI assistance: ChatGPT (GPT-5.6 Sol) was used during debugging and validation of the platform metadata fix. I reviewed and tested the final change.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in `nixos/tests`.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562403
base-commit: 8e9dea3096272121542acd1c4457779a45d14919
