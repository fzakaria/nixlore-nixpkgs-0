From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amnezia-vpn: 4.8.21.0 -> 5.0.0.5
Date: Sat, 15 Aug 2026 07:07:41 +0000
Message-ID: <552903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552903
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Closes https://github.com/NixOS/nixpkgs/issues/549239

Update AmneziaVPN to the 5.0.0.5 major release and rework the source derivation for upstream's new CMake/Conan build system.

- Disable network-dependent Conan bootstrap and runtime bundling; use Nix-provided Qt, OpenSSL and libssh.
- Pin the runtime-sensitive helpers to upstream-tested versions: amneziawg-go 3.0.1 and tun2socks 2.6.0.
- Update amnezia-xray-bindings to 1.3.0 and use `v2ray-rules-dat` assets from nixpkgs.
- Adapt paths and installation layout to the upstream source tree refactor; remove obsolete Cloak and Shadowsocks dependencies.
- Update AGW endpoints and preserve the Git revision and commit date after fetch, fixing missing commit metadata and the `Jan 1 1980` build date.
- Fix Linux integration: autostart through the Qt wrapper, tray/window/desktop icons, systemd service path, resolver shell and Xray asset lookup.
- Add `iptables` and `gawk` to the NixOS service PATH, required by the default killswitch/firewall implementation.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552903
base-commit: a85fa68917424bb39b04786b21386e854c7983b1
