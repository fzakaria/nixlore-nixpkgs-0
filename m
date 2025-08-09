From: "SimmyD" <SimmyD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking.wireguard: resetting DHCPCD will remove IP address of WG interface
Date: Sat, 09 Aug 2025 22:57:17 +0000
Message-ID: <432379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432379
X-GitHub-Login: SimmyD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When creating a Wireguard tunnel like this:

```
  networking.wireguard.enable = true;
  networking.wireguard.interfaces = {
    wg0 = {
      ips = [ "10.100.100.1/24" ];
      listenPort = 51820;
      privateKeyFile = "xxx";
      peers = [
        {
	  name = "host2";
          publicKey = "xxx";
          allowedIPs = [ "10.100.100.2" ];
        }
	{
	  name = "monitoring";
  	  publicKey = "xxx";
          allowedIPs = [ "10.100.100.200" ];
	}
      ];
    };
  };

```

Then doing something that runs a "systemctl restart dhcpcd". 

The ip address on wg0 is removed.  I assume this is because DHCPD doesnt know to ignore the wg0 interface.

I have worked around this by adding.

```

  networking.interfaces."wg0".ipv4.addresses = [
    {
      address = "10.100.100.1";
      prefixLength = 24;
    }
  ];

```

But I a not sure this is the intended way for it to work.


### Steps to reproduce

1.  Add wg0 config to nixos and run nixos-rebuild
2. Confirm IP address is on wg0 with ip addr.
3. Run systemctl restart dhcpcd
4. Observe wg0 no longer has an IP address.

### Expected behaviour

DHCPCD does not touch the wg0 interface.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

[nix-shell:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.807209.1f08a4df998e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.1`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@zx2c4 @globin @Ma27 @d-xo 

Apologies i got this list from the wireguard-tools.  I struggled to find who would be working on the Nixos Options.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432379
