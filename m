From: "zhjie" <zhjie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sun, 21 Jun 2026 05:03:00 +0000
Message-ID: <533825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533825
X-GitHub-Login: zhjie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes the build failure of `emacsPackages.ghostel` on macOS/nix-darwin in the Nix sandbox.

Fixes #515993

### Causes of Failure
1. **Sandbox escape in `build.zig`**: Upstream's `build.zig` attempts to install the macOS module `ghostel-module.dylib` to `../ghostel-module.dylib` (relative to the prefix `$out`). This escapes the Nix sandbox directory and triggers a write permission error.
2. **Darwin SDK probing in Ghostty bench tools**: Ghostty's build script eagerly initializes benchmark tools even when not built, which probes the native Darwin SDK and fails with `DarwinSdkNotFound` inside the Nix sandbox.

### Solution
1. In `postConfigure` for macOS (`stdenv.hostPlatform.isDarwin`), use `substituteInPlace` to rewrite `../ghostel-module.dylib` to `lib/ghostel-module.dylib` in `build.zig` to avoid sandbox violation.
2. Retain the existing `substituteInPlace` logic that patches Ghostty's `build.zig` to only initialize benchmark tools when `config.emit_bench` is enabled.

### Indentation Note
This package has been formatted using the official `nixfmt-rfc-style` tool:
- The `postConfigure = ''` body is aligned to 8 spaces (4 spaces offset) per the official formatter's rules.
- The `+ lib.optionalString ...` block's body is aligned to 6 spaces per the operator formatting rules.
The package fully passes `nixfmt-rfc-style --check` locally.

### AI Disclosure
- The core fixes and patching logic in this PR were developed, and verified on macOS and Linux by the human contributor.
- An AI assistant (Gemini 3.5 Flash via Antigravity) was used for research and code review, Git/GitHub CLI operations, code formatting, and drafting PR documentation.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533825
base-commit: 8fc0932aaa52701d7a2c16df9e3e21ada6d28385
