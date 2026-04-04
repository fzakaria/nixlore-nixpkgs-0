From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: music-assistant: generated systemd unit leads to seccomp violation coredump
Date: Sat, 04 Apr 2026 18:11:11 +0000
Message-ID: <506696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506696
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

A while ago™ (in January if memory and logs serve), music-assistant stopped working on my aarch64 raspberry pi 4, and just started ending in a coredump every time it was started.

After finally taking the time to do some more in-depth investigation, it turns out it was being killed for attempting to use an unauthorised syscall:
```
music-assistant.service: Main process exited, code=dumped, status=31/SYS
```

Looking at the logs to find the offending syscall:
```
sudo journalctl _AUDIT_TYPE_NAME=SECCOMP -f

Feb 19 21:10:58 rpi4 audit[1600]: SECCOMP auid=4294967295 uid=65165 gid=65165 ses=4294967295 pid=1600 comm=".mass-wrapped" exe="/nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/bin/python3.13" sig=31 arch=c00000b7 syscall=235 compat=0 ip=0x7f9853ff28 code=0x80000000
```

`syscall=235` is mbind. Looking at the systemd unit, we can see the following in the [Service] section:
```
SystemCallFilter=@system-service
SystemCallFilter=~@privileged @resources
```

IIUC, this causes the second named syscall-filter `@resources` to not be taken into account, meaning mbind isn't granted as a syscall.
Looking at `systemd-analyze syscall-filter @resources` we can see this should set mbind as an allowed syscall:
```
@resources
    # Alter resource settings
    ioprio_set
    mbind
    migrate_pages
    move_pages
    nice
    sched_setaffinity
    sched_setattr
    sched_setparam
    sched_setscheduler
    set_mempolicy
    set_mempolicy_home_node
    setpriority
    setrlimit
```

The fix should simply be to split this on two lines, which works when creating a runtime override (`systemctl edit --runtime music-assistant).

This is with music-assistant-2.7.11.

### Steps to reproduce

Upgrade service.music-assistant (or maybe just install it?)

### Expected behaviour

It shouldn't coredump and it should not have a buggy systemd unit causing it to be killed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers

@mweinelt @emilylange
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
GitHub: https://github.com/NixOS/nixpkgs/issues/506696
