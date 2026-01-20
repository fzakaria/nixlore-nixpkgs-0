From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: switch fails in emergency mode or nixos-enter chroot
Date: Tue, 20 Jan 2026 21:26:17 +0000
Message-ID: <482080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482080
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

My system did not boot anymore and i had to change the config to fix it, which did not work with `nixos-rebuild`.

The error is caused by `switch-to-configuration switch`, which is maybe expected, because not a full NixOS system is running. `nixos-rebuild boot` might be more appropriate in this environment. In that case, `nixos-rebuild switch` should only output a message that suggests that instead of trying to do anything and fail.

### Steps to reproduce

1. Go into emergency mode or nixos-enter chroot
2. `nixos-rebuild switch --no-reexec`

### Expected behaviour

nixos-rebuild should work or throw an actionable error message

### Screenshots

_No response_

### Relevant log output

```console
[root@nixos:~]# nixos-enter --root /mnt
install: cannot create directory '/mnt/etc/static': File exists
/run/current-system/sw/bin/nixos-enter: failed to set up resolv.conf
setting up /etc...

[root@nixos:/]# nixos-rebuild switch --no-reexec 
building the system configuration...
...
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sda...
Installing for i386-pc platform.
Installation finished. No error reported.
Error: Failed to open dbus connection

Caused by:
    Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
Command '/nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370/bin/switch-to-configuration switch' returned non-zero exit status 1.

[root@nixos:/]# mkdir -p /run/dbus

[root@nixos:/]# dbus-daemon --system --fork
dbus[3185]: Unknown group "netdev" in message bus configuration file
dbus[3185]: Unknown group "netdev" in message bus configuration file

[root@nixos:/]# nixos-rebuild switch
building the system configuration...
...
updating GRUB 2 menu...
Error: Failed to subscribe to systemd dbus messages

Caused by:
    Failed to execute program org.freedesktop.systemd1: No such file or directory
Command '/nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370/bin/switch-to-configuration switch' returned non-zero exit status 1.

---

[root@nixos:/]# nixos-rebuild switch --no-reexec --keep-going 
building the system configuration...
...
updating GRUB 2 menu...
Error: Failed to subscribe to systemd dbus messages

Caused by:
    Failed to execute program org.freedesktop.systemd1: No such file or directory
Command '/nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370/bin/switch-to-configuration switch' returned non-zero exit status 1.

[root@nixos:/]# ls -l /nix/var/nix/profiles/system*
lrwxrwxrwx 1 root root 15 Jan 20 19:09 /nix/var/nix/profiles/system -> system-746-link
lrwxrwxrwx 1 root root 87 Jan  6 19:01 /nix/var/nix/profiles/system-738-link -> /nix/store/7qd6la3gda98wry96kj5ay6l4dg1f60h-nixos-system-gaming-25.11.3064.64049ca74d63
lrwxrwxrwx 1 root root 87 Jan 16 23:57 /nix/var/nix/profiles/system-739-link -> /nix/store/6gjl92adr8hmgmnm0zmv2v83qpxn63db-nixos-system-gaming-25.11.3928.2c3e5ec5df46
lrwxrwxrwx 1 root root 87 Jan 17 23:01 /nix/var/nix/profiles/system-740-link -> /nix/store/irh4am34b59rn3i3g9p18aqq93znig7k-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 17 23:37 /nix/var/nix/profiles/system-741-link -> /nix/store/n1v9ifi615as0kca6bp2q1np73lnyi1n-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 17 23:50 /nix/var/nix/profiles/system-742-link -> /nix/store/qsvjwdfkciqj19p59g5iqjn2xy551dpr-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 17 23:58 /nix/var/nix/profiles/system-743-link -> /nix/store/psnx0s0m3jpf4xlpxlh4vpzniix8ydv5-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 18 00:09 /nix/var/nix/profiles/system-744-link -> /nix/store/rdkw4vwl3dxp2g4dz8srwwjdcrxm1aa1-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 20 17:11 /nix/var/nix/profiles/system-745-link -> /nix/store/z7g4w2akqw070qg4fv94xxnwfpk1pjj1-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 20 17:22 /nix/var/nix/profiles/system-746-link -> /nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370

[root@nixos:/]# nix-build /nix/var/nix/profiles/per-user/root/channels/nixos/nixos -A config.system.build.toplevel -I nixos-config=/etc/nixos/configuration.nix 
...
/nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370

[root@nixos:/]# /nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370/bin/switch-to-configuration switch
updating GRUB 2 menu...
Error: Failed to subscribe to systemd dbus messages

Caused by:
    Failed to execute program org.freedesktop.systemd1: No such file or directory


[root@nixos:/]# nixos-rebuild boot --no-build-nix 
nixos-rebuild: warning: --no-build-nix is deprecated, we do not build nix anymore
building the system configuration...
...
updating GRUB 2 menu...
Done. The new configuration is /nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.4137.72ac591e7370`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/nwbr6isrb4s3gki4q52r2s2xw0bzqy66-nixos-25.11/nixos`


### Notify maintainers

@Profpatsch @thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482080
