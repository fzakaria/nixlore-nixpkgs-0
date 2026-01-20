From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: / becomes world-writable
Date: Tue, 20 Jan 2026 20:04:21 +0000
Message-ID: <482057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482057
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I ran these 5 commands, which should not change the permissions of `/`, but somehow it happened!
```
[root@gaming:~]# time nixos-rebuild switch
building the system configuration...
...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for davidak...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
Done. The new configuration is /nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370

real	0m11.934s
user	0m12.687s
sys	0m0.844s

[root@gaming:~]# ls -l /nix/var/nix/profiles/system*
lrwxrwxrwx 1 root root 15 Jan 20 20:15 /nix/var/nix/profiles/system -> system-746-link
lrwxrwxrwx 1 root root 87 Jan  6 19:01 /nix/var/nix/profiles/system-738-link -> /nix/store/7qd6la3gda98wry96kj5ay6l4dg1f60h-nixos-system-gaming-25.11.3064.64049ca74d63
lrwxrwxrwx 1 root root 87 Jan 16 23:57 /nix/var/nix/profiles/system-739-link -> /nix/store/6gjl92adr8hmgmnm0zmv2v83qpxn63db-nixos-system-gaming-25.11.3928.2c3e5ec5df46
lrwxrwxrwx 1 root root 87 Jan 17 23:01 /nix/var/nix/profiles/system-740-link -> /nix/store/irh4am34b59rn3i3g9p18aqq93znig7k-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 17 23:37 /nix/var/nix/profiles/system-741-link -> /nix/store/n1v9ifi615as0kca6bp2q1np73lnyi1n-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 17 23:50 /nix/var/nix/profiles/system-742-link -> /nix/store/qsvjwdfkciqj19p59g5iqjn2xy551dpr-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 17 23:58 /nix/var/nix/profiles/system-743-link -> /nix/store/psnx0s0m3jpf4xlpxlh4vpzniix8ydv5-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 18 00:09 /nix/var/nix/profiles/system-744-link -> /nix/store/rdkw4vwl3dxp2g4dz8srwwjdcrxm1aa1-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 20 17:11 /nix/var/nix/profiles/system-745-link -> /nix/store/z7g4w2akqw070qg4fv94xxnwfpk1pjj1-nixos-system-gaming-25.11.4137.72ac591e7370
lrwxrwxrwx 1 root root 87 Jan 20 17:22 /nix/var/nix/profiles/system-746-link -> /nix/store/iv3vzwqb8qn3812dhgjcqmq0lr6wikgx-nixos-system-gaming-25.11.4137.72ac591e7370

[root@gaming:~]# micro /etc/nixos/configuration.nix 

[root@gaming:~]# micro /etc/nixos/hardware-configuration.nix

[root@gaming:~]# time nixos-rebuild switch
building the system configuration...
...
these 12 derivations will be built:
  /nix/store/sp5nc86ay4lxaqf4zxi60xy04jmjwjgd-system-path.drv
  /nix/store/ar59hlnj9jhvk58ms67sp6vf1jlg5ajs-dbus-1.drv
  /nix/store/0qm1fk53k5jjmjp13frk1c9gbqrnwc7p-X-Restart-Triggers-dbus.drv
  /nix/store/7anjmjw2syj0251znrvvn8s04a0q6wcf-unit-accounts-daemon.service.drv
  /nix/store/10zm3rggh5h6zq3wpfa1byry01psy6ws-X-Restart-Triggers-polkit.drv
  /nix/store/bnh42jjvfbqf828r16wscsz50ski42mp-unit-polkit.service.drv
  /nix/store/v3w1yffgf7bdqd2syf7w5k238achf311-unit-dbus.service.drv
  /nix/store/0zrsc1zlc6qb35hiwyycicrki2xbg0zm-system-units.drv
  /nix/store/3jdp1w88is77kf4za0r4hb6nc98sr4xf-unit-dbus.service.drv
  /nix/store/mgr4zkiy30hqaf3b0aimyi4ya7dmfpvs-user-units.drv
  /nix/store/9b5yy3p1ccx3jjspsy7s408k73wsnsq7-etc.drv
  /nix/store/yiz5bgajqzmn09aj55f4r4nz2c3j4m4d-nixos-system-gaming-25.11.4137.72ac591e7370.drv
error: Path /nix/var/nix/builds or a parent directory is world-writable or a symlink. That's not allowed for security.
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
The first command did not experience the issue, but the last did.

### Steps to reproduce

i don't know

the only change in micro was to comment out one package, so i get a new nixos config. generation

i was debugging issues before and mounted the partition with `mount /dev/disk/by-label/nixos /mnt` and did `nixos-enter --root /mnt`, but i don't think that changes directory permissions and it was not an issue in the first command above

### Expected behaviour

NixOS should not randomly change data on disk

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

This causes https://github.com/NixOS/nix/issues/13701.

## Fix

Check which directory is causing the error

`ls -la /`

Fix permission

`chmod 755 /`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.4137.72ac591e7370`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/nwbr6isrb4s3gki4q52r2s2xw0bzqy66-nixos-25.11/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482057
