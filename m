From: "ToppDev" <ToppDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/containers: localAddress blocks gateway configuration (no internet in container)
Date: Sun, 12 Apr 2026 11:57:46 +0000
Message-ID: <509247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509247
X-GitHub-Login: ToppDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When configuring a container with `containers.<name>.localAddress` and a `containers.<name>.hostBridge`, the default gateway in the container is not set anymore. Therefore resulting in the container to have no internet.
```
$ ping 8.8.8.8
ping: connect: Network is unreachable

$ ip route
192.168.1.0/24 dev eth0 proto kernel scope link src 192.168.1.11
```
### Steps to reproduce

**Host config:**
```nix
  networking = {
    hostName = "NAS";
    hostId = "...";
    useDHCP = false;
    enableIPv6 = false;
    defaultGateway = "192.168.1.2";
    nameservers = [
      "192.168.1.2"
      "8.8.8.8"
    ];
    bridges."br0".interfaces = ["enp1s0"];
    interfaces = {
      "br0".ipv4.addresses = [
        {
          address = "192.168.1.10";
          prefixLength = 24;
        }
      ];
    };
  };
```
**Container config:**
```nix
{...}: {
  containers = {
    my-container = {
      autoStart = true;
      privateNetwork = true;
      hostBridge = "br0";
      localAddress = "192.168.1.11/24";
      };
      config = {...}: {
        networking = {
          enableIPv6 = false;
          defaultGateway = "192.168.1.2";
          nameservers = [
            "192.168.1.2"
            "8.8.8.8"
          ];
          firewall.enable = true;
        };
      };
    };
  };
}
```
### Expected behaviour
```
$ ping 8.8.8.8
PING 8.8.8.8 (8.8.8.8) 56(84) bytes of data.
64 bytes from 8.8.8.8: icmp_seq=1 ttl=120 time=13.1 ms

$ ip route
default via 192.168.1.2 dev eth0 proto static
192.168.1.0/24 dev eth0 proto kernel scope link src 192.168.1.11
192.168.1.2 dev eth0 proto static scope link
```
### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

When I unset `containers.<name>.localAddress` and set in the container config
```nix
networking.interfaces.eth0.ipv4.addresses = [
  {
    address = "192.168.1.11";
    prefixLength = 24;
  }
];
```
then it starts working again.

I have a weekly update job on my device, so its broken for a week now. So I suspect 1b786dda36c0439763c18651c730caf7dc0ab7e4

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.21, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

### Notify maintainers

@fpletz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509247
