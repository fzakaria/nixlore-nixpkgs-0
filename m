From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zapret2: init at 0.8.3
Date: Sun, 11 Jan 2026 10:19:31 +0000
Message-ID: <478977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478977
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

**NOTE**: This is `zapret2`, the successor to `zapret` (already in nixpkgs). The author created a new repository and completely rewrote the core functionality.

Adds [zapret2](https://github.com/bol-van/zapret2) - an autonomous anti-DPI (Deep Packet Inspection) tool designed to bypass network blocks and throttling without requiring external servers.

**Key differences from zapret (v1):**
- Core DPI circumvention logic moved from C to **Lua scripts** for greater flexibility
- Strategies are now programmable in Lua instead of being hardcoded in C
- More modular architecture for easier community contributions
- Maintains the same focus on embedded devices (OpenWrt routers) while supporting desktop Linux, FreeBSD, OpenBSD, and Windows

**Supported functionality:**
- HTTP(S) traffic obfuscation
- TCP/UDP protocol signature analysis (VPN blocking circumvention)
- Transparent proxy modes (iptables, nfqueue)
- Hostlist and ipset-based filtering
- Reassembly and decryption of protocols (TLS, QUIC)
- IPv4/IPv6 support

This tool is essential for users in regions with aggressive network filtering, providing a local solution without relying on external proxy servers.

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
  - [x] Tested basic functionality of binary files (verified `zapret-lib --help` and `zapret-antidpi --help`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [ ] Nixpkgs release notes update: N/A (new package)
- [ ] NixOS release notes update: N/A (new package)

## Dependencies

The derivation includes these runtime dependencies:
- `bind` (for DNS tools)
- `curl` (for downloads)
- `iptables` (for transparent proxy)
- `libnetfilter_queue` (nfqueue support)
- `luajit` (Lua strategy engine)
- `nmap` (network utilities)
- `ipset` (optional, for iptables mode)

## Testing instructions

To test this package:
```bash
nix-build -A zapret2
./result/bin/zapret-lib --help
./result/bin/zapret-antidpi --help
```

**WARNING**: Testing DPI circumvention requires network access and appropriate permissions. The `blockcheck2.sh` script can be used to test which strategies work for your network environment.

For detailed usage, see the [official documentation](https://github.com/bol-van/zapret2/tree/master/docs).

## Additional context

This is a **new package** (zapret2) and does **not** replace the existing `zapret` package in nixpkgs. The author transitioned to a new repository and redesigned the architecture. The old version remains functional but is no longer actively developed.

The derivation builds from source and installs both the core C components (`zapret-lib`, `zapret-antidpi`) and the Lua strategy libraries. Configuration examples are included in `/share/zapret2`.

**License**: MIT

cc @NixOS/nix-formatting for new package review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478977
base-commit: e2602a299d97dae8d25719363910574282bfcb0e
