From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nordvpn: fix DNS leak outside the tunnel
Date: Mon, 02 Nov 2026 14:28:41 +0000
Message-ID: <582251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582251
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`nordvpnd` runs unprivileged, but the polkit rule only allowed `org.freedesktop.resolve1.set-dns-servers`. Its other resolved calls (`SetLinkDomains`, `SetLinkDefaultRoute`, `SetLinkDNSSEC`, `RevertLink`, and the `resolvectl` fallbacks) were denied with "Access denied as the requested operation requires interactive authentication". As a result `nordlynx` never got the `~.` routing domain, and DNS queries leaked to the physical link's resolver.

This allows the same five actions `netbird.nix` grants, still gated on `services.nordvpn.group`. The gap dates back to the module init (#538312), so it is not a regression. The diff applies cleanly together with #576413.

Tested on real hardware (nordvpn 6.0.1, NordLynx):
- before: `tcpdump -ni eth0 port 53` caught `A? example.org` to the LAN resolver after connecting, and `resolvectl status nordlynx` had no `DNS Domain`
- after: no DNS packets to the LAN resolver, `resolvectl status nordlynx` shows `DNS Domain: ~.` / `Default Route: yes`, and the nordvpnd journal has no polkit denials

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582251
base-commit: 8ff51aac113246d310b40916d546a9af09a521d3
