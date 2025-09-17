From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] love2d: add Darwin platform support
Date: Wed, 17 Sep 2025 10:45:25 +0000
Message-ID: <443702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443702
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Adds macOS/Darwin support to the Love2D package, enabling Love2D game development on nix-darwin systems.

This is a clean resubmission of #442769 with pristine git history as requested by @7c6f434c.

## Changes
- Add conditional buildInputs for Linux vs Darwin platforms
- Use lua5_1 instead of luajit on Darwin per upstream recommendation
- Update platforms list to include Darwin
- Fix libtool bundle/dylib linking issues on Darwin
- Patch macOS function calls with stub implementations
- Add postFixup to correct dylib path references

Closes #369476
Supersedes #442769

## Testing
- [x] Built successfully on aarch64-darwin
- [x] Tested basic functionality (`love --version` works)
- [x] Verified Love2D can run simple games
- [x] Ran `nixpkgs-review wip` (no rebuilds triggered)
- [x] Tested basic functionality of binary in `./result/bin/`

## Platform Testing
Built on platform:
- [ ] x86_64-linux
- [ ] aarch64-linux
- [ ] x86_64-darwin
- [x] aarch64-darwin

Note: Only have access to aarch64-darwin for testing. Would appreciate cross-platform testing help from maintainers with other Darwin systems.

## Things done
- [x] Fits CONTRIBUTING.md and pkgs/README.md guidelines
- [x] Ran `nixpkgs-review wip` on this change
- [x] Tested basic functionality of all binary files in `./result/bin/`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/443702
base-commit: 532bf968dd494d2ce5a2a9d143ed3537baa4e96b
