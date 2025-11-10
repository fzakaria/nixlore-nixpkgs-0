From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: `macAddress` option for a bridge doesn't work in initrd (systemd stage 1, networkd)
Date: Mon, 10 Nov 2025 13:57:05 +0000
Message-ID: <460349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460349
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using initrd networking with systemd stage 1 for ssh unlock (in case clevis is broken), the `macAddress` on a bridge doesn't work properly.
The bridge acquires some other MAC address and I need to run `networkctl reconfigure br0` in the booted system for `macAddress` to apply.

### Steps to reproduce

I have the following networking config (irrelevant options removed)
```nix
  boot.initrd.systemd.enable = true;
  boot.initrd.systemd.network.enable = true;
  boot.initrd.network.enable = true;

  networking.useDHCP = false;
  networking.useNetworkd = true;

  networking.bridges.br0.interfaces = [ "enp2s0" ];
  networking.interfaces.br0.macAddress = "8E:22:15:53:8D:71";
  networking.interfaces.br0.useDHCP = true;

  networking.nftables.enable = true;

  # https://github.com/systemd/systemd/issues/26594
  services.resolved.extraConfig = "MulticastDNS=false";
  services.resolved.llmnr = "false";

  # https://github.com/NixOS/nixpkgs/issues/247608
  systemd.services.NetworkManager-wait-online.enable = false;
  systemd.network.wait-online.enable = false;
```

### Expected behaviour

`networkctl reconfigure br0` is not required to set the correct MAC address

### Screenshots

_No response_

### Relevant log output

```console
% networkctl status br0
● 2: br0
                 NetDev File: /etc/systemd/network/40-br0.netdev
                   Link File: /nix/store/f8plklbbq3gwkq1wfq89i3f4wy8rabzn-systemd-258/lib/systemd/network/99-default.link
                Network File: /etc/systemd/network/40-br0.network
                       State: routable (configured)
                Online state: online
                        Type: bridge
                        Kind: bridge
                      Driver: bridge
            Hardware Address: 1a:d1:33:c3:ed:58
                         MTU: 1500 (min: 68, max: 65535)
                       QDisc: noqueue
IPv6 Address Generation Mode: eui64
               Forward Delay: 15s
                  Hello Time: 2s
                     Max Age: 20s
                 Ageing Time: 5min
                    Priority: 32768
                         STP: no
      Multicast IGMP Version: 2
                        Cost: 2000
                 FDB Learned: 8
             FDB Max Learned: 0
                  Port State: disabled
    Number of Queues (Tx/Rx): 1/1
            Auto negotiation: no
                       Speed: 10Gbps
                     Address: 192.168.88.20 (DHCPv4 via 192.168.88.1)
                              fe80::18d1:33ff:fec3:ed58
                     Gateway: 192.168.88.1
                         DNS: 192.168.88.1
           Activation Policy: up
         Required For Online: yes
            DHCPv4 Client ID: IAID:0xb3aa5143/DUID
          DHCPv6 Client DUID: DUID-EN/Vendor:0000ab110d9b4384898d20af

Nov 10 15:07:40 nixos systemd-networkd[334]: br0: netdev ready
Nov 10 15:07:40 nixos systemd-networkd[334]: br0: Configuring with /etc/systemd/network/40-br0.network.
Nov 10 15:07:40 nixos systemd-networkd[334]: br0: Link UP
Nov 10 15:07:50 nixos systemd-networkd[1511]: br0: Link UP
Nov 10 15:07:50 nixos systemd-networkd[1511]: br0: Configuring with /etc/systemd/network/40-br0.network.
Nov 10 15:07:50 nixos systemd-networkd[1511]: br0: netdev ready
Nov 10 15:07:50 nixos systemd-networkd[1511]: br0: Gained carrier
Nov 10 15:07:52 nixos systemd-networkd[1511]: br0: Gained IPv6LL
Nov 10 15:07:56 nixos systemd-networkd[1511]: br0: DHCPv4 address 192.168.88.20/24, gateway 192.168.88.1 acquired from 192.168.88.1
% cat /etc/systemd/network/40-br0.netdev
[NetDev]
Kind=bridge
Name=br0
% cat /etc/systemd/network/40-br0.network
[Match]
Name=br0

[Link]
MACAddress=8E:22:15:53:8D:71

[Network]
DHCP=yes
IPv6PrivacyExtensions=kernel

% sudo networkctl reconfigure br0
% networkctl status br0
● 2: br0
                 NetDev File: /etc/systemd/network/40-br0.netdev
                   Link File: /nix/store/f8plklbbq3gwkq1wfq89i3f4wy8rabzn-systemd-258/lib/systemd/network/99-default.link
                Network File: /etc/systemd/network/40-br0.network
                       State: routable (configured)
                Online state: online
                        Type: bridge
                        Kind: bridge
                      Driver: bridge
            Hardware Address: 8e:22:15:53:8d:71
                         MTU: 1500 (min: 68, max: 65535)
                       QDisc: noqueue
IPv6 Address Generation Mode: eui64
               Forward Delay: 15s
                  Hello Time: 2s
                     Max Age: 20s
                 Ageing Time: 5min
                    Priority: 32768
                         STP: no
      Multicast IGMP Version: 2
                        Cost: 2000
                 FDB Learned: 9
             FDB Max Learned: 0
                  Port State: disabled
    Number of Queues (Tx/Rx): 1/1
            Auto negotiation: no
                       Speed: 10Gbps
                     Address: 192.168.88.254 (DHCPv4 via 192.168.88.1)
                              fe80::18d1:33ff:fec3:ed58
                     Gateway: 192.168.88.1
                         DNS: 192.168.88.1
           Activation Policy: up
         Required For Online: yes
            DHCPv4 Client ID: IAID:0xcca815b5/DUID
          DHCPv6 Client DUID: DUID-EN/Vendor:0000ab110d9b4384898d20af

Nov 10 15:07:40 nixos systemd-networkd[334]: br0: Link UP
Nov 10 15:07:50 nixos systemd-networkd[1511]: br0: Link UP
Nov 10 15:07:50 nixos systemd-networkd[1511]: br0: Configuring with /etc/systemd/network/40-br0.network.
Nov 10 15:07:50 nixos systemd-networkd[1511]: br0: netdev ready
Nov 10 15:07:50 nixos systemd-networkd[1511]: br0: Gained carrier
Nov 10 15:07:52 nixos systemd-networkd[1511]: br0: Gained IPv6LL
Nov 10 15:07:56 nixos systemd-networkd[1511]: br0: DHCPv4 address 192.168.88.20/24, gateway 192.168.88.1 acquired from 192.168.88.1
Nov 10 15:34:15 nixos systemd-networkd[1511]: br0: Reconfiguring with /etc/systemd/network/40-br0.network.
Nov 10 15:34:15 nixos systemd-networkd[1511]: br0: DHCP lease lost
Nov 10 15:34:15 nixos systemd-networkd[1511]: br0: DHCPv4 address 192.168.88.254/24, gateway 192.168.88.1 acquired from 192.168.88.1
```

### Additional context

_No response_

### System metadata

```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/js3h59i67va69xbf90pdvcabd0ddqkcg-source`
```

### Notify maintainers

Probably @ElvishJerricco 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460349
