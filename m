From: "chenxin-yan" <chenxin-yan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/dhcpcd: enable polkit with systemd-resolved
Date: Sat, 03 Oct 2026 23:52:47 +0000
Message-ID: <569997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569997
X-GitHub-Login: chenxin-yan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dhcpcd runs as the unprivileged `dhcpcd` user and passes DNS servers to systemd-resolved over D-Bus. #370971 added polkit rules to allow that, but the module never enables polkit, which is off by default. On hosts where nothing else enables it (headless servers, for example), every lease logs `Failed to set DNS configuration: Access denied` and resolved receives no DNS servers from DHCP or router advertisements.

This enables polkit with `mkDefault` when dhcpcd and resolved are both in use. `security.polkit.enable = false` still opts out. Hostname-only setups (`networking.dhcpcd.setHostname`) are unchanged; they already document that they need polkit.

The new `dhcpResolved` test runs a client with DHCP and resolved, without enabling polkit, and waits for the router's DNS server to reach resolved. dhcpcd replaces the DHCPv4 server with the router-advertised IPv6 server about 80 ms later, so the test accepts either one. Both reach resolved only through polkit.

- Without the module change: the test times out after 900 s, and dhcpcd logs `Access denied`.
- With it: the test passes in about 20 s. It passes in both the `scripted` and `networkd` variants, and `scripted.dhcpHostname` still passes.

Fixes #569970

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.networking.{scripted,networkd}.dhcpResolved`, `nixosTests.networking.scripted.dhcpHostname`.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Disclosure: an AI assistant wrote the code, the test and this description (pi, claude-opus-5-5; the review pass used gpt-6-astra). The test was checked to fail without the fix and pass with it. This is a draft until I have reviewed it myself; I will mark it ready after that. I hit the original bug on an aarch64 Raspberry Pi 5 running NixOS 26.11, and enabling polkit there fixed it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569997
base-commit: 7d25234b22f8e72b2ebd7f02f37fdc8054964e53
