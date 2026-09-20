From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nat: don't put ifname wildcards in nftables sets
Date: Sun, 20 Sep 2026 16:50:00 +0000
Message-ID: <565287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565287
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The [container networking manual](https://nixos.org/manual/nixos/unstable/#sec-container-networking) uses `networking.nat.internalInterfaces = [ "ve-+" ]` to match nspawn interfaces. nftables reads the iptables-style `+` suffix literally, which left container egress without NAT.

Translate a trailing `+` to nftables’ `*` in NAT postrouting and forwarding rules and in the firewall’s trusted-input rule. nftables can match exact names and prefixes in the same set. A bare `+` matches every input interface. NAT requires an input interface for that match so locally generated traffic keeps its source address.

## Evidence

- The previous PR rules passed `nft -c -f`, but traffic from `ve-test` failed the trusted-input and forwarding checks.
- The updated rules passed syntax and packet tests under nftables 1.1.7 in local network namespaces. The cases covered exact names, legacy and native prefixes, mixed sets, bare `+`, trusted-input filtering, IPv4 and IPv6 SNAT, and locally generated traffic.
- `nix-build -A nixosTests.nat.nftables.firewall --no-out-link` passed on x86_64-linux. The test matched `eth1` via `eth1+`, verified source NAT, and verified that the trusted-only port accepted LAN traffic and blocked WAN traffic.

## Things done

- [x] Tested using sandboxing (`nix-build`, `_NIXOS_TEST_SANDBOX=1`, or similar)
- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested via NixOS tests
- [ ] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) (commit message and `Assisted-by` trailer)

## AI disclosure

The original patch was drafted with OpenCode (Grok 4.6). Codex (GPT-6.2-sol) assisted with the follow-up and local verification.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565287
base-commit: f5cc6e82c46d64e4fb68c6635fd9885716118f5b
