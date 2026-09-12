From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd: Adding networks to `systemd.network.networks` doesn't enable `systemd.network.enable`
Date: Sat, 12 Sep 2026 10:52:32 +0000
Message-ID: <562560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562560
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

According to the official docs of [systemd.network.networks.<name>.enable](https://search.nixos.org/options?channel=26.05&query=systemd.network.networks&type=options#show=option%253Asystemd.network.networks.%253Cname%253E.enable):

> This also enables systemd.network.enable.

In the nix repl, `systemd.network.enable` seems to be `false` although `systemd.network.networks` isn't empty.

### Steps to reproduce

`flake.nix`
```nix
{
  inputs = {
    stable.url = "github:nixos/nixpkgs/nixos-26.05";
  };

  outputs = { stable, ... }:
    let
      required_module = { ... }: {
        fileSystems."/" = {
          device = "random";
          fsType = "epic-filesystem";
        };
        nixpkgs.hostPlatform = stable.lib.mkDefault "x86_64-linux";
        boot.loader.grub.devices = [ "/haha/no" ];

      };
    in
    {
      nixosConfigurations.demo = stable.lib.nixosSystem {
        modules = [
          required_module
          ({ ... }: {
            systemd.network = {
              networks."10-main" = { };
            };
          })
        ];
      };
    };
}
```
1. `nix repl`
2. `:lf .` (load the flake)
3. Check if `systemd.network.networks."10-main".enable`  is true:
```nix
nix-repl> nixosConfigurations.demo.config.systemd.network.networks."10-main".enable
true

nix-repl>
```
4. But `systemd.network.enable` is still `false`
```
nix-repl> nixosConfigurations.demo.config.systemd.network.enable
false

nix-repl>
```
### Expected behaviour

`systemd.network.enable` is true, as the docs says.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/63im7h5dmpwj0rjghrs7mi39vssm8hp8-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.42, NixOS, 26.05 (Yarara), 26.05.20260806.445d861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tornax/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tornax/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tornax/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tornax/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fsci1i1dy3zz1syfwl6ljpwxhjkfwxny-lix-2.95.2/share`
 - nixpkgs: `/nix/store/63im7h5dmpwj0rjghrs7mi39vssm8hp8-source`

### Notify maintainers

I have no clue who to ping.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562560
