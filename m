From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] betacraft-launcher-v2: init at 2.0.0-alpha.20230623
Date: Wed, 15 Jul 2026 19:27:25 +0000
Message-ID: <542334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542334
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Add `betacraft-launcher-v2` for the Betacraft Launcher v2 alpha (Qt rewrite for legacy Minecraft up to 1.12.2).
- Enable `aarch64-darwin` (upstream CMake only targets x86_64 on Darwin).
- Patch Microsoft device-code OAuth: fix 1024-byte `device_code` buffer truncation, handle `slow_down` polling, and harden JSON/token handling.
- Register nixpkgs JDK 8/17/21 on startup and default to JDK 8 for older clients.

## Testing

Only tested on **macOS (aarch64-darwin)**. Linux (`x86_64-linux`) packaging is included but has not been tested locally.

## Test plan

- [x] `nix fmt pkgs/by-name/be/betacraft-launcher-v2/package.nix`
- [x] `nix build .#legacyPackages.aarch64-darwin.betacraft-launcher-v2`
- [x] Manual Microsoft sign-in on macOS (aarch64-darwin)
- [ ] `nix build .#legacyPackages.x86_64-linux.betacraft-launcher-v2` (not tested locally; CI)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542334
base-commit: 9df1aaf85e9d99d9e65845ef1f1a384f55f144be
