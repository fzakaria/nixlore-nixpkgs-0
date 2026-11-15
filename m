From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pkgtop, psitop: restrict platforms to linux
Date: Sun, 15 Nov 2026 11:54:44 +0000
Message-ID: <588565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588565
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Both `pkgtop` and `psitop` are Linux-only tools (maintained by `ravi-arnan`):
- `pkgtop` inspects `/etc/*-release` and wraps Linux package managers.
- `psitop` reads Linux PSI metrics from `/proc/pressure/*`.

This PR:
- Sets `meta.platforms = lib.platforms.linux;` on both `pkgtop` and `psitop` (previously inherited `go.meta.platforms`, including Darwin/FreeBSD/WASI).
- Enables `versionCheckHook` (`versionCheckProgramArg = "-v"`) on `pkgtop`.

## Things done

Built on platform(s)
- [x] x86_64-linux
- [ ] aarch64-linux
- [ ] x86_64-darwin
- [ ] aarch64-darwin

For non-trivial changes
- [x] Tested `nix-build -A pkgtop` (including `versionCheckHook`) and `nix-build -A psitop`
- [x] Verified formatting with `nixfmt --check`

---

Add a :+1: reaction to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588565
base-commit: 0839397f7610e7e2d0cc4753628d45cbecd0f4e7
