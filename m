From: "carbolymer" <carbolymer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/getty: Cannot add systemd unit override per tty without breaking `getty` configuration
Date: Thu, 31 Jul 2025 08:06:21 +0000
Message-ID: <429775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429775
X-GitHub-Login: carbolymer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When trying to make boot log persistent on the scren, by changing `getty@tty1` systemd configuration, the login prompt disappears. The issue is not present when making changes to `getty@` service.

### Steps to reproduce

1. Use the following configuration:
   ```nix
     systemd.services."getty@tty1" = {
       serviceConfig.TTYVTDisallocate = "no";
       overrideStrategy = "asDropin";
     };
   ```
   Note that without `overrideStrategy` the override attempt fails and `TTYVTDisallocate` isn't added to systemd configuration.
1. Switch to new configuration and reboot
1. Login prompt disappears from tty1 after reboot

### Expected behaviour

Boot log and login prompt is visible on tty1

### Screenshots

_No response_

### Relevant log output

getty@tty1 fails with the following logs:
```console
lip 31 09:34:32 blueridge systemd[1]: Started Getty on tty1.
lip 31 09:34:32 blueridge (agetty)[5594]: getty@tty1.service: Unable to locate executable '/sbin/agetty': No such file or directory
lip 31 09:34:32 blueridge systemd[1]: getty@tty1.service: Deactivated successfully.
lip 31 09:34:32 blueridge systemd[1]: getty@tty1.service: Scheduled restart job, restart counter is at 7.
lip 31 09:34:32 blueridge systemd[1]: getty@tty1.service: Start request repeated too quickly.
lip 31 09:34:32 blueridge systemd[1]: getty@tty1.service: Failed with result 'start-limit-hit'.
```

### Additional context

When setting configuration for `systemd.services."getty"` everything is fine. This only breaks for `systemd.services."getty@tty1"`.


This is default only overrides.conf:
```
# cat /nix/store/nnvnz1hqqs9yc24d4z12dvqnlbvffaa3-system-units/getty@.service.d/overrides.conf
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/1yxvnq6vm8mdavkhl9qi42bdfwcn1i4y-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/mp7ba85zcqdj2sqwa29pql02s6nqpcxy-coreutils-9.7/bin:/nix/store/7fjnb79r7p38piiyn5xwgcj5w7fpfi02-findutils-4.10.0/bin:/nix/store/8b4vn1iyn6kqiisjvlmv67d1c0p3j6wj-gnugrep-3.11/bin:/nix/store/x23s7lcvhf18zz3rj543680jgrj71vil-gnused-4.9/bin:/nix/store/ymmaa926pv3f3wlgpw9y1aygdvqi1m7j-systemd-257.6/bin:/nix/store/mp7ba85zcqdj2sqwa29pql02s6nqpcxy-coreutils-9.7/sbin:/nix/store/7fjnb79r7p38piiyn5xwgcj5w7fpfi02-findutils-4.10.0/sbin:/nix/store/8b4vn1iyn6kqiisjvlmv67d1c0p3j6wj-gnugrep-3.11/sbin:/nix/store/x23s7lcvhf18zz3rj543680jgrj71vil-gnused-4.9/sbin:/nix/store/ymmaa926pv3f3wlgpw9y1aygdvqi1m7j-systemd-257.6/sbin"
Environment="TTY=%I"
Environment="TZDIR=/nix/store/g9fkd8j29j0dmln6xinp3mk7qcpwfizz-tzdata-2025b/share/zoneinfo"
X-RestartIfChanged=false
ExecStart=
ExecStart=/nix/store/2g5ifp0iz4xwpxnwacp7jbdmsq168464-getty
```

This is the only overrides.conf after using the configuration snippet from reproduction steps:
```
# cat /nix/store/bqizpp38nr3iy23wgczqsi2dky1jfv54-system-units/getty@tty1.service.d/overrides.conf
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/1yxvnq6vm8mdavkhl9qi42bdfwcn1i4y-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/mp7ba85zcqdj2sqwa29pql02s6nqpcxy-coreutils-9.7/bin:/nix/store/7fjnb79r7p38piiyn5xwgcj5w7fpfi02-findutils-4.10.0/bin:/nix/store/8b4vn1iyn6kqiisjvlmv67d1c0p3j6wj-gnugrep-3.11/bin:/nix/store/x23s7lcvhf18zz3rj543680jgrj71vil-gnused-4.9/bin:/nix/store/ymmaa926pv3f3wlgpw9y1aygdvqi1m7j-systemd-257.6/bin:/nix/store/mp7ba85zcqdj2sqwa29pql02s6nqpcxy-coreutils-9.7/sbin:/nix/store/7fjnb79r7p38piiyn5xwgcj5w7fpfi02-findutils-4.10.0/sbin:/nix/store/8b4vn1iyn6kqiisjvlmv67d1c0p3j6wj-gnugrep-3.11/sbin:/nix/store/x23s7lcvhf18zz3rj543680jgrj71vil-gnused-4.9/sbin:/nix/store/ymmaa926pv3f3wlgpw9y1aygdvqi1m7j-systemd-257.6/sbin"
Environment="TZDIR=/nix/store/g9fkd8j29j0dmln6xinp3mk7qcpwfizz-tzdata-2025b/share/zoneinfo"
TTYVTDisallocate=no
```
Note that this part is now gone:

```
X-RestartIfChanged=false
ExecStart=
ExecStart=/nix/store/2g5ifp0iz4xwpxnwacp7jbdmsq168464-getty
```

thus preventing getty from starting up.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.38, NixOS, 25.05 (Warbler), 25.05.20250715.32a4e87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/gx1xw4qcjikfgygmsfj0dm4iahmf6cxk-source`


### Notify maintainers

@RossComputerGuy 

FYI @K900 since we talked about this on matrix.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429775
