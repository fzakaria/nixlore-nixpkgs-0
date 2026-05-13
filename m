From: "Whodiduexpect" <Whodiduexpect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/jitterentropy-rngd: crashes on startup due to seccomp blocking mlock
Date: Wed, 13 May 2026 09:11:40 +0000
Message-ID: <519723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519723
X-GitHub-Login: Whodiduexpect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When enabling `services.jitterentropy-rngd.enable = true;`, the `jitterentropy.service` fails to start and is immediately killed by a `SIGSYS` signal (`status=31/SYS`). 

This occurs because the `jitterentropy-library` recently started using `mlock()`. However, the systemd unit file provided by the upstream package explicitly denylists the `mlock` and `mlockall` system calls in `SystemCallFilter=` and sets `LimitMEMLOCK=0`. 

When the service attempts to initialize, seccomp immediately terminates it due to the blocked syscall 149 (`mlock` on x86_64).

### Steps to reproduce

1. Add `services.jitterentropy-rngd.enable = true;` to a NixOS configuration.
2. Run `sudo nixos-rebuild switch`.
3. Observe the systemd unit failure: `systemctl status jitterentropy.service`.
4. Check the audit logs to see the seccomp violation: `journalctl _AUDIT_TYPE_NAME=SECCOMP | grep jitter`.

### Expected behaviour

The `jitterentropy.service` should start successfully and continue running in the background to provide entropy, without being killed by seccomp or running into `LimitMEMLOCK` restrictions.

### Screenshots

_No response_

### Relevant log output

```console
May 13 00:57:25 inspiron systemd[1]: Starting Jitterentropy Gatherer Daemon...
May 13 00:57:25 inspiron systemd[1]: Started Jitterentropy Gatherer Daemon.
May 13 00:57:25 inspiron systemd[1]: jitterentropy.service: Main process exited, code=killed, status=31/SYS
May 13 00:57:25 inspiron systemd[1]: jitterentropy.service: Failed with result 'signal'.

May 13 00:57:25 inspiron audit[12177]: SECCOMP auid=4294967295 uid=0 gid=0 ses=4294967295 pid=12177 comm="jitterentropy-r" exe="/nix/store/hqd6zkybm5vdrskd40z3ai5yg4sz4x80-jitterentropy-rngd-1.3.1/bin/jitterentropy-rngd" sig=31 arch=c000003e syscall=149 compat=0 ip=0x7161237364cb code=0x80000000
```

### Additional context

I got it working with the following override:
```nix
systemd.services.jitterentropy.serviceConfig = {
  LimitMEMLOCK = "8M";
  SystemCallFilter =[
    ""
    "@system-service"
    "~@chown @clock @cpu-emulation @debug @ipc @module @mount @obsolete @privileged @raw-io @reboot @resources @swap memfd_create mincore personality"
  ];
};
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.28, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`

### Notify maintainers

@thillux @johnazoidberg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519723
