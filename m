From: "eero-lehtinen" <eero-lehtinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oklch-color-picker: add X11 runtime dependencies
Date: Sat, 05 Sep 2026 22:22:39 +0000
Message-ID: <560343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560343
X-GitHub-Login: eero-lehtinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The picker links X11 libraries dynamically and panics on startup in an X11 session because only the Wayland runtime libraries were declared. Adds libx11, libxcursor, libxi, libxrandr and libxcb to `runtimeDependencies` on Linux.

Context: I'm the upstream author and I'm working on making `vimPlugins.oklch-color-picker-nvim` work on NixOS by having it use this package instead of downloading binaries at runtime. That override will be a separate PR. Testing it is what surfaced this missing dependency.

Verified with a NixOS VM test on X11 and Wayland, run from the plugin repository. The tested Nixpkgs branch contains this change plus the upcoming plugin override:
- Nixpkgs branch: https://github.com/eero-lehtinen/nixpkgs/tree/oklch-color-picker-nvim-test
- Test: https://github.com/eero-lehtinen/oklch-color-picker.nvim/tree/nixos-test-fork/tests/nixos
- Run: https://github.com/eero-lehtinen/oklch-color-picker.nvim/actions/runs/33994704591

This PR was written with Claude Code (Claude Fable 5.1); I reviewed the change and the test results.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560343
base-commit: b4ee6e7b564690625647812566cf965391094b54
