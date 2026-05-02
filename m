From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sat, 02 May 2026 16:15:35 +0000
Message-ID: <515904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `networking.tor` option to transparently route traffic through
Tor's transparent proxy feature using nftables.

There are two modes:
Client mode `networking.tor.client.enable` routes all outbound traffic
of the local machine through Tor.

Router mode `networking.tor.router.enable` routes forwarded traffic
through Tor, turning the machine into a Tor gateway for other devices.
Also accepts excludedSources/excludedDestinations to exempt
specific subnets from being routed.

There are other options to ignore traffic with certain fwMark or interface.

Both `router` and `client` modes can be enabled simultaneously.

Notes:
`networking.nftables.enable` is set automatically.
Router mode opens TCP port 9040 and UDP port 9053 in the firewall
(ports can be changed).
DNS is redirected through Tor to prevent leaks.
Traffic from the `tor` and optionally `squid` system users is always
exempted to prevent routing loops.

Adds a test that verifies that once the two modes are enabled, the
respective nftables get applied and the Tor daemon is bound accordingly.
The test also makes sure the packets are routed properly through the
nftables rules, by counting packets.

## Things done

- Add `networking.tor` option that enables routing of all traffic through Tor
- Add a test for this option
- Add myself as maintainer


- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/515904
base-commit: 852179795cca394099e600b5dbf8cb28decd6a25
