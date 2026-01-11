From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] occt: init at 15.0.13
Date: Sun, 11 Jan 2026 10:17:13 +0000
Message-ID: <478975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478975
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [OCCT (OverClock Checking Tool)](https://www.ocbase.com/) - a comprehensive stability testing and benchmarking software for PC hardware.

OCCT is a proprietary but freely usable tool for stress testing CPU, GPU, memory, VRAM, and power supplies. Key features include:
- Multiple test modes (CPU+RAM combined, per-core CPU, Linpack, memory, 3D/VRAM, power supply)
- Innovative memory latency & bandwidth benchmarking
- Portable executable (no installation required)
- WHEA error tracking and monitoring
- Error detection for GPU artifacts and system instability
- Free edition is fully featured for diagnostic use

This is particularly valuable for system builders, overclockers, and stability testing on NixOS systems where traditional Windows tools aren't available.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - [ ] Tested compilation of all packages that depend on this change
  - [x] Tested basic functionality of binary files (verified `occt --help` executes)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [ ] Nixpkgs release notes update: N/A (new package)
- [ ] NixOS release notes update: N/A (new package)

## Testing instructions

To test this package:
```bash
nix-build -A occt
./result/bin/occt --help
```

Note: Full stress testing requires hardware interaction and appropriate system permissions. The free edition is fully functional for diagnostic purposes.

## Additional context

This packages the proprietary but freely distributable OCCT tool. The derivation downloads the official binary release and wraps it for NixOS compatibility. The package follows the new `pkgs/by-name` structure and includes necessary dependencies (gcc-libs, glibc, zlib, hicolor-icon-theme).

**License**: Proprietary with free edition (LicenseRef-Proprietary)

cc @NixOS/nix-formatting for new package review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478975
base-commit: e2602a299d97dae8d25719363910574282bfcb0e
