From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] insomnia: 12.2.0 -> 13.0.0
Date: Tue, 16 Jun 2026 18:47:45 +0000
Message-ID: <532410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532410
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation

Version bump for Insomnia from 12.2.0 to 13.0.0.

This replaces #524112, an unfinished bump to 12.6.0. 12.6.0 introduced a Linux regression where the main-process logger crashes with `write EPIPE` on desktop-file launch (Kong/insomnia#9951), so that bump was never completed. Kong fixed the crash in the 13.0.0 beta line and the issue reporter confirmed it resolved, so this goes to 13.0.0 and skips 12.6.0.

##### Changelog

Release notes: https://github.com/Kong/insomnia/releases/tag/core@13.0.0

13.0.0 promotes the 13.0.0 beta line to stable. Changes since 12.2.0 include:

- Fix for the Linux `write EPIPE` main-process crash on desktop-file launch (Kong/insomnia#9951)
- Konnect sync integration behind a feature flag, with proxy URL/regex, expressions, and nunjucks template sanitization
- Git Sync: credential validation, auto-resolve of non-YAML conflicts to remote during merge, canonical repository output, and a downgrade to upgrade path
- Custom npm registry mirror setting for plugin installation (INS-1269)
- Default user-agent for cURL imports and a deep-link import login experience (INS-2416)
- Pin and unpin support for WebSocket and Socket.IO requests
- Reworked pre and post-request scripting sandbox

##### Checklist

- [x] Built on platform(s): x86_64-linux
- ~~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)~~ N/A (no tests exist for insomnia)
- [x] Tested basic functionality of the built binary (`./result/bin/insomnia` launches, reports version 13.0.0)
- [x] Built in the Nix sandbox
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

##### Notes

- Updated hashes for all three platforms: the x86_64-linux AppImage and the x86_64-darwin / aarch64-darwin DMG.
- Builds on x86_64-linux and the binary reports 13.0.0. Insomnia is a leaf package with no dependents, so there is nothing else to rebuild.
- Supersedes #524112.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532410
base-commit: 9534db27fcf3331d6106a5d120c3eae9d98a4fb8
