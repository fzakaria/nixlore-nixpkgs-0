From: "juangiordana" <juangiordana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd.network WireGuard: PublicKeyFile fails to load peer despite valid perms/format, falls back to no encryption ('Required key not available')
Date: Sun, 28 Dec 2025 07:32:53 +0000
Message-ID: <474737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474737
X-GitHub-Login: juangiordana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

- Config uses `wireguardPeers.[].PublicKeyFile = "/etc/wireguard/wg0.pub";` (with 640 perms, owned by root:systemd-network).
- Interface comes up routable with IP, but no peer/handshake: `wg show wg0` shows no peers or empty transfer.
- Pings to AllowedIPs fail with "Destination Host Unreachable" + "Required key not available" (private key *is* loaded, but no peer means no encryption path).
- Inline `PublicKey = "redacted";` works perfectly.

### Steps to reproduce
```nix
{
  config,
  lib,
  pkgs,
  ...
}: let
  vpnIface = "wg0";
  vpnAddr = "10.13.13.3";
  vpnDnsAddr = "172.20.0.2";
  vpnEndpointAddr = "<redacted>";
  vpnPublicKey = "<redacted>";
in {
  environment.systemPackages = with pkgs; [
    wireguard-tools
  ];

  systemd.network.netdevs."${vpnIface}" = {
    netdevConfig = {
      Kind = "wireguard";
      Name = vpnIface;
    };

    # Each attribute in this set specifies an option in the [WireGuard] section
    # of the unit. See systemd.netdev(5) for details.
    wireguardConfig = {
      # Use PrivateKeyFile instead of PrivateKey: the nix store is
      # world-readable.
      PrivateKeyFile = "/etc/wireguard/${vpnIface}.key";

      # To automatically create routes for everything in AllowedIPs,
      # add RouteTable=main
      RouteTable = "main";
    };

    # Each item in this array specifies an option in the [WireGuardPeer]
    # section of the unit. See systemd.netdev(5) for details.
    wireguardPeers = [
      {
        Endpoint = "${vpnEndpointAddr}:51820";
        PersistentKeepalive = 15;
        # Use PresharedKeyFile instead of PresharedKey: the nix store is world-readable.
        PresharedKeyFile = "/etc/wireguard/${vpnIface}.psk";

        # >>>>> BUG: `PublicKeyFile` does not work
        PublicKeyFile = "/etc/wireguard/${vpnIface}.pub";
        # <<<<< BUG

        # >>>>> FIX:  Use `PublicKey` instead.
        # PublicKey = vpnPublicKey;
        # <<<<< FIX

        AllowedIPs = [
          # Full tunnel: Route all traffic through the VPN tunnel
          # "0.0.0.0/0"

          # Split tunnel: Route internal subnet(s) traffic through the VPN tunnel
          "10.13.13.0/24" # WireGuard clients subnet
          "172.20.0.0/16" # Docker services (DNS, mail, etc.);
        ];
      }
    ];
  };

  systemd.network.networks."30-${vpnIface}" = {
    matchConfig.Name = vpnIface;
    address = ["${vpnAddr}/24"]; # Client VPN IP in WireGuard subnet
    dns = [vpnDnsAddr]; # DNS via VPN (Docker network)
  };
}
```
```sh
$ nixos-rebuild --sudo test

$ sudo wg show wg0  # No peers

interface: wg0
  public key: <redacted>
  private key: (hidden)
  listening port: 60004


$ ping 10.13.13.1
PING 10.13.13.1 (10.13.13.1) 56(84) bytes of data.
From 10.13.13.3 icmp_seq=1 Destination Host Unreachable
ping: sendmsg: Required key not available
From 10.13.13.3 icmp_seq=2 Destination Host Unreachable
ping: sendmsg: Required key not available
^C
--- 10.13.13.1 ping statistics ---
2 packets transmitted, 0 received, +2 errors, 100% packet loss, time 1057ms

❯ ping 172.20.0.1
PING 172.20.0.1 (172.20.0.1) 56(84) bytes of data.
From 10.13.13.3 icmp_seq=1 Destination Host Unreachable
ping: sendmsg: Required key not available
From 10.13.13.3 icmp_seq=2 Destination Host Unreachable
ping: sendmsg: Required key not available
^C
--- 172.20.0.1 ping statistics ---
2 packets transmitted, 0 received, +2 errors, 100% packet loss, time 1064ms

$ ping google.com
ping: google.com: Name or service not known

$ sudo networkctl down wg0

$ ping google.com
PING google.com (142.251.32.110) 56(84) bytes of data.
64 bytes from lga25s77-in-f14.1e100.net (142.251.32.110): icmp_seq=1 ttl=112 time=202 ms
64 bytes from lga25s77-in-f14.1e100.net (142.251.32.110): icmp_seq=2 ttl=112 time=202 ms
```
### Expected behaviour

Expect peer loaded from file (like PrivateKeyFile and PresharedKeyFile do); actual: silent fail, no peer.

### Screenshots

_No response_

### Relevant log output
```console
$ sudo ls -la /etc/wireguard         
total 16
drwxr-x--- 1 root systemd-network   58 Dec 27 18:23 .
drwxr-xr-x 1 root root            1472 Dec 28 03:30 ..
-rw-r----- 1 root systemd-network  318 May 17  2025 wg0.conf
-rw-r----- 1 root systemd-network   45 May 17  2025 wg0.key
-rw-r----- 1 root systemd-network   45 May 17  2025 wg0.psk
-rw-r----- 1 root systemd-network   45 May 17  2025 wg0.pub

$ cat /etc/systemd/network/wg0.netdev
[NetDev]
Kind=wireguard
Name=wg0

[WireGuard]
PrivateKeyFile=/etc/wireguard/wg0.key
RouteTable=main

[WireGuardPeer]
AllowedIPs=10.13.13.0/24
AllowedIPs=172.20.0.0/16
Endpoint=<redacted>:51820
PersistentKeepalive=15
PresharedKeyFile=/etc/wireguard/wg0.psk
PublicKeyFile=/etc/wireguard/wg0.pub

$ cat /etc/systemd/network/30-wg0.network
[Match]
Name=wg0

[Network]
Address=10.13.13.3/24
DNS=172.20.0.2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1-zen1, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/0lc6kbmhkqk8vmgflpn2n1d1qb3vl2f5-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474737
