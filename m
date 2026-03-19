From: "HayyaSylvy" <HayyaSylvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Thu, 19 Mar 2026 15:33:04 +0000
Message-ID: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336
X-GitHub-Login: HayyaSylvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Enabling the Libvirtd causes it to fail when booting with the error message "Dependency failed for libvirt legacy monolithic daemon." which then kills the daemon. While the system itself rebuilds without any issues, it still makes QEMU/KVM unusable on current NixOS 26.05.

### Steps to reproduce

1. Have  `
virtualisation.libvirtd = {
    enable = true;
    onBoot = "start";
  }; ` this on your configuration
2. Rebuild the system on Unstable.
3. Attempt to start a VM and fail due to missing connection.
4. Check the logs and see the mentioned error. 


### Expected behaviour

This builds Libvirtd wittout any seeming issue and should work on any system, yet it doesn't work making QEMU/KVM virtualization unusable. 

### Screenshots

_No response_

### Relevant log output

```console
"systemctl status libvirtd.service"
○ libvirtd.service - libvirt legacy monolithic daemon
     Loaded: loaded (/etc/systemd/system/libvirtd.service; enabled; preset: ignored)
    Drop-In: /nix/store/qmlw0fmh9hjk7hdmp6nw07w4y3hf2mkg-system-units/libvirtd.service.d
             └─overrides.conf
     Active: inactive (dead) since Thu 2026-03-19 12:22:12 -03; 2min 27s ago
   Duration: 7ms
 Invocation: a3b8901a6d714e278fee2a394432cf9b
TriggeredBy: ○ libvirtd-admin.socket
             × libvirtd.socket
             ○ libvirtd-ro.socket
       Docs: man:libvirtd(8)
             https://libvirt.org/
    Process: 6187 ExecStart=/nix/store/jca49mk0lc8hd874ia0zhklkb2brva7x-libvirt-12.1.0/sbin/libvirtd $LIBVIRTD_ARGS (code=exi>
   Main PID: 6187 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 7.9M
        CPU: 54ms

mar 19 12:22:12 amaterasu systemd[1]: Dependency failed for libvirt legacy monolithic daemon.
mar 19 12:22:12 amaterasu systemd[1]: libvirtd.service: Job libvirtd.service/start failed with result 'dependency'.
mar 19 12:22:12 amaterasu systemd[1]: Dependency failed for libvirt legacy monolithic daemon.
mar 19 12:22:12 amaterasu systemd[1]: libvirtd.service: Job libvirtd.service/start failed with result 'dependency'.
mar 19 12:22:12 amaterasu systemd[1]: Dependency failed for libvirt legacy monolithic daemon.
mar 19 12:22:12 amaterasu systemd[1]: libvirtd.service: Job libvirtd.service/start failed with result 'dependency'.
mar 19 12:22:12 amaterasu systemd[1]: Dependency failed for libvirt legacy monolithic daemon.
mar 19 12:22:12 amaterasu systemd[1]: libvirtd.service: Job libvirtd.service/start failed with result 'dependency'.
mar 19 12:22:12 amaterasu systemd[1]: Dependency failed for libvirt legacy monolithic daemon.
mar 19 12:22:12 amaterasu systemd[1]: libvirtd.service: Job libvirtd.service/start failed with result 'dependency'.
~
~
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/501336
