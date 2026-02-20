From: "adamcolwell" <adamcolwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] larksuite: init at 7.59.12
Date: Fri, 20 Feb 2026 06:28:37 +0000
Message-ID: <492376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376
X-GitHub-Login: adamcolwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# larksuite: init at 7.59.12

## Description

This PR adds Larksuite (Lark), a next-generation office suite by ByteDance, to nixpkgs.

Larksuite integrates messaging, schedule management, collaborative documents, video meetings, and various apps in one platform. It is the international version of Feishu (飞书), which is already packaged in nixpkgs.

### Key Features
- Messaging and collaboration
- Video conferencing with screen sharing
- Document editing and collaboration
- Calendar and scheduling
- Cross-platform sync

## Packaging Notes

### Wrapped Binaries
The package wraps three binaries with `wrapProgram`:
1. **lark** - Main executable
2. **vulcan/vulcan** - Electron browser used for rendering
3. **video_conference_sdk** - Video meeting child process

All three need `ELECTRON_DISABLE_SANDBOX=1` to work properly on NixOS due to the setuid sandbox binary not functioning in the Nix store.

### Similar Packages
- This package is based on the existing `feishu` package structure
- Feishu is the Chinese version of Larksuite with the same Electron architecture

## Checklist

- [x] Tested locally with `nix-build` (nixos x64)
- [x] Tested video meeting functionality
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) guidelines
- [x] Meta information matches the package

## Testing
```bash
nix-build -E 'with import <nixpkgs> { config.allowUnfree = true; }; callPackage ./pkgs/by-name/la/larksuite/package.nix {}'
./result/bin/lark
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492376
base-commit: cfcca11389b00c161e78b87d867955defe076966
