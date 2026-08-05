From: "kreativmonkey" <kreativmonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] orca-ide: init at 1.4.173
Date: Wed, 05 Aug 2026 19:06:11 +0000
Message-ID: <549631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549631
X-GitHub-Login: kreativmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Orca IDE — Electron-based IDE for running multiple AI coding agents (Claude Code, Codex, etc.) in parallel, isolated git worktrees.

Homepage: https://onorca.dev/
Upstream: https://github.com/stablyai/orca (MIT)

Packaged as an `appimageTools.wrapType2` wrapper around the official Linux AppImage, for `x86_64-linux` and `aarch64-linux`.

Upstream releases very frequently (multiple times per day), so there is an `update.sh` that bumps the version and both per-architecture hashes. It reads the SHA-256 digests GitHub records for each release asset instead of downloading the AppImages, which avoids ~390 MiB of traffic per update run (same approach as `pkgs/by-name/ha/harmonoid/update.sh`).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (hash verified against the digest published by GitHub for the release asset; not built/run-tested myself, no aarch64 hardware available)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` (launched with a real GPU via nixGL; completed onboarding, confirmed via app-emitted UI event logs)
- [x] `update.sh` tested by reverting the package to the previous release and confirming it restores the correct version and both hashes
- [x] Ran `nixpkgs-review` on this PR — `1 package built: orca-ide`, no failures
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs
- [x] Follows the automation/AI policy

Assisted-by: Claude Code (claude-sonnet-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549631
base-commit: 4ad8ed98075474203ebc69788f6b229d9ca90aab
