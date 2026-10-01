From: "canta-9142" <canta-9142@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uboot: fix binman template compilation with dtc 1.8
Date: Thu, 01 Oct 2026 14:57:01 +0000
Message-ID: <569052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569052
X-GitHub-Login: canta-9142
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

U-Boot 2026.07 fails to build Rockchip images with dtc 1.8.1 because
binman template nodes such as `@atf-SEQ` trigger the
`node_name_not_empty` check.

Disable this check in the shared U-Boot build rules while preserving
the other DTC flags.

OpenAI Codex (GPT-6) assisted with debugging, build verification,
and drafting this description.

## Things done

- Built on platform:
  - [x] x86_64-linux (cross-compilation)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569052
base-commit: 3e391a60997d3fa88eccdc8c8cb29f598293ff5a
