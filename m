From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/homepage-dashboard: disk resources give 'Drive not found for target: /dev/nvme0n1p4' and information does not show
Date: Sun, 15 Mar 2026 06:19:16 +0000
Message-ID: <500003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500003
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

It looks like the service hardening options that restrict access to devices in `/dev` have broken the disk monitoring features.

The UI shows an error like this:

https://github.com/user-attachments/assets/4cf2fab8-3403-4477-992d-c66874d40b17

The journal logs show:
```
warn: <resources> Drive not found for target: /dev/nvme0n1p4
```
### Steps to reproduce

Service like:
```
services.homepage-dashboard = {
      enable = true;
      widgets = ([
        { resources = { cpu = true; cputemp = true; uptime = true; memory = true; }; }
        ({
          resources = {
              disk = [
                "/dev/nvme0n1p4"
              ];
              expanded = true;
              label = "Storage";
          };
        })
      ]);
};
```
### Expected behaviour

It should show the storage left and be able to access the disks.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

This has been broken for a while, I suspect it was @newAM's [service hardening PR](https://github.com/NixOS/nixpkgs/pull/377886) that broke it, but I can't figure out the right incantations to override it:
```

    # disable disk hardening
    systemd.services.homepage-dashboard.serviceConfig.DevicePolicy = lib.mkForce "auto";
    systemd.services.homepage-dashboard.serviceConfig.PrivateDevices = lib.mkForce false;
    systemd.services.homepage-dashboard.serviceConfig.PrivateMounts = lib.mkForce false;
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.20260113.2c3e5ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8qngi4l8i4m5zc12r8gr5qchzckf81d9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/g17107z4rly7w13gmcsmy68m2g9vxwqz-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500003
