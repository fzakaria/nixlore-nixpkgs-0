From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: busybox: user permission issue
Date: Mon, 01 Sep 2025 12:02:11 +0000
Message-ID: <439160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439160
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

As a user, when using busybox as a replacement for coreutils and other tools, I don't have permissions (capabilities) I normally have as a user, such as a simple ping or reboot.



### Steps to reproduce

1. `nix shell nixpkgs#busybox`
2. run any busybox tool which might require privileged capabilities a "normal user" usually has, like `ping`

### Expected behaviour

Busybox tools should work for the users the same way as coreutils and others do, perm-wise.

### Screenshots

_No response_

### Relevant log output

```console
❯ ping -c1 kagi.com
PING kagi.com (34.111.242.115) 56(84) bytes of data.
64 bytes from 115.242.111.34.bc.googleusercontent.com (34.111.242.115): icmp_seq=1 ttl=119 time=2.89 ms

--- kagi.com ping statistics ---
1 packets transmitted, 1 received, 0% packet loss, time 0ms
rtt min/avg/max/mdev = 2.885/2.885/2.885/0.000 ms

❯ nix shell nixpkgs#busybox
❯ ping kagi.com
PING kagi.com (34.111.242.115): 56 data bytes
ping: permission denied (are you root?)

❯ reboot
reboot: Operation not permitted
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.20250831.b4c2c57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xi8y45x9kkc60ag22bzd1d523wmcr3s3-lix-2.91.3/share`
 - nixpkgs: `/nix/store/cz4wwkxa82ssmg75z43xx0wy44xx68hp-source`

### Notify maintainers

@TethysSvensson 
@qyliss

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439160
