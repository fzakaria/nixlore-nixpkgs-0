From: "Yakkhini" <Yakkhini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/clash-verge: relax `checkReversePath` in TUN mode
Date: Wed, 06 May 2026 03:17:09 +0000
Message-ID: <517118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517118
X-GitHub-Login: Yakkhini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This PR close #477636 .

I ran into the same issue and figured out why it happens.

DNS resolution may fail, causing Clash Verge / Mihomo to stop working, when all of the following conditions are true:

* TUN mode is enabled;
* the firewall is enabled;
* the DNS server in `/etc/resolv.conf` is an on-link LAN address, such as `192.168.1.1`. If the network provides a public DNS resolver, such as `8.8.8.8` or `223.5.5.5`, everything works fine. This is why the issue only appears in some network environments;
* `checkReversePath` is not relaxed. Some NixOS modules already set `checkReversePath` to `loose` automatically for similar reasons, such as Tailscale: https://github.com/NixOS/nixpkgs/blob/e3f3598f6dcc165901cf6e07d0f7c22a09df6b1c/nixos/modules/services/networking/tailscale.nix#L259

Therefore, I think the Clash Verge NixOS module could use a similar approach: when TUN mode is enabled, set `networking.firewall.checkReversePath` to `loose`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517118
base-commit: 5b92c0554e4520dcfec2eb466e9e3a613f203778
