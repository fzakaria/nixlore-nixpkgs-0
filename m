From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] framework-led-matrix-monitor: init at 1.0.0
Date: Sat, 26 Jul 2025 14:36:25 +0000
Message-ID: <428617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428617
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# framework-led-matrix-monitor: init at 1.0.0

This PR adds `framework-led-matrix-monitor`, a system monitor application for Framework 16 LED matrix modules.

Framework LED Matrix Monitor is a Python application that displays real-time system performance metrics on Framework 16 laptop LED matrix panels. It shows CPU utilization, memory usage, battery status, disk I/O, network activity, temperatures, and fan speeds across the left and right LED matrix modules.

Homepage: https://github.com/timoteuszelle/led-matrix

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

## Description

This PR adds a new package for the Framework 16 LED matrix system monitor application.

### About the Package

**framework-led-matrix-monitor** is a Python application that displays real-time system performance metrics on Framework 16 laptop LED matrix panels. It shows:

- CPU utilization and memory usage
- Battery status and charging indicator  
- Disk I/O and network activity
- Temperature and fan speed monitoring
- Extensible plugin system

### Key Features

- **Hardware-specific**: Designed for Framework 16 laptops with LED Matrix input modules
- **Enhanced version**: Built from an improved fork with additional features beyond the original
- **Plugin system**: Supports custom plugins for extended functionality
- **NixOS integration**: Includes proper NixOS service integration
- **Multi-distro support**: Works across different Linux distributions

### Package Details

- **Source**: https://github.com/timoteuszelle/led-matrix (enhanced fork)
- **Original upstream**: https://code.karsttech.com/jeremy/FW_LED_System_Monitor
- **Version**: 1.0.0
- **License**: `lib.licenses.free` (upstream has no explicit license but is publicly shared)
- **Platforms**: Linux only (hardware-specific)

### Technical Notes

- Uses `buildPythonApplication` with manual `installPhase` since no setup.py exists
- Patches plugin directory paths for proper Nix store integration
- Dependencies: `numpy`, `psutil`, `pyserial`, `evdev`
- Creates proper executable wrapper with Python path setup

### Testing

- [x] Package builds successfully with `nix-build -A framework-led-matrix-monitor`
- [x] Help command works correctly (`./result/bin/framework-led-matrix-monitor --help`)
- [x] All dependencies properly resolved
- [x] Plugins directory correctly patched for Nix store paths
- [x] Tested on NixOS

### Background

This package builds from an enhanced fork that includes:
- Plugin system for extensibility
- NixOS service integration 
- Improved multi-distribution Linux support
- Better path handling for packaged environments

The original upstream provides the core functionality, while our enhanced version adds the features needed for proper packaging and distribution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428617
base-commit: 91649a9b607fe1cb768a4a0f24d66e467901e1f2
