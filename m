From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/netbird: exit node broken, when `clients.*.hardened = true;`
Date: Thu, 02 Apr 2026 22:44:00 +0000
Message-ID: <506156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506156
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi, I found an issue where traffic isn't router through netbird exit node when hardend option is enabled (and it is by default). This is a nixos module specific, as this issue doesn't come up on my phone using the same server configuration.

module:
```nix
{ config, pkgs, lib, ... }:
{
  services.netbird = {
    useRoutingFeatures = "both";

    clients.default = {
      hardened = false;  # breaks exit node
      port = 51820;
    };
  };
}

```

### Steps to reproduce

1. add module using the code above
2. see working exit node (traffic will be correctly routed through the exit node selected in netbird dashboard)
3. enable `hardened` option
4. see traffic not routed through (and since this is exit node for all traffic, this breaks **all traffic** on the device)

### Expected behaviour

either `hardened` wouldn't break exit node option or it wouldn't be the default


### Screenshots

https://github.com/user-attachments/assets/1f79f5d7-28af-4f28-bcaa-9defd779ec05

### Relevant log output

```console

```

### Additional context

tested by connecting to wifi hotspot from my phone (to not be in the same network as server) and having exit node set to the server at home and remote vps

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 26.05 (Yarara), 26.05.20260328.8110df5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixos-hardware, plasma-manager"`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`

### Notify maintainers

@nazarewk 
@Saturn745 
@LoCrealloc 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506156
