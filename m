From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mullvad-vpn: mullvad sets up nftables regardless of system settings
Date: Sun, 23 Nov 2025 17:43:54 +0000
Message-ID: <464331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464331
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After upgrading my system, mullvad has started setting up nftables with the killswitch enabled by default (for some reason).

This got me stuck without internet even after running `sudo iptables -F` because apparently it set up nftables even though I did not set `networking.nftables.enable = true`.

### Steps to reproduce

Set `services.mullvad-vpn.enable = true`

### Expected behaviour

mullvad uses iptables as the system is configured to do

### Screenshots

_No response_

### Relevant log output

```console
$ sudo nix-shell -p nftables --run 'nft list ruleset' # note I did not have nft in my path
table inet mullvad {
        chain prerouting {
                type filter hook prerouting priority -199; policy accept;
        }

        chain output {
                type filter hook output priority filter; policy drop;
                oif "lo" accept
                ct mark [mark] accept
                udp sport 68 ip daddr 255.255.255.255 udp dport 67 accept
                ip6 saddr [ipv6] udp sport 546 ip6 daddr [ipv6] udp dport 547 accept
                ip6 saddr [ipv6] udp sport 546 ip6 daddr [ipv6] udp dport 547 accept
                ip6 daddr [ipv6] icmpv6 type nd-router-solicit icmpv6 code 0 accept
                ip6 daddr [ipv6] icmpv6 type nd-neighbor-solicit icmpv6 code 0 accept
                ip6 daddr [ipv6] icmpv6 type nd-neighbor-solicit icmpv6 code 0 accept
                ip6 daddr [ipv6] icmpv6 type nd-neighbor-advert icmpv6 code 0 accept
                ip daddr [ipv4] tcp dport 443 meta skuid 0 accept
                udp dport 53 reject
                tcp dport 53 reject with tcp reset
                reject
        }

        chain input {
                type filter hook input priority filter; policy drop;
                iif "lo" accept
                ct mark [mark] accept
                udp sport 67 udp dport 68 accept
                ip6 saddr [ipv6] udp sport 547 ip6 daddr [ipv6] udp dport 546 accept
                ip6 saddr [ipv6] icmpv6 type nd-router-advert icmpv6 code 0 accept
                ip6 saddr [ipv6] icmpv6 type nd-redirect icmpv6 code 0 accept
                ip6 saddr [ipv6] icmpv6 type nd-neighbor-solicit icmpv6 code 0 accept
                icmpv6 type nd-neighbor-advert icmpv6 code 0 accept
                ip saddr [ipv4] tcp sport 443 ct state established meta skuid 0 accept
        }

        chain forward {
                type filter hook forward priority filter; policy drop;
                ct mark [mark] accept
                udp sport 68 ip daddr 255.255.255.255 udp dport 67 accept
                udp sport 67 udp dport 68 accept
                ip6 saddr [ipv6] udp sport 546 ip6 daddr [ipv6] udp dport 547 accept
                ip6 saddr [ipv6] udp sport 546 ip6 daddr [ipv6] udp dport 547 accept
                ip6 saddr [ipv6] udp sport 547 ip6 daddr [ipv6] udp dport 546 accept
                ip6 daddr [ipv6] icmpv6 type nd-router-solicit icmpv6 code 0 accept
                ip6 saddr [ipv6] icmpv6 type nd-router-advert icmpv6 code 0 accept
                ip6 saddr [ipv6] icmpv6 type nd-redirect icmpv6 code 0 accept
                ip6 daddr [ipv6] icmpv6 type nd-neighbor-solicit icmpv6 code 0 accept
                ip6 daddr [ipv6] icmpv6 type nd-neighbor-solicit icmpv6 code 0 accept
                ip6 saddr [ipv6] icmpv6 type nd-neighbor-solicit icmpv6 code 0 accept
                ip6 daddr [ipv6] icmpv6 type nd-neighbor-advert icmpv6 code 0 accept
                icmpv6 type nd-neighbor-advert icmpv6 code 0 accept
                udp dport 53 reject
                tcp dport 53 reject with tcp reset
                reject
        }

        chain mangle {
                type route hook output priority mangle; policy accept;
                meta cgroup [group] ct mark set [mark] meta mark set 0x6d6f6c65
        }

        chain nat {
                type nat hook postrouting priority srcnat; policy accept;
                oif != "lo" ct mark [mark] masquerade
        }
}
```

### Additional context

_No response_

### System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`
```

### Notify maintainers

@arcuru @ymarkus

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464331
