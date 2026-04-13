From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/network-interfaces: don't write net.ipv4.conf.all.forwarding=0
Date: Mon, 13 Apr 2026 17:59:07 +0000
Message-ID: <509648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509648
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`net.ipv4.conf.all.forwarding` is an alias for `net.ipv4.ip_forward`. The kernel default is already 0, so emitting `=0` from `sysctl.d` is at best a no-op.

It is actively harmful when systemd-networkd manages forwarding via `networkd.conf [Network] IPv4Forwarding=yes` (i.e. `systemd.network.config.networkConfig.IPv4Forwarding = true`): on a cold boot `systemd-sysctl` runs before networkd and networkd's write wins, but on a `nixos-rebuild switch` that restarts both services the ordering is undefined and `systemd-sysctl` can run last, silently flipping a router back to `ip_forward=0`. Any systemd package change triggers exactly this, since `kernel.poweroff_cmd` in `60-nixos.conf` follows the systemd store path and lands `systemd-sysctl` in the restart set alongside networkd.

Only emit the sysctl when at least one interface has `proxyARP = true`, matching every other in-tree setter of this key (`nat`, `docker`, `tailscale`, `netbird`, …) which only ever write `true`. The previous value was already `mkDefault`, so nothing could have been relying on it to force forwarding off.

Eval-tested both branches:

```
# no proxyARP -> key absent
nix-instantiate --eval --strict --json -E '(import ./nixos { configuration = { networking.interfaces.eth0 = {}; }; }).config.boot.kernel.sysctl' | jq 'has("net.ipv4.conf.all.forwarding")'
false

# proxyARP=true -> key = true
nix-instantiate --eval --strict --json -E '(import ./nixos { configuration = { networking.interfaces.eth0.proxyARP = true; }; }).config.boot.kernel.sysctl' | jq '."net.ipv4.conf.all.forwarding"'
true
```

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
GitHub: https://github.com/NixOS/nixpkgs/pull/509648
base-commit: 43176600210fde423b9c95dca5f5c69e346122cd
