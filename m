From: "zhjie" <zhjie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sat, 20 Jun 2026 15:40:01 +0000
Message-ID: <533639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533639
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

### AI Disclosure
- The core fixes and patching logic in this PR were developed, and verified on macOS and Linux by the human contributor.
- An AI assistant (Gemini 3.5 Flash via Antigravity) was used for research and code review, Git/GitHub CLI operations, code formatting, and drafting PR documentation.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of the built Emacs module.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533639
base-commit: 72349305fb839e27697873de7a4ce3a98c378f48
