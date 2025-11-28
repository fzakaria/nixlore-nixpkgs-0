From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iproute2: ip monitor fails with "Failed to add ipv4 mcaddr group to list"
Date: Fri, 28 Nov 2025 15:21:36 +0000
Message-ID: <465962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465962
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Probably this [6.13->6.14 iproute2 version update](https://github.com/NixOS/nixpkgs/commit/d2fe08f2651ef4b6055b561dc41db56641186943) broke something in interaction between linux kernel version 6.12:
```
$ ip monitor
Failed to add ipv4 mcaddr group to list
$ sudo strace -f ip monitor
execve("/run/current-system/sw/bin/ip", ["ip", "monitor"], 0xfffff9f26480 /* 29 vars */) = 0

...

getsockname(3, {sa_family=AF_NETLINK, nl_pid=4429, nl_groups=0x1d8607f5}, [12]) = 0
setsockopt(3, SOL_NETLINK, NETLINK_ADD_MEMBERSHIP, [32], 4) = 0
setsockopt(3, SOL_NETLINK, NETLINK_ADD_MEMBERSHIP, [36], 4) = 0
setsockopt(3, SOL_NETLINK, NETLINK_ADD_MEMBERSHIP, [37], 4) = -1 EINVAL (Invalid argument)
write(2, "Failed to add ipv4 mcaddr group "..., 40Failed to add ipv4 mcaddr group to list
) = 40
exit_group(1)                           = ?
+++ exited with 1 +++

$ uname -r
6.12.53
$ ip -V
ip utility, iproute2-6.14.0, libbpf 1.5.0
```
[Debian rolled back 6.14 to 6.13](https://bugs-devel.debian.org/cgi-bin/bugreport.cgi?bug=1106321%3Bmsg%3D15&utm_source=chatgpt.com ) and probably nixpkgs (or nixos) should roll it back as well.

### Steps to reproduce

Get normal NixOS build from nixos-25.05 branch (any arch) and run `ip monitor` command, get an error.

### Expected behaviour

I'd expect `ip monitor` to stream network changes published over netlink.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.05 (Warbler), 25.05.20251017.81b927b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/13zs351sdw5r0iqiqgrjdb7vdgc2kx9i-source`
```

### Notify maintainers

@MisileLab @fpletz @globin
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
GitHub: https://github.com/NixOS/nixpkgs/issues/465962
