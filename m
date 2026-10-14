From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepalived: fix firewall reload on first switch with openFirewall
Date: Wed, 14 Oct 2026 02:39:44 +0000
Message-ID: <573850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573850
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hide the error message and keep the firewall from aborting the reload because it cannot find the rules to delete.

Enabling `services.keepalived.openFirewall` on a running system with the
iptables firewall makes the switch fail:
```
<DATE TIME> <HOST> systemd[1]: Reloading Firewall...
<DATE TIME> <HOST> firewall-reload[6864]: iptables: Bad rule (does a matching rule exist in that chain?).
<DATE TIME> <HOST> systemd[1]: firewall.service: Control process exited, code=exited, status=1/FAILURE
```
The `ip46tables -D` lines try to delete rules that don't exist yet. This only
happens on the first live switch, after a reboot the rules exist and reloads
work.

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
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573850
base-commit: 218414d9075dc7d1bdf7f840e11869319b50e0df
