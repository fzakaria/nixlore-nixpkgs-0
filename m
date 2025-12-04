From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostname-debian: domainname returns "(none)"
Date: Thu, 04 Dec 2025 15:51:38 +0000
Message-ID: <467857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467857
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`domainname` returns "(none)" starting from NixOS 25.11:

```shell
[root@mymachine.(none):~]# domainname 
(none)

```

### Steps to reproduce

Run `domainname`

### Expected behaviour

The `domainname` command should return the domain name when one is set.

### Screenshots

_No response_

### Relevant log output

```console
[root@mymachine.(none):~]# hostname
mymachine

[root@mymachine.(none):~]# hostname --fqdn
mymachine.example.com

[root@mymachine.(none):~]# domainname 
(none)

[root@mymachine.(none):~]# which domainname 
/run/current-system/sw/bin/domainname

[root@mymachine.(none):~]# l /run/current-system/sw/bin/domainname
lrwxrwxrwx 1 root root 79 1970-01-01 00:00:01 /run/current-system/sw/bin/domainname -> /nix/store/29aw86d9xdb5abrqdr9wizgb44b6l1vb-hostname-debian-3.25/bin/domainname

[root@mymachine.(none):~]# which hostname
/run/current-system/sw/bin/hostname

[root@mymachine.(none):~]# l /run/current-system/sw/bin/hostname
lrwxrwxrwx 1 root root 77 1970-01-01 00:00:01 /run/current-system/sw/bin/hostname -> /nix/store/29aw86d9xdb5abrqdr9wizgb44b6l1vb-hostname-debian-3.25/bin/hostname

[root@mymachine.(none):~]# l /nix/store/29aw86d9xdb5abrqdr9wizgb44b6l1vb-hostname-debian-3.25/bin/
total 15K
dr-xr-xr-x 2 root root   7 1970-01-01 00:00:01 .
dr-xr-xr-x 3 root root   3 1970-01-01 00:00:01 ..
lrwxrwxrwx 1 root root   8 1970-01-01 00:00:01 dnsdomainname -> hostname
lrwxrwxrwx 1 root root   8 1970-01-01 00:00:01 domainname -> hostname
-r-xr-xr-x 1 root root 30K 1970-01-01 00:00:01 hostname
lrwxrwxrwx 1 root root   8 1970-01-01 00:00:01 nisdomainname -> hostname
lrwxrwxrwx 1 root root   8 1970-01-01 00:00:01 ypdomainname -> hostname

[root@mymachine.(none):~]# domainname 
(none)

[root@mymachine.(none):~]# domainname -f
mymachine.example.com

[root@mymachine.(none):~]# hostname
mymachine

[root@mymachine.(none):~]# domainname 
(none)

[root@mymachine.(none):~]# hostnamectl 
     Static hostname: mymachine
     Pretty hostname: **REDACTED**
           Icon name: computer-vm
             Chassis: vm 🖴
          Deployment: production
            Location: **REDACTED**
          Machine ID: **REDACTED**
             Boot ID: **REDACTED**
        Product UUID: **REDACTED**
        AF_VSOCK CID: 1
      Virtualization: kvm
    Operating System: NixOS 25.11 (Xantusia)                      
         CPE OS Name: cpe:/o:nixos:nixos:25.11
      OS Support End: Tue 2026-06-30
OS Support Remaining: 6month 3w 3d
              Kernel: Linux 6.12.60
        Architecture: x86-64
     Hardware Vendor: QEMU
      Hardware Model: Standard PC _i440FX + PIIX, 1996_
    Hardware Version: pc-i440fx-9.2
    Firmware Version: rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org
       Firmware Date: Tue 2014-04-01
        Firmware Age: 11y 8month 4d
```

### Additional context

_No response_

### System metadata

```
[root@mymachine.(none):~]# nix-shell -p nix-info --extra-experimental-features flakes --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251204.6707b18`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`
```

### Notify maintainers

@posch 
@mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467857
