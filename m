From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mise: 2026.6.5 -> 2026.6.11
Date: Fri, 19 Jun 2026 13:56:12 +0000
Message-ID: <533304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533304
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates mise from 2026.6.5 to 2026.6.11.

This also skips `oci::layer::tests::preserve_metadata_dir_layer_keeps_special_permission_bits` only on Linux. The upstream test sets setuid bits while checking OCI layer metadata preservation. nixpkgs-update hit `Operation not permitted` for that chmod under the Linux Nix build environment as seen in https://nixpkgs-update-logs.nix-community.org/mise/2026-06-15.log. The same test passed on Darwin so the skip is Linux-scoped instead of unconditional.

Changelog/release notes:
- https://github.com/jdx/mise/releases/tag/v2026.6.11
- https://github.com/jdx/mise/releases/tag/v2026.6.10

Automation disclosure: commit and PR were prepared with help from codex but reviewed and edited by me. The diff and verification output were reviewed in this session before submission.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [x] Follows the [automation/AI policy].

@konradmalik

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533304
base-commit: b75227dfa10fe49fd0cae2f5ef82e97babd16c44
