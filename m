From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.bridges is broken
Date: Sun, 25 Jan 2026 22:23:43 +0000
Message-ID: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I use bridge networking on my server, to bridge its 2 physical network interfaces together. One port is connected to my LAN, and the other is connected to my desktop PC, which saves an external network hub.

`LAN --[if0]--[br0]--[if1]-- Desktop PC`

After updating to the latest nixpgks-unstable (c5296fdd05cfa2c187990dd909864da9658df755) and rebooting, the bridge stopped working: my desktop PC went offline. I could restore it by using my external network hub instead of the bridge on my server - both computers are now connected, so 'general' networking is still functioning.

I checked the obvious culprit, that the network interfaces names might have changed, but they had not.

I don't use systemd-networkd on any of my computers.

### Steps to reproduce

```nix
let
  if0 = "enp196s0";
  if1 = "enp197s0";

in
{
  networking = {
    useDHCP = lib.mkDefault true;
    enableIPv6 = lib.mkDefault false;
    nameservers = [ routerIP4Lan ];
    defaultGateway = {
      address = routerIP4Lan;
      interface = br0;
    };
    bridges.br0.interfaces = [
      if0
      if1
    ];
    interfaces = {
      ${if0}.useDHCP = lib.mkForce false;
      ${if1}.useDHCP = lib.mkForce false;
      br0 = {
        useDHCP = lib.mkDefault false;
        ipv4.addresses = [
          {
            address = serverIp;
            prefixLength = 24;
          }
        ];
      };
    };
  };
}
```

### Expected behaviour

Bridged networking should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260125.7190cc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/i743rcn5sl8k7nv4ip97k3r1rqvdwicn-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/483785
