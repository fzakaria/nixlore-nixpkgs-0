From: "fishm0ngler" <fishm0ngler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation/libvirtd: hooks read derived shell scripts as non-executable
Date: Sat, 08 Nov 2025 15:07:36 +0000
Message-ID: <459777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459777
X-GitHub-Login: fishm0ngler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When using derivations to assign hook scripts, the script file are successfully created and linked with the proper permissions, but will not execute. libvirtd gives a warning that the hook script is non-executable, even though ls -l shows universal execute permissions.

### Steps to reproduce

Put something adjacent to this in config
`` libvirtd.hooks.daemon = { "pac" = pkgs.writeScriptBin "passthrough.sh" ''"$("${pkgs.kmod}/bin/modprobe -V")" >> /troubleshoot.txt; exit 1;  "; }; ``

### Expected behaviour

libvirtd should execute the derived script

### Screenshots

_No response_

### Relevant log output

```console
Output from dlog.j 
Nov 08 08:16:15 nixos systemd[1]: Starting libvirt legacy monolithic daemon...
Nov 08 08:16:15 nixos .libvirtd-wrapp[34299]: libvirt version: 11.4.0
Nov 08 08:16:15 nixos .libvirtd-wrapp[34299]: hostname: nixos
Nov 08 08:16:15 nixos .libvirtd-wrapp[34299]: Non-executable hook script /var/lib/libvirt/hooks/daemon.d/pac
Nov 08 08:16:15 nixos systemd[1]: Started libvirt legacy monolithic daemon.
Nov 08 08:16:16 nixos dnsmasq[1599]: read /etc/hosts - 3 names
Nov 08 08:16:16 nixos dnsmasq[1599]: read /var/lib/libvirt/dnsmasq/default.addnhosts - 0 names
Nov 08 08:16:16 nixos dnsmasq-dhcp[1599]: read /var/lib/libvirt/dnsmasq/default.hostsfile
Nov 08 08:16:16 nixos .libvirtd-wrapp[34299]: Obsolete nvram variable is set while firmware metadata files found. Note that the nvram config fi>


[fishm0ngler@nixos:/var/lib/libvirt/hooks/daemon.d]$ ls -l
total 0
lrwxrwxrwx 1 root root 58 Nov  8 08:16 pac -> /nix/store/mcnmkiqj5vi4zcqm6kp70h6ws7g01p5h-passthrough.sh

[fishm0ngler@nixos:/var/lib/libvirt/hooks/daemon.d]$ ls -l $(readlink pac)/bin
total 4
-r-xr-xr-x 1 root root 253 Dec 31  1969 passthrough.sh
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.05 (Warbler), 25.05.20251101.3de8f8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/2mi16w3dcvymsa4lqgygfhcqrjid4ml9-source`


### Notify maintainers

I don't think there are any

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459777
