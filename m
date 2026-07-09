From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-networkd: dependency cycle without resolved
Date: Thu, 09 Jul 2026 14:33:37 +0000
Message-ID: <540008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540008
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Using *systemd-networkd* on *nixos-unstable* without *systemd-resolved* will cause a systemd dependency cycle.
A lot of my machines are still using just a regular ol' *resolv.conf* entry for their DNS via *networking.nameservers*, which IMHO should be a supported setup[^supported].
I'm suspecting #533730 to be the origin of this, albeit by no fault of its own.

- #360426 can be used [as the basis for a nixpkgs patch](https://git.shell.bsocat.net/infra/tree/nixpkgs/patch/nixos-systemd-0001-optional-build-time-systemd-verify.patch?h=5b3ced7cf799351873c6efece1ca81a7003bb429) which [will verify this at build time](https://hydra.cloud.bsocat.net/build/1254086/nixlog/54)
- running *systemd-analyze* on a built system should exhibit this too

[^supported]: On the other hand if this is not supported (anymore), then I feel like this kind of thing should be caught by some sort of assertion in the *networkd* module.

### Steps to reproduce

Running the following test (using *runTest*) on d407951447dcd00442e97087bf374aad70c04cea will print the error below during boot.

```nix
{ pkgs, lib, ... }:
{
  name = "systemd-networkd-resolvconf";
  nodes.host = { lib, pkgs, ... }:
    {
      networking.useDHCP = false; # just here to silence other warnings
      services.resolved.enable = false;
      systemd.network.enable = true;
    };

  testScript = ''
    host.start()
    host.wait_for_unit("multi-user.target")
  '';
}
```

```text
host # [   10.524929] systemd[1]: basic.target: Found ordering cycle: sockets.target/start after systemd-networkd-resolve-hook.socket/start after network-pre.target/start after resolvconf.service/start after basic.target/start - after sockets.target
host # [   10.538301] systemd[1]: basic.target: Job sockets.target/start deleted to break ordering cycle starting with basic.target/start
```

### Expected behaviour

No dependency cycles.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Most of the units in use are upstream units copied over verbatim, but I don't see anything particularly wrong with any of them, and I'm honestly not familiar enough with *any* of them to really get the hang of what *systemd-networkd-resolve-hook* is even supposed to be.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-abfe9d0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etcf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/560cyf33wnq5n25d6mshicr3agzv1k9z-lix-2.96.0-dev-abfe9d0/share`
 - nixpkgs: `/nix/store/8j04sq7s87lgvczpdk030d2qhrpd9yd9-source`

### Notify maintainers

I can't seem to find any maintainers for the *networkd* or [*resolvconf* module](https://github.com/NixOS/nixpkgs/blob/721b20665efd3a3a02f82692869dd9aa54338960/nixos/modules/config/resolvconf.nix), so I'll just tag the people from the mentioned PR:

- @RaitoBezarius 
- @nikstur 
- @flokli 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540008
