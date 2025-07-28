From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] probe-rs-udev-rules: init at 1.0.0
Date: Mon, 28 Jul 2025 13:14:07 +0000
Message-ID: <429085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429085
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds udev rules for debugging probes used with probe-rs, including ST-LINK, SEGGER J-Link, FTDI-based devices, Espressif USB JTAG, CMSIS-DAP compatible adapters, and WCH Link adapters.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - N/A (Linux-only package)
- [x] Tested, as applicable:
  - [x] Built and tested with `nix-build -A probe-rs-udev-rules`
  - [x] udev rules validation passes with `udevCheckHook`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
  - N/A (new package, no dependents)
- [x] Tested basic functionality of the resulting program
- [x] Added myself as package maintainer 
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)

## Technical details

- Fetches official udev rules directly from upstream (https://probe.rs/files/69-probe-rs.rules)
- Uses modern `TAG+="uaccess"` for systemd-logind based access control
- Includes `udevCheckHook` for build-time rule validation
- Properly licensed under GPL-2.0+ per upstream

This eliminates the need for users to manually configure group membership, as `TAG+="uaccess"` automatically grants access to locally logged-in users via systemd-logind.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429085
base-commit: 52c24f184dc4f2980f29e7821063998505d48d56
